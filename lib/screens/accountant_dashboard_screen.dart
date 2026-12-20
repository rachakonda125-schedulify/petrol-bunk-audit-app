import 'package:material_ui/material_ui.dart';

import '../data/authentication_repository.dart';
import '../data/database_provider.dart';
import '../domain/app_role.dart';
import '../widgets/authenticated_session_guard.dart';
import 'accountant_dip_reading_screen.dart';
import 'analytics_screen.dart';
import 'duty_less_screen.dart';
import 'nozzle_reading_screen.dart';
import 'payment_handover_screen.dart';
import 'reports_screen.dart';

class AccountantDashboardScreen extends StatelessWidget {
  const AccountantDashboardScreen({super.key, required this.session});

  final AuthenticatedSession session;

  @override
  Widget build(BuildContext context) {
    if (session.role != AppRole.accountant) {
      return const Scaffold(
        body: Center(child: Text('Accountant access is required.')),
      );
    }
    return AuthenticatedSessionGuard(
      session: session,
      child: Scaffold(
        appBar: AppBar(title: const Text('Accountant Dashboard')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ListTile(
              title: const Text('Nozzle Readings'),
              subtitle: const Text('Enter authorized operational readings'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => NozzleReadingScreen(
                    outletId: session.outletId,
                    msNozzleCount: 0,
                    hsdNozzleCount: 0,
                    session: session,
                    database: appDatabase,
                    authentication: authenticationRepository,
                  ),
                ),
              ),
            ),
            ListTile(
              title: const Text('Payment Handover'),
              subtitle: const Text('Record cash and non-cash collections'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PaymentHandoverScreen(session: session),
                ),
              ),
            ),
            ListTile(
              title: const Text('Tank Dip Readings'),
              subtitle: const Text('Enter daily dip measurements'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      AccountantDipReadingScreen(session: session),
                ),
              ),
            ),
            ListTile(
              title: const Text('Duty Less Ledger'),
              subtitle: const Text('Review employee cash shortfalls'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DutyLessScreen(session: session),
                ),
              ),
            ),
            ListTile(
              title: const Text('Analytics'),
              subtitle: const Text('Daily, weekly and monthly sales'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AnalyticsScreen(session: session),
                ),
              ),
            ),
            ListTile(
              title: const Text('Reports'),
              subtitle: const Text('Download persisted outlet reports'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ReportsScreen(session: session),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
