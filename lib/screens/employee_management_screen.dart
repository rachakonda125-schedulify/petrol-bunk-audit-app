import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/database_provider.dart';
import '../data/employee_repository.dart';
import '../domain/app_role.dart';
import '../widgets/authenticated_session_guard.dart';

class EmployeeManagementScreen extends StatefulWidget {
  const EmployeeManagementScreen({super.key, required this.session});

  final AuthenticatedSession session;

  @override
  State<EmployeeManagementScreen> createState() =>
      _EmployeeManagementScreenState();
}

class _EmployeeManagementScreenState extends State<EmployeeManagementScreen> {
  late final EmployeeRepository _repository;
  late Future<List<Employee>> _employeesFuture;
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _repository = EmployeeRepository(appDatabase, authenticationRepository);
    _employeesFuture = _repository.getActiveEmployees(widget.session.outletId);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    super.dispose();
  }

  Future<void> _createEmployee() async {
    if (!await AuthenticatedSessionGuard.ensureActive(
      context,
      widget.session,
    )) {
      return;
    }
    setState(() => _saving = true);
    try {
      await _repository.createEmployee(
        actor: widget.session,
        id: 'employee_${DateTime.now().microsecondsSinceEpoch}',
        outletId: widget.session.outletId,
        displayName: _nameController.text,
        mobileNumber: _mobileController.text,
      );
      _nameController.clear();
      _mobileController.clear();
      setState(() {
        _employeesFuture = _repository.getActiveEmployees(
          widget.session.outletId,
        );
      });
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$error')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.session.role != AppRole.owner &&
        widget.session.role != AppRole.manager) {
      return const Scaffold(
        body: Center(child: Text('Owner or Manager access is required.')),
      );
    }
    return AuthenticatedSessionGuard(
      session: widget.session,
      child: Scaffold(
        appBar: AppBar(title: const Text('Employees')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Create pump employees. A login account is optional.',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Employee name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _mobileController,
              decoration: const InputDecoration(
                labelText: 'Mobile number (optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _saving ? null : _createEmployee,
              child: const Text('SAVE EMPLOYEE'),
            ),
            const SizedBox(height: 24),
            FutureBuilder<List<Employee>>(
              future: _employeesFuture,
              builder: (context, snapshot) {
                final employees = snapshot.data ?? const <Employee>[];
                if (employees.isEmpty) {
                  return const Text('No active employees yet.');
                }
                return Column(
                  children: employees
                      .map(
                        (employee) => ListTile(
                          title: Text(employee.displayName),
                          subtitle: Text(
                            employee.accountId == null
                                ? 'No login account'
                                : 'Linked Pump Operator login',
                          ),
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
