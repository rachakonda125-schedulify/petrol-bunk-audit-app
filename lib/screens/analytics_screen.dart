import 'package:material_ui/material_ui.dart';

import '../data/analytics_repository.dart';
import '../data/authentication_repository.dart';
import '../data/database_provider.dart';
import '../domain/app_role.dart';
import '../widgets/authenticated_session_guard.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key, required this.session});

  final AuthenticatedSession session;

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  String _period = 'daily';
  late Future<List<AnalyticsRow>> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<List<AnalyticsRow>> _load() {
    return AnalyticsRepository(
      appDatabase,
      authenticationRepository,
    ).load(actor: widget.session, period: _period);
  }

  @override
  Widget build(BuildContext context) {
    final role = widget.session.role;
    if (role != AppRole.owner &&
        role != AppRole.manager &&
        role != AppRole.accountant) {
      return const Scaffold(
        body: Center(child: Text('Analytics access is required.')),
      );
    }
    return AuthenticatedSessionGuard(
      session: widget.session,
      child: Scaffold(
        appBar: AppBar(title: const Text('Sales and Business Analytics')),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: DropdownButtonFormField<String>(
                initialValue: _period,
                items: const [
                  DropdownMenuItem(value: 'daily', child: Text('Daily')),
                  DropdownMenuItem(value: 'weekly', child: Text('Weekly')),
                  DropdownMenuItem(value: 'monthly', child: Text('Monthly')),
                ],
                onChanged: (value) {
                  if (value == null) return;
                  setState(() {
                    _period = value;
                    _future = _load();
                  });
                },
              ),
            ),
            Expanded(
              child: FutureBuilder<List<AnalyticsRow>>(
                future: _future,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return const Center(child: Text('Unable to load analytics.'));
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final rows = snapshot.data!;
                  if (rows.isEmpty) {
                    return const Center(child: Text('No analytics records yet.'));
                  }
                  return ListView(
                    children: rows
                        .map(
                          (row) => ListTile(
                            title: Text(row.label),
                            trailing: Text(row.value),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
