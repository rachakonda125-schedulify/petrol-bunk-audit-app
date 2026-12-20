import 'package:material_ui/material_ui.dart';

import '../data/database_provider.dart';
import '../data/authentication_repository.dart';
import '../data/outlet_repository.dart';
import '../domain/app_role.dart';
import 'dispenser_configuration_screen.dart';
import 'manager_dashboard_screen.dart';
import 'owner_dashboard_screen.dart';

class AuthenticatedDashboardScreen extends StatelessWidget {
  const AuthenticatedDashboardScreen({super.key, required this.session});

  final AuthenticatedSession session;

  Future<Widget> _buildDashboard() async {
    if (session.role != AppRole.owner && session.role != AppRole.manager) {
      throw StateError('Owner or Manager access is required.');
    }
    await authenticationRepository.requireActiveSession(session);
    final repository = OutletRepository(appDatabase);
    final outlet = await repository.getOutlet(session.outletId);
    if (outlet == null) throw StateError('Outlet not found.');
    final pumps = await repository.getPumps(session.outletId);
    final configured = await repository.isDispenserConfigurationComplete(
      session.outletId,
    );
    if (!configured) {
      return DispenserConfigurationScreen(
        outletId: session.outletId,
        repository: repository,
        session: session,
        expectedMsNozzles: 4,
        expectedHsdNozzles: 4,
      );
    }
    var msCount = 0;
    var hsdCount = 0;
    for (final pump in pumps) {
      for (final face in await repository.getPumpFaces(pump.id)) {
        for (final nozzle in await repository.getNozzlesForFace(face.id)) {
          if (nozzle.fuelType == 'MS') msCount++;
          if (nozzle.fuelType == 'HSD') hsdCount++;
        }
      }
    }
    if (session.role == AppRole.manager) {
      return ManagerDashboardScreen(
        outletId: session.outletId,
        managerName: session.displayName,
        outletName: outlet.name,
        numberOfPumps: pumps.length,
        msNozzleCount: msCount,
        hsdNozzleCount: hsdCount,
        session: session,
        database: appDatabase,
      );
    }
    return OwnerDashboardScreen(
      outletId: session.outletId,
      ownerName: session.displayName,
      outletName: outlet.name,
      numberOfPumps: pumps.length,
      msNozzleCount: msCount,
      hsdNozzleCount: hsdCount,
      session: session,
      database: appDatabase,
    );
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<Widget>(
    future: _buildDashboard(),
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return Scaffold(
          body: Center(child: Text('Unable to load outlet information.')),
        );
      }
      if (!snapshot.hasData) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }
      return snapshot.data!;
    },
  );
}
