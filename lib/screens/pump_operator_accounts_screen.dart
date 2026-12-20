import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/database_provider.dart';
import '../domain/app_role.dart';
import '../widgets/authenticated_session_guard.dart';

class PumpOperatorAccountsScreen extends StatefulWidget {
  const PumpOperatorAccountsScreen({super.key, required this.session});

  final AuthenticatedSession session;

  @override
  State<PumpOperatorAccountsScreen> createState() =>
      _PumpOperatorAccountsScreenState();
}

class _PumpOperatorAccountsScreenState
    extends State<PumpOperatorAccountsScreen> {
  final _name = TextEditingController();
  final _mobile = TextEditingController();
  final _credential = TextEditingController();
  late Future<List<Account>> _accounts;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _accounts = authenticationRepository.getPumpOperators(
      actor: widget.session,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AuthenticatedSessionGuard.ensureActive(context, widget.session);
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _mobile.dispose();
    _credential.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    if (_busy) return;
    if (!await AuthenticatedSessionGuard.ensureActive(
      context,
      widget.session,
    )) {
      return;
    }
    setState(() => _busy = true);
    try {
      await authenticationRepository.createPumpOperator(
        actor: widget.session,
        id: 'pump_operator_${DateTime.now().microsecondsSinceEpoch}',
        displayName: _name.text,
        mobileNumber: _mobile.text,
        initialCredential: _credential.text,
      );
      _name.clear();
      _mobile.clear();
      _credential.clear();
      if (mounted) {
        setState(
          () => _accounts = authenticationRepository.getPumpOperators(
            actor: widget.session,
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Could not create Pump Operator account. Check the details and your access.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _deactivate(Account account) async {
    if (!await AuthenticatedSessionGuard.ensureActive(
      context,
      widget.session,
    )) {
      return;
    }
    try {
      await authenticationRepository.deactivatePumpOperator(
        actor: widget.session,
        pumpOperatorId: account.id,
      );
      if (mounted) {
        setState(
          () => _accounts = authenticationRepository.getPumpOperators(
            actor: widget.session,
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not deactivate Pump Operator account.'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.session.role != AppRole.owner) {
      return const Scaffold(
        body: Center(child: Text('Owner access is required.')),
      );
    }
    return AuthenticatedSessionGuard(
      session: widget.session,
      child: Scaffold(
        appBar: AppBar(title: const Text('Pump Operator Accounts')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextField(
              controller: _name,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: 'Operator name'),
            ),
            TextField(
              controller: _mobile,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Mobile number'),
            ),
            TextField(
              controller: _credential,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Initial password'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _busy ? null : _create,
              child: const Text('CREATE PUMP OPERATOR'),
            ),
            const Divider(height: 32),
            FutureBuilder<List<Account>>(
              future: _accounts,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Text('Unable to load Pump Operator accounts.');
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.data!.isEmpty) {
                  return const Text(
                    'No Pump Operator accounts have been created.',
                  );
                }
                return Column(
                  children: snapshot.data!
                      .map(
                        (account) => ListTile(
                          title: Text(account.displayName),
                          subtitle: Text(
                            '${account.mobileNumber} • ${account.isActive ? 'Active' : 'Inactive'}',
                          ),
                          trailing: account.isActive
                              ? IconButton(
                                  tooltip: 'Deactivate',
                                  onPressed: () => _deactivate(account),
                                  icon: const Icon(Icons.person_off_outlined),
                                )
                              : null,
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
