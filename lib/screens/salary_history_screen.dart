import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/dashboard_sales_repository.dart';
import '../data/database_provider.dart';
import '../data/employee_repository.dart';
import '../data/salary_repository.dart';
import '../domain/app_role.dart';
import '../widgets/authenticated_session_guard.dart';

class SalaryHistoryScreen extends StatefulWidget {
  const SalaryHistoryScreen({super.key, required this.session});

  final AuthenticatedSession session;

  @override
  State<SalaryHistoryScreen> createState() => _SalaryHistoryScreenState();
}

class _SalaryHistoryScreenState extends State<SalaryHistoryScreen> {
  late final EmployeeRepository _employees;
  late final SalaryRepository _salary;
  late Future<List<Employee>> _future;
  Employee? _selected;
  final _year = TextEditingController(text: '${DateTime.now().year}');
  final _month = TextEditingController(text: '${DateTime.now().month}');
  final _gross = TextEditingController();
  List<EmployeeSalaryEntry> _entries = const [];

  @override
  void initState() {
    super.initState();
    _employees = EmployeeRepository(appDatabase, authenticationRepository);
    _salary = SalaryRepository(appDatabase, authenticationRepository);
    _future = _employees.getActiveEmployees(widget.session.outletId);
  }

  @override
  void dispose() {
    _year.dispose();
    _month.dispose();
    _gross.dispose();
    super.dispose();
  }

  Future<void> _load(Employee employee) async {
    final entries = await _salary.listEmployeeSalaries(employee.id);
    setState(() {
      _selected = employee;
      _entries = entries;
    });
  }

  Future<void> _save() async {
    final employee = _selected;
    if (employee == null) return;
    try {
      final rupees = double.parse(_gross.text.trim());
      await _salary.recordSalary(
        actor: widget.session,
        employeeId: employee.id,
        periodYear: int.parse(_year.text.trim()),
        periodMonth: int.parse(_month.text.trim()),
        grossSalaryPaise: (rupees * 100).round(),
      );
      await _load(employee);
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
    if (role != AppRole.owner && role != AppRole.manager) {
      return const Scaffold(
        body: Center(child: Text('Owner or Manager access is required.')),
      );
    }
    return AuthenticatedSessionGuard(
      session: widget.session,
      child: Scaffold(
        appBar: AppBar(title: const Text('Salary and Deduction History')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            FutureBuilder<List<Employee>>(
              future: _future,
              builder: (context, snapshot) {
                final employees = snapshot.data ?? const <Employee>[];
                if (employees.isEmpty) {
                  return const Text('No employees are available.');
                }
                return DropdownButtonFormField<Employee>(
                  initialValue: _selected,
                  decoration: const InputDecoration(
                    labelText: 'Employee',
                    border: OutlineInputBorder(),
                  ),
                  items: employees
                      .map(
                        (employee) => DropdownMenuItem(
                          value: employee,
                          child: Text(employee.displayName),
                        ),
                      )
                      .toList(),
                  onChanged: (employee) {
                    if (employee != null) _load(employee);
                  },
                );
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _year,
              decoration: const InputDecoration(
                labelText: 'Year',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _month,
              decoration: const InputDecoration(
                labelText: 'Month',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _gross,
              decoration: const InputDecoration(
                labelText: 'Gross salary (rupees)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _save, child: const Text('SAVE SALARY')),
            const SizedBox(height: 16),
            ..._entries.map(
              (entry) => ListTile(
                title: Text(
                  '${entry.periodMonth}/${entry.periodYear} • ${formatRupees(entry.grossSalaryPaise)}',
                ),
                subtitle: Text(
                  '${entry.paymentStatus}${entry.paidAt == null ? '' : ' • ${entry.paidAt}'}',
                ),
                trailing: entry.paymentStatus == 'PENDING'
                    ? TextButton(
                        onPressed: () async {
                          await _salary.markPaid(
                            actor: widget.session,
                            salaryEntryId: entry.id,
                          );
                          if (_selected != null) await _load(_selected!);
                        },
                        child: const Text('Mark paid'),
                      )
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
