import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/calibration_repository.dart';
import '../data/database_provider.dart';
import '../domain/app_role.dart';
import '../widgets/authenticated_session_guard.dart';

class CalibrationManagementScreen extends StatefulWidget {
  const CalibrationManagementScreen({
    super.key,
    required this.session,
    required this.tank,
  });

  final AuthenticatedSession session;
  final Tank tank;

  @override
  State<CalibrationManagementScreen> createState() =>
      _CalibrationManagementScreenState();
}

class _CalibrationManagementScreenState
    extends State<CalibrationManagementScreen> {
  final _min = TextEditingController();
  final _max = TextEditingController();
  final _perMm = TextEditingController();
  final _reference = TextEditingController();
  final _points = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _min.dispose();
    _max.dispose();
    _perMm.dispose();
    _reference.dispose();
    _points.dispose();
    super.dispose();
  }

  Map<int, int> _parsePoints() {
    final values = <int, int>{};
    for (final line in _points.text.split('\n')) {
      final text = line.trim();
      if (text.isEmpty) continue;
      final parts = text.split(',');
      if (parts.length != 2) {
        throw const FormatException('Use one chart point per line: mm,milli-litres');
      }
      values[int.parse(parts[0].trim())] = int.parse(parts[1].trim());
    }
    return values;
  }

  Future<void> _publish() async {
    setState(() => _saving = true);
    try {
      await CalibrationRepository(
        appDatabase,
        authenticationRepository,
      ).publishCalibration(
        actor: widget.session,
        tankId: widget.tank.id,
        minimumWholeMillimetre: int.parse(_min.text.trim()),
        maximumWholeMillimetre: int.parse(_max.text.trim()),
        perMillimetreMilliLitres: int.parse(_perMm.text.trim()),
        chartValuesMilliLitres: _parsePoints(),
        chartReference: _reference.text,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Calibration published.')),
      );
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
    if (role != AppRole.owner && role != AppRole.manager) {
      return const Scaffold(
        body: Center(child: Text('Owner or Manager access is required.')),
      );
    }
    return AuthenticatedSessionGuard(
      session: widget.session,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Calibration • Tank ${widget.tank.tankNumber}'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextField(
              controller: _reference,
              decoration: const InputDecoration(
                labelText: 'Calibration chart reference',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _min,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Minimum whole mm',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _max,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Maximum whole mm',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _perMm,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Per 1 mm value (milli-litres)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _points,
              maxLines: 8,
              decoration: const InputDecoration(
                labelText: 'Chart points, one per line: mm,milli-litres',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _saving ? null : _publish,
              child: const Text('PUBLISH CALIBRATION'),
            ),
          ],
        ),
      ),
    );
  }
}
