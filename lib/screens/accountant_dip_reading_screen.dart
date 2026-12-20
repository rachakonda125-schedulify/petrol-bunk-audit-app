import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/dashboard_sales_repository.dart';
import '../data/database_provider.dart';
import '../data/dip_reading_repository.dart';
import '../data/tank_repository.dart';
import '../domain/app_role.dart';
import '../widgets/authenticated_session_guard.dart';

class AccountantDipReadingScreen extends StatefulWidget {
  const AccountantDipReadingScreen({super.key, required this.session});

  final AuthenticatedSession session;

  @override
  State<AccountantDipReadingScreen> createState() =>
      _AccountantDipReadingScreenState();
}

class _AccountantDipReadingScreenState extends State<AccountantDipReadingScreen> {
  late final TankRepository _tanks;
  late final DipReadingRepository _dips;
  late Future<List<Tank>> _tanksFuture;
  late Future<List<DipReading>> _historyFuture;
  Tank? _selected;
  final _measurement = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _tanks = TankRepository(appDatabase, authenticationRepository);
    _dips = DipReadingRepository(appDatabase, authenticationRepository);
    _reload();
  }

  void _reload() {
    _tanksFuture = _tanks.getActiveTanks(widget.session.outletId);
    _historyFuture = _dips.listOutletDipHistory(actor: widget.session);
  }

  @override
  void dispose() {
    _measurement.dispose();
    super.dispose();
  }

  int _tenths(String value) {
    final text = value.trim();
    if (!RegExp(r'^\d+(\.\d)?$').hasMatch(text)) {
      throw const FormatException('Enter dip in millimetres with one decimal.');
    }
    final parts = text.split('.');
    final whole = int.parse(parts[0]);
    final decimal = parts.length == 1 ? 0 : int.parse(parts[1]);
    return whole * 10 + decimal;
  }

  Future<void> _save() async {
    final tank = _selected;
    if (tank == null) return;
    if (!await AuthenticatedSessionGuard.ensureActive(
      context,
      widget.session,
      repository: authenticationRepository,
    )) {
      return;
    }
    setState(() => _saving = true);
    try {
      final result = await _dips.recordDailyDip(
        actor: widget.session,
        tankId: tank.id,
        measurementTenthsMillimetre: _tenths(_measurement.text),
        submissionId: 'dip_${tank.id}_${DateTime.now().microsecondsSinceEpoch}',
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Dip saved: ${formatLitres(result.calculatedMilliLitres)}.',
          ),
        ),
      );
      setState(_reload);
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
    if (widget.session.role != AppRole.accountant) {
      return const Scaffold(
        body: Center(child: Text('Accountant access is required.')),
      );
    }
    return AuthenticatedSessionGuard(
      session: widget.session,
      child: Scaffold(
        appBar: AppBar(title: const Text('Tank Dip Readings')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            FutureBuilder<List<Tank>>(
              future: _tanksFuture,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Text('Unable to load tanks: ${snapshot.error}');
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final tanks = snapshot.data!;
                if (tanks.isEmpty) {
                  return const Text('No tanks are configured for this outlet.');
                }
                return DropdownButtonFormField<Tank>(
                  initialValue: _selected,
                  decoration: const InputDecoration(
                    labelText: 'Tank',
                    border: OutlineInputBorder(),
                  ),
                  items: tanks
                      .map(
                        (tank) => DropdownMenuItem(
                          value: tank,
                          child: Text('Tank ${tank.tankNumber}'),
                        ),
                      )
                      .toList(),
                  onChanged: (tank) => setState(() => _selected = tank),
                );
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _measurement,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Dip measurement (mm)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _saving ? null : _save,
              child: const Text('SAVE DIP READING'),
            ),
            const SizedBox(height: 24),
            const Text(
              'Dip history',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            FutureBuilder<List<DipReading>>(
              future: _historyFuture,
              builder: (context, snapshot) {
                final rows = snapshot.data ?? const <DipReading>[];
                if (rows.isEmpty) return const Text('No dip readings yet.');
                return Column(
                  children: rows
                      .map(
                        (row) => ListTile(
                          title: Text(
                            '${row.measurementTenthsMillimetre / 10} mm',
                          ),
                          subtitle: Text(
                            '${formatLitres(row.calculatedMilliLitres)} • ${row.recordedAt}',
                          ),
                        ),
                      )
                      .toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
