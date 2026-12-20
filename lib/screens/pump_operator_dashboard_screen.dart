import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/database_provider.dart';
import '../data/employee_repository.dart';
import '../data/shift_repository.dart';
import '../domain/app_role.dart';
import '../widgets/authenticated_session_guard.dart';
import 'nozzle_reading_screen.dart';

class PumpOperatorDashboardScreen extends StatefulWidget {
  const PumpOperatorDashboardScreen({
    super.key,
    required this.session,
    this.authentication,
    this.database,
  });

  final AuthenticatedSession session;
  final AuthenticationRepository? authentication;
  final AppDatabase? database;

  @override
  State<PumpOperatorDashboardScreen> createState() =>
      _PumpOperatorDashboardScreenState();
}

class _PumpOperatorDashboardScreenState
    extends State<PumpOperatorDashboardScreen> {
  late final Future<List<_AssignedShift>> _shifts = _loadShifts();
  late final _authentication =
      widget.authentication ?? authenticationRepository;
  late final _database = widget.database ?? appDatabase;

  Future<List<_AssignedShift>> _loadShifts() async {
    if (widget.session.role != AppRole.pumpOperator) {
      throw StateError('Pump Operator access is required.');
    }
    await _authentication.requirePermission(
      widget.session,
      AppPermission.recordNozzleReadings,
    );
    final repository = ShiftRepository(_database);
    final openShifts = await repository.getOpenShifts(widget.session.outletId);
    final assigned = <_AssignedShift>[];
    final employeeRepository = EmployeeRepository(
      _database,
      _authentication,
    );
    for (final shift in openShifts) {
      final assignedEmployees = await employeeRepository.getEmployeesForShift(
        shift.id,
      );
      final isAssigned = shift.operatorAccountId == widget.session.accountId ||
          assignedEmployees.any(
            (employee) => employee.accountId == widget.session.accountId,
          );
      if (!isAssigned) continue;
      final nozzles = await repository.getNozzlesAssignedToShift(
        shift.id,
        activeOnly: true,
      );
      assigned.add(_AssignedShift(shift, nozzles));
    }
    return assigned;
  }

  Future<void> _signOut() async {
    await _authentication.signOut();
    if (mounted) {
      Navigator.of(context).pushNamedAndRemoveUntil('/', (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) => AuthenticatedSessionGuard(
    session: widget.session,
    authenticationRepository: _authentication,
    child: Scaffold(
      appBar: AppBar(
        title: const Text('Pump Operator'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: _signOut,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: FutureBuilder<List<_AssignedShift>>(
        future: _shifts,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Session expired. Sign in again.'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final shifts = snapshot.data!;
          if (shifts.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No active open shift is assigned to your account. Ask the outlet Owner or Manager to assign one.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Welcome, ${widget.session.displayName}'),
              const SizedBox(height: 12),
              ...shifts.map(
                (entry) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Open shift • ${entry.shift.startedAt.toLocal()}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        if (entry.nozzles.isEmpty)
                          const Text(
                            'No active nozzles are assigned to this shift.',
                          )
                        else
                          ...entry.nozzles.map(
                            (nozzle) => ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.speed),
                              title: Text('Nozzle ${nozzle.nozzleNumber}'),
                              subtitle: Text(
                                '${nozzle.fuelType} • Position ${nozzle.positionNumber}',
                              ),
                            ),
                          ),
                        if (entry.nozzles.isNotEmpty)
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () async {
                                if (!await AuthenticatedSessionGuard.ensureActive(
                                  context,
                                  widget.session,
                                  repository: _authentication,
                                )) {
                                  return;
                                }
                                if (!context.mounted) return;
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => NozzleReadingScreen(
                                      outletId: widget.session.outletId,
                                      msNozzleCount: 0,
                                      hsdNozzleCount: 0,
                                      session: widget.session,
                                      database: _database,
                                      authentication: _authentication,
                                      initialShiftId: entry.shift.id,
                                    ),
                                  ),
                                );
                              },
                              child: const Text('ENTER NOZZLE READINGS'),
                            ),
                          ),
                      ],
                    ),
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

class _AssignedShift {
  const _AssignedShift(this.shift, this.nozzles);

  final Shift shift;
  final List<Nozzle> nozzles;
}
