import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/dashboard_sales_repository.dart';
import '../data/database_provider.dart';
import '../data/duty_less_repository.dart';
import '../domain/app_role.dart';
import '../widgets/authenticated_session_guard.dart';

class DutyLessScreen extends StatefulWidget {
  const DutyLessScreen({super.key, required this.session});

  final AuthenticatedSession session;

  @override
  State<DutyLessScreen> createState() => _DutyLessScreenState();
}

class _DutyLessScreenState extends State<DutyLessScreen> {
  late final DutyLessRepository _repository;
  late Future<List<DutyLessEntry>> _future;

  @override
  void initState() {
    super.initState();
    _repository = DutyLessRepository(appDatabase, authenticationRepository);
    _future = _repository.listOutletEntries(widget.session.outletId);
  }

  Future<void> _update(DutyLessEntry entry, String status) async {
    final reason = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Mark $status'),
        content: TextField(
          controller: reason,
          decoration: const InputDecoration(labelText: 'Reason'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await _repository.updateStatus(
        actor: widget.session,
        entryId: entry.id,
        status: status,
        reason: reason.text,
      );
      setState(() {
        _future = _repository.listOutletEntries(widget.session.outletId);
      });
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$error')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final role = widget.session.role;
    if (role != AppRole.owner &&
        role != AppRole.manager &&
        role != AppRole.accountant) {
      return const Scaffold(
        body: Center(child: Text('Duty Less access is required.')),
      );
    }
    return AuthenticatedSessionGuard(
      session: widget.session,
      child: Scaffold(
        appBar: AppBar(title: const Text('Duty Less Ledger')),
        body: FutureBuilder<List<DutyLessEntry>>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(child: Text('Unable to load Duty Less ledger.'));
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final entries = snapshot.data!;
            if (entries.isEmpty) {
              return const Center(child: Text('No Duty Less entries yet.'));
            }
            return ListView(
              children: entries
                  .map(
                    (entry) => ListTile(
                      title: Text(
                        '${formatRupees(entry.amountPaise)} • ${entry.status}',
                      ),
                      subtitle: Text(
                        'Employee ${entry.employeeId} • ${entry.recordedAt}',
                      ),
                      trailing: entry.status == 'PENDING'
                          ? PopupMenuButton<String>(
                              onSelected: (status) => _update(entry, status),
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: 'RECOVERED',
                                  child: Text('Recovered'),
                                ),
                                PopupMenuItem(
                                  value: 'WAIVED',
                                  child: Text('Waived'),
                                ),
                                PopupMenuItem(
                                  value: 'ADJUSTED',
                                  child: Text('Adjusted'),
                                ),
                              ],
                            )
                          : null,
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ),
    );
  }
}
