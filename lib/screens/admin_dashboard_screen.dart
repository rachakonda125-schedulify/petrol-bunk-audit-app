import 'package:material_ui/material_ui.dart';

import '../data/admin_repository.dart';
import '../data/app_database.dart';
import '../data/database_provider.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key, required this.session});

  final AdminSession session;

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  late final AdminRepository _repository;
  late Future<List<Outlet>> _outlets;
  late Future<Map<String, Object?>> _health;

  @override
  void initState() {
    super.initState();
    _repository = AdminRepository(appDatabase)..currentSession = widget.session;
    _reload();
  }

  void _reload() {
    _outlets = _repository.listOutlets(widget.session);
    _health = _repository.health(widget.session);
  }

  Future<void> _setStatus(Outlet outlet, String status) async {
    final reason = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('$status ${outlet.name}'),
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
      await _repository.setOutletStatus(
        actor: widget.session,
        outletId: outlet.id,
        status: status,
        reason: reason.text,
      );
      setState(_reload);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$error')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FutureBuilder<Map<String, Object?>>(
            future: _health,
            builder: (context, snapshot) {
              final health = snapshot.data;
              if (health == null) return const LinearProgressIndicator();
              return Text(
                'Outlets ${health['outlets']} • Failed payments ${health['failedPayments']} • Schema ${health['schemaVersion']}',
              );
            },
          ),
          const SizedBox(height: 12),
          FutureBuilder<List<Outlet>>(
            future: _outlets,
            builder: (context, snapshot) {
              final outlets = snapshot.data ?? const <Outlet>[];
              if (outlets.isEmpty) {
                return const Text('No outlets registered.');
              }
              return Column(
                children: outlets
                    .map(
                      (outlet) => Card(
                        child: ListTile(
                          title: Text(outlet.name),
                          subtitle: Text(outlet.id),
                          trailing: PopupMenuButton<String>(
                            onSelected: (status) => _setStatus(outlet, status),
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                value: 'ACTIVE',
                                child: Text('Activate'),
                              ),
                              PopupMenuItem(
                                value: 'SUSPENDED',
                                child: Text('Suspend'),
                              ),
                              PopupMenuItem(
                                value: 'FROZEN',
                                child: Text('Freeze'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
