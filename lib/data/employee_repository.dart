import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'repository_authorization.dart';

class EmployeeRepository {
  EmployeeRepository(
    this.database,
    this.authentication, {
    DateTime Function()? clock,
    String Function()? createId,
  }) : _clock = clock ?? DateTime.now,
       _createId = createId ?? _defaultId;

  final AppDatabase database;
  final AuthenticationRepository authentication;
  final DateTime Function() _clock;
  final String Function() _createId;

  Future<Employee> createEmployee({
    required AuthenticatedSession? actor,
    required String id,
    required String outletId,
    required String displayName,
    String? mobileNumber,
    String? accountId,
  }) async {
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageEmployees,
    );
    final name = displayName.trim();
    if (id.trim().isEmpty) throw ArgumentError('Employee ID is required.');
    if (name.isEmpty) throw ArgumentError('Enter the employee name.');
    final manager = actor!;
    return database.transaction(() async {
      await verifyActorInTransaction(database, manager, {
        AppRole.owner,
        AppRole.manager,
      });
      if (manager.outletId != outletId) {
        throw StateError('Employee outlet does not match the signed-in account.');
      }
      String? linkedAccountId;
      if (accountId != null && accountId.trim().isNotEmpty) {
        final account =
            await (database.select(database.accounts)..where(
                  (a) =>
                      a.id.equals(accountId) &
                      a.outletId.equals(outletId) &
                      a.role.equals(AppRole.pumpOperator.name) &
                      a.isActive.equals(true),
                ))
                .getSingleOrNull();
        if (account == null) {
          throw StateError(
            'Optional login must be an active Pump Operator account for this outlet.',
          );
        }
        linkedAccountId = account.id;
      }
      final now = _clock();
      await database
          .into(database.employees)
          .insert(
            EmployeesCompanion.insert(
              id: id,
              outletId: outletId,
              displayName: name,
              mobileNumber: Value(mobileNumber?.trim()),
              accountId: Value(linkedAccountId),
              createdAt: now,
            ),
          );
      await _writeAudit(
        employeeId: id,
        outletId: outletId,
        actor: manager,
        eventType: 'EMPLOYEE_CREATED',
        details: linkedAccountId == null
            ? 'Employee created without a login account.'
            : 'Employee created with optional Pump Operator login.',
        at: now,
      );
      return (database.select(
        database.employees,
      )..where((e) => e.id.equals(id))).getSingle();
    });
  }

  Future<Employee> ensureEmployeeForOperatorAccount({
    required AuthenticatedSession actor,
    required Account operator,
  }) async {
    final existing =
        await (database.select(database.employees)..where(
              (e) =>
                  e.accountId.equals(operator.id) &
                  e.outletId.equals(operator.outletId!),
            ))
            .getSingleOrNull();
    if (existing != null) {
      if (!existing.isActive) {
        throw StateError('The linked employee record is inactive.');
      }
      return existing;
    }
    final id = 'employee_${operator.id}';
    final now = _clock();
    await database
        .into(database.employees)
        .insert(
          EmployeesCompanion.insert(
            id: id,
            outletId: operator.outletId!,
            displayName: operator.displayName,
            mobileNumber: Value(operator.mobileNumber),
            accountId: Value(operator.id),
            createdAt: now,
          ),
        );
    await _writeAudit(
      employeeId: id,
      outletId: operator.outletId!,
      actor: actor,
      eventType: 'EMPLOYEE_CREATED',
      details: 'Employee record created from Pump Operator account.',
      at: now,
    );
    return (database.select(
      database.employees,
    )..where((e) => e.id.equals(id))).getSingle();
  }

  Future<List<Employee>> getActiveEmployees(String outletId) {
    return (database.select(database.employees)
          ..where((e) => e.outletId.equals(outletId) & e.isActive.equals(true))
          ..orderBy([(e) => OrderingTerm.asc(e.displayName)]))
        .get();
  }

  Future<List<Employee>> getEmployeesForShift(String shiftId) {
    final query = database.select(database.employees).join([
      innerJoin(
        database.shiftEmployees,
        database.shiftEmployees.employeeId.equalsExp(database.employees.id),
      ),
    ])..where(database.shiftEmployees.shiftId.equals(shiftId));
    query.orderBy([OrderingTerm.asc(database.shiftEmployees.slot)]);
    return query.map((row) => row.readTable(database.employees)).get();
  }

  Future<void> deactivateEmployee({
    required AuthenticatedSession? actor,
    required String employeeId,
  }) async {
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageEmployees,
    );
    final manager = actor!;
    await database.transaction(() async {
      await verifyActorInTransaction(database, manager, {
        AppRole.owner,
        AppRole.manager,
      });
      final employee =
          await (database.select(database.employees)..where(
                (e) =>
                    e.id.equals(employeeId) & e.outletId.equals(manager.outletId),
              ))
              .getSingleOrNull();
      if (employee == null) throw StateError('Employee not found.');
      if (!employee.isActive) {
        throw StateError('This employee is already inactive.');
      }
      final openAssignment =
          await (database.select(database.shiftEmployees).join([
                innerJoin(
                  database.shifts,
                  database.shifts.id.equalsExp(database.shiftEmployees.shiftId),
                ),
              ])..where(
                database.shiftEmployees.employeeId.equals(employeeId) &
                    database.shifts.status.equals('OPEN'),
              ))
              .get();
      if (openAssignment.isNotEmpty) {
        throw StateError(
          'Close the employee\'s open shift before deactivating the record.',
        );
      }
      final now = _clock();
      await (database.update(
        database.employees,
      )..where((e) => e.id.equals(employeeId))).write(
        EmployeesCompanion(
          isActive: const Value(false),
          deactivatedAt: Value(now),
        ),
      );
      await _writeAudit(
        employeeId: employeeId,
        outletId: manager.outletId,
        actor: manager,
        eventType: 'EMPLOYEE_DEACTIVATED',
        details: 'Employee deactivated.',
        at: now,
      );
    });
  }

  Future<void> _writeAudit({
    required String employeeId,
    required String outletId,
    required AuthenticatedSession actor,
    required String eventType,
    required String details,
    required DateTime at,
  }) {
    return database
        .into(database.employeeAuditEvents)
        .insert(
          EmployeeAuditEventsCompanion.insert(
            id: _createId(),
            employeeId: employeeId,
            outletId: outletId,
            actorAccountId: actor.accountId,
            actorRole: actor.role.name,
            eventType: eventType,
            details: Value(details),
            occurredAt: at,
          ),
        );
  }

  static String _defaultId() =>
      'employee_event_${DateTime.now().microsecondsSinceEpoch}';
}
