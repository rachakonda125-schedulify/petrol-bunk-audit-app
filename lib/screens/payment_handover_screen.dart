import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/dashboard_sales_repository.dart';
import '../data/database_provider.dart';
import '../data/payment_handover_repository.dart';
import '../data/shift_repository.dart';
import '../domain/app_role.dart';
import '../widgets/authenticated_session_guard.dart';

class PaymentHandoverScreen extends StatefulWidget {
  const PaymentHandoverScreen({
    super.key,
    required this.session,
    this.database,
    this.authentication,
  });

  final AuthenticatedSession session;
  final AppDatabase? database;
  final AuthenticationRepository? authentication;

  @override
  State<PaymentHandoverScreen> createState() => _PaymentHandoverScreenState();
}

class _PaymentHandoverScreenState extends State<PaymentHandoverScreen> {
  late final AppDatabase _database;
  late final AuthenticationRepository _authentication;
  late final ShiftRepository _shifts;
  late final PaymentHandoverRepository _handovers;
  late Future<List<Shift>> _shiftsFuture;

  Shift? _selectedShift;
  int _salesPaise = 0;
  final _cash = TextEditingController(text: '0');
  final _upi = TextEditingController(text: '0');
  final _card = TextEditingController(text: '0');
  final _other = TextEditingController(text: '0');
  final _actualCash = TextEditingController(text: '0');
  final _explanation = TextEditingController();
  final _correctionReason = TextEditingController();
  PaymentHandover? _existing;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _database = widget.database ?? appDatabase;
    _authentication = widget.authentication ?? authenticationRepository;
    _shifts = ShiftRepository(_database, authentication: _authentication);
    _handovers = PaymentHandoverRepository(_database, _authentication);
    _shiftsFuture = _shifts.getOutletShifts(widget.session.outletId);
  }

  @override
  void dispose() {
    _cash.dispose();
    _upi.dispose();
    _card.dispose();
    _other.dispose();
    _actualCash.dispose();
    _explanation.dispose();
    _correctionReason.dispose();
    super.dispose();
  }

  int _paise(String value) {
    final text = value.trim();
    if (!RegExp(r'^\d+(\.\d{1,2})?$').hasMatch(text)) {
      throw const FormatException('Enter amounts in rupees with up to 2 decimals.');
    }
    final parts = text.split('.');
    final rupees = int.parse(parts[0]);
    final paise = parts.length == 1 ? 0 : int.parse(parts[1].padRight(2, '0'));
    return rupees * 100 + paise;
  }

  Future<void> _selectShift(Shift? shift) async {
    if (shift == null) return;
    final sales = await _handovers.totalSalesPaiseForShift(shift.id);
    final existing = await _handovers.getHandoverForShift(shift.id);
    setState(() {
      _selectedShift = shift;
      _salesPaise = sales;
      _existing = existing;
    });
  }

  Future<void> _save() async {
    final shift = _selectedShift;
    if (shift == null) return;
    if (!await AuthenticatedSessionGuard.ensureActive(
      context,
      widget.session,
      repository: _authentication,
    )) {
      return;
    }
    setState(() => _saving = true);
    try {
      if (_existing != null) {
        await _handovers.correctHandover(
          actor: widget.session,
          handoverId: _existing!.id,
          cashCollectedPaise: _paise(_cash.text),
          upiPaise: _paise(_upi.text),
          cardPaise: _paise(_card.text),
          otherNonCashPaise: _paise(_other.text),
          actualCashHandedOverPaise: _paise(_actualCash.text),
          reason: _correctionReason.text,
        );
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Correction saved. The original handover was preserved.',
            ),
          ),
        );
      } else {
        final handover = await _handovers.recordHandover(
          actor: widget.session,
          id: 'handover_${shift.id}',
          shiftId: shift.id,
          cashCollectedPaise: _paise(_cash.text),
          upiPaise: _paise(_upi.text),
          cardPaise: _paise(_card.text),
          otherNonCashPaise: _paise(_other.text),
          actualCashHandedOverPaise: _paise(_actualCash.text),
          explanation: _explanation.text,
        );
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Handover saved. Cash difference ${formatRupees(handover.cashDifferencePaise)}.',
            ),
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$error')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final role = widget.session.role;
    if (role != AppRole.owner &&
        role != AppRole.manager &&
        role != AppRole.accountant) {
      return const Scaffold(
        body: Center(child: Text('Payment handover access is required.')),
      );
    }
    return AuthenticatedSessionGuard(
      session: widget.session,
      authenticationRepository: _authentication,
      child: Scaffold(
        appBar: AppBar(title: const Text('Payment Handover')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            FutureBuilder<List<Shift>>(
              future: _shiftsFuture,
              builder: (context, snapshot) {
                final shifts = snapshot.data ?? const <Shift>[];
                return DropdownButtonFormField<Shift>(
                  initialValue: _selectedShift,
                  decoration: const InputDecoration(
                    labelText: 'Shift',
                    border: OutlineInputBorder(),
                  ),
                  items: shifts
                      .map(
                        (shift) => DropdownMenuItem(
                          value: shift,
                          child: Text(
                            '${shift.employeeName} • ${shift.status}',
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: _selectShift,
                );
              },
            ),
            const SizedBox(height: 12),
            Text('Total nozzle sales: ${formatRupees(_salesPaise)}'),
            if (_existing != null) ...[
              const SizedBox(height: 8),
              Text(
                'Original handover is immutable. Cash ${formatRupees(_existing!.actualCashHandedOverPaise)}, difference ${formatRupees(_existing!.cashDifferencePaise)}.',
              ),
            ],
            const SizedBox(height: 12),
            _field(_cash, 'Cash collected'),
            _field(_upi, 'PhonePe / UPI'),
            _field(_card, 'Card'),
            _field(_other, 'Other non-cash collections'),
            _field(_actualCash, 'Actual cash handed over'),
            TextField(
              controller: _explanation,
              decoration: const InputDecoration(
                labelText: 'Discrepancy explanation',
                border: OutlineInputBorder(),
              ),
            ),
            if (_existing != null) ...[
              const SizedBox(height: 12),
              TextField(
                controller: _correctionReason,
                decoration: const InputDecoration(
                  labelText: 'Correction reason',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _saving ? null : _save,
              child: Text(
                _existing == null ? 'SAVE HANDOVER' : 'SAVE CORRECTION',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
