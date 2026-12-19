import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/database_provider.dart';

class ManagerAccountsScreen extends StatefulWidget {
  const ManagerAccountsScreen({
    super.key,
    required this.session,
    this.repository,
  });

  final AuthenticatedSession session;
  final AuthenticationRepository? repository;

  @override
  State<ManagerAccountsScreen> createState() => _ManagerAccountsScreenState();
}

class _ManagerAccountsScreenState extends State<ManagerAccountsScreen> {
  AuthenticationRepository get _authenticationRepository =>
      widget.repository ?? authenticationRepository;

  late Future<List<Account>> _managers;
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _pinController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _managers = _authenticationRepository.getManagers(actor: widget.session);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _createManager() async {
    if (!AuthenticationRepository.isValidManagerPin(_pinController.text)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('PIN must be exactly 8 digits.')),
      );
      return;
    }
    try {
      await _authenticationRepository.createManager(
        actor: widget.session,
        id: 'manager_${DateTime.now().microsecondsSinceEpoch}',
        displayName: _nameController.text,
        mobileNumber: _mobileController.text,
        initialPin: _pinController.text,
      );
      _nameController.clear();
      _mobileController.clear();
      _pinController.clear();
      if (mounted) {
        setState(
          () => _managers = _authenticationRepository.getManagers(
            actor: widget.session,
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Could not create Manager account. Check the details and your access.',
            ),
          ),
        );
      }
    }
  }

  Future<void> _resetPin(Account manager) async {
    final newPin = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Reset PIN for ${manager.displayName}'),
        content: _ResetManagerPinForm(
          onCancel: () => Navigator.pop(context),
          onSubmit: (pin) => Navigator.pop(context, pin),
        ),
      ),
    );
    if (newPin != null) {
      try {
        await _authenticationRepository.resetManagerPin(
          actor: widget.session,
          managerId: manager.id,
          newPin: newPin,
        );
      } catch (_) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not reset PIN. Check your access.'),
            ),
          );
        }
      }
    }
  }

  Future<void> _deactivate(Account manager) async {
    try {
      await _authenticationRepository.deactivateManager(
        actor: widget.session,
        managerId: manager.id,
      );
      if (mounted) {
        setState(
          () => _managers = _authenticationRepository.getManagers(
            actor: widget.session,
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Could not deactivate Manager account. Check your access.',
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Manager Accounts')),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          controller: _nameController,
          decoration: const InputDecoration(labelText: 'Manager name'),
        ),
        TextField(
          controller: _mobileController,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(
            labelText: 'Individual mobile number',
          ),
        ),
        TextField(
          controller: _pinController,
          keyboardType: TextInputType.number,
          obscureText: true,
          decoration: const InputDecoration(labelText: 'Initial PIN'),
        ),
        ElevatedButton(
          onPressed: _createManager,
          child: const Text('CREATE MANAGER'),
        ),
        const Divider(height: 32),
        FutureBuilder<List<Account>>(
          future: _managers,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Text('Unable to load Manager accounts.');
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            return Column(
              children: snapshot.data!
                  .map(
                    (manager) => ListTile(
                      title: Text(manager.displayName),
                      subtitle: Text(
                        '${manager.mobileNumber} • ${manager.isActive ? 'Active' : 'Inactive'}',
                      ),
                      trailing: manager.isActive
                          ? PopupMenuButton<String>(
                              onSelected: (action) {
                                if (action == 'reset') {
                                  _resetPin(manager);
                                }
                                if (action == 'deactivate') {
                                  _deactivate(manager);
                                }
                              },
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: 'reset',
                                  child: Text('Reset PIN'),
                                ),
                                PopupMenuItem(
                                  value: 'deactivate',
                                  child: Text('Deactivate'),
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
      ],
    ),
  );
}

class _ResetManagerPinForm extends StatefulWidget {
  const _ResetManagerPinForm({required this.onCancel, required this.onSubmit});

  final VoidCallback onCancel;
  final ValueChanged<String> onSubmit;

  @override
  State<_ResetManagerPinForm> createState() => _ResetManagerPinFormState();
}

class _ResetManagerPinFormState extends State<_ResetManagerPinForm> {
  final _formKey = GlobalKey<FormState>();
  final _pinController = TextEditingController();

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Form(
    key: _formKey,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextFormField(
          controller: _pinController,
          obscureText: true,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'New PIN'),
          validator: (value) =>
              AuthenticationRepository.isValidManagerPin(value ?? '')
              ? null
              : 'PIN must be exactly 8 digits.',
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(onPressed: widget.onCancel, child: const Text('Cancel')),
            TextButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  widget.onSubmit(_pinController.text);
                }
              },
              child: const Text('Reset'),
            ),
          ],
        ),
      ],
    ),
  );
}
