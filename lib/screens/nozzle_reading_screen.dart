import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/database_provider.dart';
import '../data/authentication_repository.dart';
import '../data/employee_repository.dart';
import '../data/nozzle_reading_repository.dart';
import '../data/shift_repository.dart';
import '../domain/app_role.dart';
import '../widgets/authenticated_session_guard.dart';

class NozzleReadingScreen extends StatefulWidget {
  final String? outletId;
  final int msNozzleCount;
  final int hsdNozzleCount;
  final AuthenticatedSession? session;
  final AppDatabase? database;
  final AuthenticationRepository? authentication;
  final String? initialShiftId;

  const NozzleReadingScreen({
    super.key,
    this.outletId,
    required this.msNozzleCount,
    required this.hsdNozzleCount,
    this.session,
    this.database,
    this.authentication,
    this.initialShiftId,
  });

  @override
  State<NozzleReadingScreen> createState() => _NozzleReadingScreenState();
}

class _NozzleReadingScreenState extends State<NozzleReadingScreen> {
  late final NozzleReadingRepository _repository;
  late final ShiftRepository _shiftRepository;
  late final AppDatabase _database;
  late final AuthenticationRepository _authentication;
  late Future<List<Shift>> _shiftsFuture;

  Shift? _selectedShift;
  List<Nozzle> _assignedNozzles = [];
  final Map<String, _NozzleReadingFields> _fields = {};
  final Set<String> _savedNozzleIds = {};
  bool _loadingNozzles = false;
  bool _saving = false;
  bool _initialSelectionScheduled = false;

  @override
  void initState() {
    super.initState();
    _database = widget.database ?? appDatabase;
    _authentication = widget.authentication ?? authenticationRepository;
    _repository = NozzleReadingRepository(
      _database,
      authentication: _authentication,
    );
    _shiftRepository = ShiftRepository(_database);
    _shiftsFuture = _loadShifts();
    if (widget.session != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AuthenticatedSessionGuard.ensureActive(
          context,
          widget.session,
          repository: _authentication,
        );
      });
    }
  }

  Future<List<Shift>> _loadShifts() async {
    final session = widget.session;
    if (session == null ||
        (session.role != AppRole.pumpOperator &&
            session.role != AppRole.accountant)) {
      throw StateError(
        'Sign in as the assigned Pump Operator or Accountant to enter readings.',
      );
    }
    await _authentication.requirePermission(
      session,
      AppPermission.recordNozzleReadings,
    );
    final outletId = widget.outletId;
    if (outletId == null || outletId.isEmpty) {
      throw StateError('Outlet ID is missing. Return to the outlet dashboard.');
    }
    if (outletId != session.outletId) {
      throw StateError('Shift outlet does not match the signed-in operator.');
    }
    final shifts = await _shiftRepository.getOpenShifts(outletId);
    if (session.role == AppRole.accountant) return shifts;
    final visible = <Shift>[];
    for (final shift in shifts) {
      if (shift.operatorAccountId == session.accountId) {
        visible.add(shift);
        continue;
      }
      final employees = await EmployeeRepository(
        _database,
        _authentication,
      ).getEmployeesForShift(shift.id);
      if (employees.any((employee) => employee.accountId == session.accountId)) {
        visible.add(shift);
      }
    }
    return visible;
  }

  Future<void> _selectShift(Shift? shift) async {
    if (shift == null) return;
    if (!await AuthenticatedSessionGuard.ensureActive(
      context,
      widget.session,
      repository: _authentication,
    )) {
      return;
    }

    setState(() {
      _selectedShift = shift;
      _assignedNozzles = [];
      _fields.clear();
      _savedNozzleIds.clear();
      _loadingNozzles = true;
    });

    try {
      final nozzles = await _shiftRepository.getNozzlesAssignedToShift(
        shift.id,
        activeOnly: true,
      );
      final fields = <String, _NozzleReadingFields>{};
      final savedIds = <String>{};

      for (final nozzle in nozzles) {
        final previous = await _repository.getLastClosingReading(nozzle.id);
        final existing = await _repository.getReadingForShiftAndNozzle(
          shiftId: shift.id,
          nozzleId: nozzle.id,
        );
        final item = _NozzleReadingFields(
          opening: previous == null ? '' : _litres(previous),
          openingWasLoaded: previous != null,
        );
        if (existing != null) {
          savedIds.add(nozzle.id);
          item
            ..opening.text = _litres(existing.openingMilliLitres)
            ..closing.text = _litres(existing.closingMilliLitres)
            ..ordinaryDispensed.text = _litres(
              existing.ordinaryTestingDispensedMilliLitres,
            )
            ..ordinaryReturned.text = _litres(
              existing.ordinaryTestingReturnedMilliLitres,
            )
            ..densityDispensed.text = _litres(
              existing.densityTestingDispensedMilliLitres,
            )
            ..densityReturned.text = _litres(
              existing.densityTestingReturnedMilliLitres,
            )
            ..price.text = (existing.fuelPricePaisePerLitre / 100)
                .toStringAsFixed(2);
        }
        fields[nozzle.id] = item;
      }

      if (!mounted) return;
      setState(() {
        _assignedNozzles = nozzles;
        _fields.addAll(fields);
        _savedNozzleIds.addAll(savedIds);
        _loadingNozzles = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _loadingNozzles = false);
      _showMessage('Could not load shift nozzles: $error');
    }
  }

  static String _litres(int milliLitres) =>
      (milliLitres / 1000).toStringAsFixed(3);

  static int _toMilliLitres(String value, String fieldName) {
    final parsed = double.tryParse(value.trim());
    if (parsed == null || !parsed.isFinite || parsed < 0) {
      throw FormatException('Enter a valid $fieldName in litres.');
    }
    return (parsed * 1000).round();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _saveReadings() async {
    if (!await AuthenticatedSessionGuard.ensureActive(
      context,
      widget.session,
      repository: _authentication,
    )) {
      return;
    }
    final shift = _selectedShift;
    if (shift == null) {
      _showMessage('Select an open employee shift first.');
      return;
    }

    final pending = _assignedNozzles
        .where((nozzle) => !_savedNozzleIds.contains(nozzle.id))
        .toList();

    if (pending.isEmpty) {
      _showMessage('All assigned nozzles already have saved readings.');
      return;
    }

    setState(() => _saving = true);
    int savedCount = 0;

    try {
      for (final nozzle in pending) {
        if (!mounted) return;
        if (!await AuthenticatedSessionGuard.ensureActive(
          context,
          widget.session,
          repository: _authentication,
        )) {
          return;
        }
        final fields = _fields[nozzle.id]!;
        final opening = _toMilliLitres(fields.opening.text, 'opening reading');
        final closing = _toMilliLitres(fields.closing.text, 'closing reading');

        await _repository.saveProductAwareNozzleReading(
          actor: widget.session,
          id: '${shift.id}_${nozzle.id}',
          shiftId: shift.id,
          nozzleId: nozzle.id,
          openingMilliLitres: opening,
          closingMilliLitres: closing,
          ordinaryTestingDispensedMilliLitres: _toMilliLitres(
            fields.ordinaryDispensed.text,
            'ordinary testing dispensed',
          ),
          ordinaryTestingReturnedMilliLitres: _toMilliLitres(
            fields.ordinaryReturned.text,
            'ordinary testing returned',
          ),
          densityTestingDispensedMilliLitres: _toMilliLitres(
            fields.densityDispensed.text,
            'density testing dispensed',
          ),
          densityTestingReturnedMilliLitres: _toMilliLitres(
            fields.densityReturned.text,
            'density testing returned',
          ),
        );
        savedCount++;
        _savedNozzleIds.add(nozzle.id);
      }

      if (mounted) {
        setState(() {});
        _showMessage('$savedCount nozzle reading(s) saved successfully.');
      }
    } catch (error) {
      if (mounted) {
        setState(() {});
        _showMessage(
          savedCount == 0
              ? 'Could not save readings: $error'
              : '$savedCount reading(s) saved. Remaining readings stopped: $error',
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _numberField(
    String label,
    TextEditingController controller, {
    bool readOnly = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        controller: controller,
        readOnly: readOnly,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: readOnly ? const Color(0xFFEFF2F7) : Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }

  Widget _nozzleCard(Nozzle nozzle) {
    final fields = _fields[nozzle.id]!;
    final saved = _savedNozzleIds.contains(nozzle.id);
    final fuelColor = nozzle.fuelType == 'MS' ? Colors.green : Colors.blue;

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Nozzle ${nozzle.nozzleNumber}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Chip(
                  label: Text(nozzle.fuelType),
                  backgroundColor: fuelColor.withValues(alpha: 0.12),
                ),
                if (saved)
                  const Padding(
                    padding: EdgeInsets.only(left: 6),
                    child: Icon(Icons.check_circle, color: Colors.green),
                  ),
              ],
            ),
            Text('Position ${nozzle.positionNumber}'),
            if (saved)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  'Reading saved',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            const SizedBox(height: 10),
            _numberField(
              'Opening Meter Reading (L)',
              fields.opening,
              readOnly: saved || fields.openingWasLoaded,
            ),
            _numberField(
              'Closing Meter Reading (L)',
              fields.closing,
              readOnly: saved,
            ),
            const Divider(),
            _numberField(
              'Ordinary Testing Dispensed (L)',
              fields.ordinaryDispensed,
              readOnly: saved,
            ),
            _numberField(
              'Ordinary Testing Returned (L)',
              fields.ordinaryReturned,
              readOnly: saved,
            ),
            _numberField(
              'Density Testing Dispensed (L)',
              fields.densityDispensed,
              readOnly: saved,
            ),
            _numberField(
              'Density Testing Returned (L)',
              fields.densityReturned,
              readOnly: saved,
            ),
            if (saved)
              _numberField(
                'Applied Price Snapshot (₹/L)',
                fields.price,
                readOnly: true,
              ),
            if (saved)
              Text(
                'Net sales: ${_netLitres(nozzle.id)} L',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }

  String _netLitres(String nozzleId) {
    final fields = _fields[nozzleId]!;
    final opening = double.tryParse(fields.opening.text) ?? 0;
    final closing = double.tryParse(fields.closing.text) ?? 0;
    final ordinary = double.tryParse(fields.ordinaryDispensed.text) ?? 0;
    final density = double.tryParse(fields.densityDispensed.text) ?? 0;
    return (closing - opening - ordinary - density).toStringAsFixed(3);
  }

  @override
  void dispose() {
    for (final fields in _fields.values) {
      fields.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text('Nozzle Readings'),
        backgroundColor: const Color(0xFF1746A2),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: FutureBuilder<List<Shift>>(
          future: _shiftsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text('Could not load open shifts: ${snapshot.error}'),
                ),
              );
            }

            final shifts = snapshot.data ?? [];
            final initialShiftId = widget.initialShiftId;
            if (initialShiftId != null &&
                _selectedShift == null &&
                !_loadingNozzles &&
                !_initialSelectionScheduled) {
              final target = shifts.where(
                (shift) => shift.id == initialShiftId,
              );
              if (target.isNotEmpty) {
                _initialSelectionScheduled = true;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) _selectShift(target.first);
                });
              }
            }
            if (shifts.isEmpty) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'There are no open employee shifts. Create a shift and assign its nozzles in Shift Management first.',
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Select Employee Shift',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<Shift>(
                  initialValue: shifts.any((s) => s.id == _selectedShift?.id)
                      ? _selectedShift
                      : null,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  hint: const Text('Choose an open shift'),
                  items: shifts
                      .map(
                        (shift) => DropdownMenuItem<Shift>(
                          value: shift,
                          child: Text(
                            '${shift.employeeName} — ${shift.startedAt.toLocal()}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: _saving ? null : _selectShift,
                ),
                const SizedBox(height: 18),
                if (_loadingNozzles)
                  const Center(child: CircularProgressIndicator()),
                if (!_loadingNozzles &&
                    _selectedShift != null &&
                    _assignedNozzles.isEmpty)
                  const Text(
                    'Nozzles have not been assigned to this shift. Assign nozzles in Shift Management.',
                  ),
                if (!_loadingNozzles) ..._assignedNozzles.map(_nozzleCard),
                if (_assignedNozzles.isNotEmpty)
                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _saving ? null : _saveReadings,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1746A2),
                        foregroundColor: Colors.white,
                      ),
                      child: _saving
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              'SAVE NOZZLE READINGS',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _NozzleReadingFields {
  final TextEditingController opening;
  final TextEditingController closing = TextEditingController();
  final TextEditingController ordinaryDispensed = TextEditingController(
    text: '0',
  );
  final TextEditingController ordinaryReturned = TextEditingController(
    text: '0',
  );
  final TextEditingController densityDispensed = TextEditingController(
    text: '0',
  );
  final TextEditingController densityReturned = TextEditingController(
    text: '0',
  );
  final TextEditingController price = TextEditingController();
  final bool openingWasLoaded;

  _NozzleReadingFields({
    required String opening,
    required this.openingWasLoaded,
  }) : opening = TextEditingController(text: opening);

  void dispose() {
    opening.dispose();
    closing.dispose();
    ordinaryDispensed.dispose();
    ordinaryReturned.dispose();
    densityDispensed.dispose();
    densityReturned.dispose();
    price.dispose();
  }
}
