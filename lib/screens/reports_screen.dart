import 'package:material_ui/material_ui.dart';

import '../data/authentication_repository.dart';
import '../data/database_provider.dart';
import '../data/report_repository.dart';
import '../domain/app_role.dart';
import '../widgets/authenticated_session_guard.dart';
import '../widgets/report_download.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key, required this.session});

  final AuthenticatedSession session;

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  String _report = 'Select a report to generate it from persisted records.';
  bool _loading = false;

  Future<void> _generate(String type, String filename) async {
    setState(() => _loading = true);
    try {
      final contents = await ReportRepository(
        appDatabase,
        authenticationRepository,
      ).buildReport(actor: widget.session, reportType: type);
      downloadTextFile(filename, contents);
      setState(() => _report = contents);
    } catch (error) {
      setState(() => _report = 'Unable to generate report: $error');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final role = widget.session.role;
    if (role != AppRole.owner &&
        role != AppRole.manager &&
        role != AppRole.accountant) {
      return const Scaffold(
        body: Center(child: Text('Report access is required.')),
      );
    }
    const reports = [
      ('daily', 'Daily outlet performance', 'daily-outlet-performance.csv'),
      ('shift', 'Shift performance', 'shift-performance.csv'),
      ('employee', 'Employee performance', 'employee-performance.csv'),
      ('nozzle', 'Nozzle sales', 'nozzle-sales.csv'),
      ('product', 'Product sales', 'product-sales.csv'),
      ('handover', 'Payment handovers', 'payment-handovers.csv'),
      ('stock', 'Tank stock and reconciliation', 'tank-stock.csv'),
      ('testing', 'Testing records', 'testing-records.csv'),
      ('audit', 'Audit history', 'audit-history.csv'),
    ];
    return AuthenticatedSessionGuard(
      session: widget.session,
      child: Scaffold(
        appBar: AppBar(title: const Text('Reports')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (_loading) const LinearProgressIndicator(),
            ...reports.map(
              (report) => ListTile(
                title: Text(report.$2),
                trailing: const Icon(Icons.download),
                onTap: () => _generate(report.$1, report.$3),
              ),
            ),
            const SizedBox(height: 12),
            SelectableText(_report),
          ],
        ),
      ),
    );
  }
}
