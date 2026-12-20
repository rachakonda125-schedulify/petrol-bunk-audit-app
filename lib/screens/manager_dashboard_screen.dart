import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../domain/app_role.dart';
import 'owner_dashboard_screen.dart';

class ManagerDashboardScreen extends StatelessWidget {
  const ManagerDashboardScreen({
    super.key,
    required this.outletId,
    required this.managerName,
    required this.outletName,
    required this.numberOfPumps,
    required this.msNozzleCount,
    required this.hsdNozzleCount,
    required this.session,
    this.database,
  });

  final String outletId;
  final String managerName;
  final String outletName;
  final int numberOfPumps;
  final int msNozzleCount;
  final int hsdNozzleCount;
  final AuthenticatedSession session;
  final AppDatabase? database;

  @override
  Widget build(BuildContext context) {
    if (session.role != AppRole.manager) {
      return const Scaffold(
        body: Center(child: Text('Manager access is required.')),
      );
    }
    return OwnerDashboardScreen(
      outletId: outletId,
      ownerName: managerName,
      outletName: outletName,
      numberOfPumps: numberOfPumps,
      msNozzleCount: msNozzleCount,
      hsdNozzleCount: hsdNozzleCount,
      session: session,
      database: database,
    );
  }
}
