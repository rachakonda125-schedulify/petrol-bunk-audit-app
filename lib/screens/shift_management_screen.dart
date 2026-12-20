import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/database_provider.dart';
import '../data/outlet_repository.dart';
import '../data/shift_repository.dart';
import '../domain/app_role.dart';
import '../widgets/authenticated_session_guard.dart';

class ShiftManagementScreen extends StatefulWidget {
  final String outletId;
  final AuthenticatedSession? session;

  const ShiftManagementScreen({
    super.key,
    required this.outletId,
    this.session,
  });

  @override
  State<ShiftManagementScreen> createState() => _ShiftManagementScreenState();
}

class _ShiftManagementScreenState extends State<ShiftManagementScreen> {
  late final OutletRepository _outletRepository;
  late final ShiftRepository _shiftRepository;
  late final Future<List<Account>> _operatorsFuture;
  late Future<List<Nozzle>> _nozzlesFuture;
  late Future<List<Shift>> _openShiftsFuture;

  final Set<String> _selectedNozzleIds = {};
  bool _isSaving = false;
  String? _closingShiftId;
  Account? _selectedOperator;

  @override
  void initState() {
    super.initState();
    _outletRepository = OutletRepository(appDatabase);
    _shiftRepository = ShiftRepository(
      appDatabase,
      authentication: authenticationRepository,
    );
    final role = widget.session?.role;
    _operatorsFuture = role == AppRole.owner || role == AppRole.manager
        ? authenticationRepository.getPumpOperators(
            actor: widget.session,
            activeOnly: true,
          )
        : Future.value(const <Account>[]);
    _nozzlesFuture = _outletRepository.getActiveNozzlesForOutlet(
      widget.outletId,
    );
    _openShiftsFuture = _shiftRepository.getOpenShifts(widget.outletId);
    if (widget.session != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AuthenticatedSessionGuard.ensureActive(context, widget.session);
      });
    }
  }

  @override
  void dispose() => super.dispose();

  void _refreshOpenShifts() {
    setState(() {
      _openShiftsFuture = _shiftRepository.getOpenShifts(widget.outletId);
    });
  }

  Future<void> _createShift(List<Nozzle> availableNozzles) async {
    if (!await AuthenticatedSessionGuard.ensureActive(
      context,
      widget.session,
    )) {
      return;
    }
    final selectedOperator = _selectedOperator;
    if (selectedOperator == null) {
      _showMessage('Select an active Pump Operator account.');
      return;
    }

    if (_selectedNozzleIds.isEmpty) {
      _showMessage('Please select at least one nozzle.');
      return;
    }

    final selectedIds = _selectedNozzleIds.toList();
    final shiftId = 'shift_${DateTime.now().microsecondsSinceEpoch}';

    setState(() {
      _isSaving = true;
    });

    try {
      await _shiftRepository.createShiftWithNozzles(
        actor: widget.session,
        id: shiftId,
        outletId: widget.outletId,
        operatorAccountId: selectedOperator.id,
        nozzleIds: selectedIds,
      );

      if (!mounted) return;

      _selectedOperator = null;
      _selectedNozzleIds.clear();
      _refreshOpenShifts();
      _showMessage('Shift created and nozzles assigned successfully.');
    } catch (error) {
      if (!mounted) return;
      _showMessage('Could not create shift: $error');
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  Future<void> _confirmAndCloseShift(Shift shift) async {
    final shouldClose = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Close Employee Shift?'),
          content: Text(
            'Are you sure you want to close the shift for '
            '${shift.employeeName}?\n\n'
            'Once closed, this shift will no longer be active.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('CANCEL'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('CLOSE SHIFT'),
            ),
          ],
        );
      },
    );

    if (shouldClose != true || !mounted) return;
    if (!await AuthenticatedSessionGuard.ensureActive(
      context,
      widget.session,
    )) {
      return;
    }

    setState(() {
      _closingShiftId = shift.id;
    });

    try {
      await _shiftRepository.closeShift(
        shiftId: shift.id,
        endedAt: DateTime.now(),
      );

      if (!mounted) return;

      _refreshOpenShifts();
      _showMessage('Shift for ${shift.employeeName} closed successfully.');
    } catch (error) {
      if (!mounted) return;
      _showMessage('Could not close shift: $error');
    } finally {
      if (mounted) {
        setState(() {
          _closingShiftId = null;
        });
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Color _fuelColor(String fuelType) {
    switch (fuelType.trim().toUpperCase()) {
      case 'MS':
        return Colors.green;
      case 'HSD':
        return Colors.blue;
      case 'PP':
      case 'POWER PETROL':
        return Colors.orange;
      default:
        return Colors.blueGrey;
    }
  }

  String _formatDateTime(DateTime value) {
    final date = MaterialLocalizations.of(context).formatMediumDate(value);
    final time = TimeOfDay.fromDateTime(value).format(context);
    return '$date • $time';
  }

  Widget _buildOpenShiftCard(Shift shift) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xFFE8F0FF),
                  child: Icon(Icons.person_outline, color: Color(0xFF1746A2)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        shift.employeeName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Started: ${_formatDateTime(shift.startedAt)}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.blueGrey,
                        ),
                      ),
                    ],
                  ),
                ),
                const Chip(
                  label: Text('OPEN'),
                  backgroundColor: Color(0xFFE4F5E9),
                  labelStyle: TextStyle(
                    color: Color(0xFF18743A),
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            const SizedBox(height: 12),
            FutureBuilder<List<Nozzle>>(
              future: _shiftRepository.getNozzlesAssignedToShift(shift.id),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Text(
                    'Loading assigned nozzles...',
                    style: TextStyle(color: Colors.blueGrey),
                  );
                }

                if (snapshot.hasError) {
                  return Text(
                    'Could not load assigned nozzles: ${snapshot.error}',
                    style: const TextStyle(color: Colors.red),
                  );
                }

                final assignedNozzles = snapshot.data ?? [];

                if (assignedNozzles.isEmpty) {
                  return const Text(
                    'No nozzles assigned.',
                    style: TextStyle(color: Colors.red),
                  );
                }

                return Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: assignedNozzles.map((nozzle) {
                    return Chip(
                      avatar: Icon(
                        Icons.local_gas_station,
                        size: 16,
                        color: _fuelColor(nozzle.fuelType),
                      ),
                      label: Text(
                        '${nozzle.nozzleNumber} (${nozzle.fuelType})',
                      ),
                      visualDensity: VisualDensity.compact,
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _closingShiftId == shift.id
                    ? null
                    : () => _confirmAndCloseShift(shift),
                icon: _closingShiftId == shift.id
                    ? const SizedBox(
                        height: 16,
                        width: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.stop_circle_outlined),
                label: const Text('CLOSE SHIFT'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOpenShiftsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 28),
        const Text(
          'Open Employee Shifts',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF173B78),
          ),
        ),
        const SizedBox(height: 8),
        FutureBuilder<List<Shift>>(
          future: _openShiftsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Padding(
                padding: EdgeInsets.all(18),
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (snapshot.hasError) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text('Could not load open shifts: ${snapshot.error}'),
                ),
              );
            }

            final shifts = snapshot.data ?? [];

            if (shifts.isEmpty) {
              return const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blueGrey),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'There are no open employee shifts at the moment.',
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            return Column(children: shifts.map(_buildOpenShiftCard).toList());
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final role = widget.session?.role;
    if (role != AppRole.owner && role != AppRole.manager) {
      return const Scaffold(
        body: Center(child: Text('Owner or Manager access is required.')),
      );
    }
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text('Shift Management'),
        backgroundColor: const Color(0xFF1746A2),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: FutureBuilder<List<Nozzle>>(
          future: _nozzlesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    'Could not load outlet nozzles:\n${snapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }

            final availableNozzles = snapshot.data ?? [];

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Create Employee Shift',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF173B78),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Select the Pump Operator and assign the nozzles '
                  'they will operate during this duty period.',
                  style: TextStyle(color: Colors.blueGrey),
                ),
                const SizedBox(height: 20),
                FutureBuilder<List<Account>>(
                  future: _operatorsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return const Text(
                        'Unable to load Pump Operator accounts.',
                      );
                    }
                    final operators = snapshot.data ?? const <Account>[];
                    if (operators.isEmpty) {
                      return const Text(
                        'Create an active Pump Operator account before assigning a shift.',
                      );
                    }
                    return DropdownButtonFormField<Account>(
                      initialValue:
                          operators.any(
                            (account) => account.id == _selectedOperator?.id,
                          )
                          ? _selectedOperator
                          : null,
                      decoration: const InputDecoration(
                        labelText: 'Pump Operator *',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      items: operators
                          .map(
                            (account) => DropdownMenuItem(
                              value: account,
                              child: Text(
                                '${account.displayName} (${account.mobileNumber})',
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: _isSaving
                          ? null
                          : (account) =>
                                setState(() => _selectedOperator = account),
                    );
                  },
                ),
                const SizedBox(height: 18),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        const Icon(Icons.access_time, color: Color(0xFF1746A2)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Shift Start',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                'Starts when you create this shift '
                                '(${TimeOfDay.now().format(context)})',
                                style: const TextStyle(
                                  color: Colors.blueGrey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Assign Nozzles',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  '${_selectedNozzleIds.length} of '
                  '${availableNozzles.length} nozzles selected',
                  style: const TextStyle(color: Colors.blueGrey),
                ),
                const SizedBox(height: 10),
                if (availableNozzles.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        'No active nozzles are configured for this outlet. '
                        'Configure nozzles before creating a shift.',
                      ),
                    ),
                  )
                else
                  ...availableNozzles.map((nozzle) {
                    final fuelColor = _fuelColor(nozzle.fuelType);
                    final isSelected = _selectedNozzleIds.contains(nozzle.id);

                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: CheckboxListTile(
                        value: isSelected,
                        onChanged: _isSaving
                            ? null
                            : (selected) {
                                setState(() {
                                  if (selected == true) {
                                    _selectedNozzleIds.add(nozzle.id);
                                  } else {
                                    _selectedNozzleIds.remove(nozzle.id);
                                  }
                                });
                              },
                        title: Text(
                          'Nozzle ${nozzle.nozzleNumber}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          '${nozzle.fuelType} • Position '
                          '${nozzle.positionNumber}',
                          style: TextStyle(color: fuelColor),
                        ),
                        activeColor: const Color(0xFF1746A2),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    );
                  }),
                const SizedBox(height: 20),
                SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _isSaving || availableNozzles.isEmpty
                        ? null
                        : () => _createShift(availableNozzles),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1746A2),
                      foregroundColor: Colors.white,
                    ),
                    child: _isSaving
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text(
                            'CREATE SHIFT & ASSIGN NOZZLES',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                  ),
                ),
                _buildOpenShiftsSection(),
                const SizedBox(height: 24),
              ],
            );
          },
        ),
      ),
    );
  }
}
