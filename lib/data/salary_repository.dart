import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'repository_authorization.dart';

class SalaryRepository {
  SalaryRepository(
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

  Future<EmployeeSalaryEntry> recordSalary({
    required AuthenticatedSession? actor,
    required String employeeId,
    required int periodYear,
    required int periodMonth,
    required int grossSalaryPaise,
  }) async {
    if (periodMonth < 1 || periodMonth > 12) {
      throw ArgumentError('Salary month must be between 1 and 12.');
    }
    if (grossSalaryPaise < 0) {
      throw ArgumentError('Salary cannot be negative.');
    }
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageSalary,
    );
    final editor = actor!;
    return database.transaction(() async {
      await verifyActorInTransaction(database, editor, {
        AppRole.owner,
        AppRole.manager,
      });
      final employee =
          await (database.select(database.employees)..where(
                (e) =>
                    e.id.equals(employeeId) & e.outletId.equals(editor.outletId),
              ))
              .getSingleOrNull();
      if (employee == null) throw StateError('Employee was not found.');
      final existing =
          await (database.select(database.employeeSalaryEntries)..where(
                (s) =>
                    s.employeeId.equals(employeeId) &
                    s.periodYear.equals(periodYear) &
                    s.periodMonth.equals(periodMonth),
              ))
              .getSingleOrNull();
      if (existing != null) {
        throw StateError('A salary entry already exists for this employee month.');
      }
      final id = _createId();
      await database
          .into(database.employeeSalaryEntries)
          .insert(
            EmployeeSalaryEntriesCompanion.insert(
              id: id,
              outletId: editor.outletId,
              employeeId: employeeId,
              periodYear: periodYear,
              periodMonth: periodMonth,
              grossSalaryPaise: grossSalaryPaise,
              paymentStatus: 'PENDING',
              actorAccountId: editor.accountId,
              recordedAt: _clock(),
            ),
          );
      return (database.select(
        database.employeeSalaryEntries,
      )..where((s) => s.id.equals(id))).getSingle();
    });
  }

  Future<EmployeeSalaryDeduction> addDeduction({
    required AuthenticatedSession? actor,
    required String salaryEntryId,
    required int amountPaise,
    required String reason,
    String? dutyLessEntryId,
  }) async {
    if (amountPaise <= 0) throw ArgumentError('Deduction must be positive.');
    final normalizedReason = reason.trim();
    if (normalizedReason.isEmpty) {
      throw ArgumentError('A deduction reason is required.');
    }
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageSalary,
    );
    final editor = actor!;
    return database.transaction(() async {
      await verifyActorInTransaction(database, editor, {
        AppRole.owner,
        AppRole.manager,
      });
      final salary = await (database.select(
        database.employeeSalaryEntries,
      )..where((s) => s.id.equals(salaryEntryId))).getSingleOrNull();
      if (salary == null || salary.outletId != editor.outletId) {
        throw StateError('Salary entry was not found for this outlet.');
      }
      if (dutyLessEntryId != null) {
        final dutyLess = await (database.select(
          database.dutyLessEntries,
        )..where((e) => e.id.equals(dutyLessEntryId))).getSingleOrNull();
        if (dutyLess == null ||
            dutyLess.employeeId != salary.employeeId ||
            dutyLess.status != 'PENDING') {
          throw StateError('Duty Less entry is not available for recovery.');
        }
        final already =
            await (database.select(database.employeeSalaryDeductions)..where(
                  (d) => d.dutyLessEntryId.equals(dutyLessEntryId),
                ))
                .get();
        if (already.isNotEmpty) {
          throw StateError(
            'This Duty Less amount is already recovered through salary.',
          );
        }
        if (amountPaise != dutyLess.amountPaise) {
          throw ArgumentError(
            'Salary recovery must match the pending Duty Less amount.',
          );
        }
      }
      final id = _createId();
      await database
          .into(database.employeeSalaryDeductions)
          .insert(
            EmployeeSalaryDeductionsCompanion.insert(
              id: id,
              salaryEntryId: salaryEntryId,
              outletId: salary.outletId,
              employeeId: salary.employeeId,
              dutyLessEntryId: Value(dutyLessEntryId),
              amountPaise: amountPaise,
              reason: normalizedReason,
              actorAccountId: editor.accountId,
              recordedAt: _clock(),
            ),
          );
      if (dutyLessEntryId != null) {
        await (database.update(
          database.dutyLessEntries,
        )..where((e) => e.id.equals(dutyLessEntryId))).write(
          DutyLessEntriesCompanion(
            status: const Value('RECOVERED'),
            reason: Value(normalizedReason),
          ),
        );
        await database
            .into(database.dutyLessAuditEvents)
            .insert(
              DutyLessAuditEventsCompanion.insert(
                id: _createId(),
                dutyLessEntryId: dutyLessEntryId,
                outletId: salary.outletId,
                previousStatus: const Value('PENDING'),
                newStatus: 'RECOVERED',
                amountPaise: amountPaise,
                reason: normalizedReason,
                actorAccountId: editor.accountId,
                actorRole: editor.role.name,
                occurredAt: _clock(),
              ),
            );
      }
      return (database.select(
        database.employeeSalaryDeductions,
      )..where((d) => d.id.equals(id))).getSingle();
    });
  }

  Future<EmployeeSalaryEntry> markPaid({
    required AuthenticatedSession? actor,
    required String salaryEntryId,
  }) async {
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageSalary,
    );
    final editor = actor!;
    return database.transaction(() async {
      await verifyActorInTransaction(database, editor, {
        AppRole.owner,
        AppRole.manager,
      });
      final salary = await (database.select(
        database.employeeSalaryEntries,
      )..where((s) => s.id.equals(salaryEntryId))).getSingleOrNull();
      if (salary == null || salary.outletId != editor.outletId) {
        throw StateError('Salary entry was not found for this outlet.');
      }
      if (salary.paymentStatus == 'PAID') {
        throw StateError('This salary entry is already paid.');
      }
      await (database.update(
        database.employeeSalaryEntries,
      )..where((s) => s.id.equals(salaryEntryId))).write(
        EmployeeSalaryEntriesCompanion(
          paymentStatus: const Value('PAID'),
          paidAt: Value(_clock()),
        ),
      );
      return (database.select(
        database.employeeSalaryEntries,
      )..where((s) => s.id.equals(salaryEntryId))).getSingle();
    });
  }

  Future<List<EmployeeSalaryEntry>> listEmployeeSalaries(String employeeId) {
    return (database.select(database.employeeSalaryEntries)
          ..where((s) => s.employeeId.equals(employeeId))
          ..orderBy([
            (s) => OrderingTerm.desc(s.periodYear),
            (s) => OrderingTerm.desc(s.periodMonth),
          ]))
        .get();
  }

  Future<List<EmployeeSalaryDeduction>> listDeductions(String salaryEntryId) {
    return (database.select(database.employeeSalaryDeductions)
          ..where((d) => d.salaryEntryId.equals(salaryEntryId))
          ..orderBy([(d) => OrderingTerm.asc(d.recordedAt)]))
        .get();
  }

  static String _defaultId() =>
      'salary_${DateTime.now().microsecondsSinceEpoch}';
}
