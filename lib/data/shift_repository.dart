import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import 'authentication_repository.dart';
import 'app_database.dart';
import 'employee_repository.dart';
import 'repository_authorization.dart';

class ShiftRepository {
  final AppDatabase database;
  final AuthenticationRepository? authentication;

  ShiftRepository(this.database, {this.authentication});

  static const String openStatus = 'OPEN';
  static const String closedStatus = 'CLOSED';

  // --------------------------------------------------
  // CREATE SHIFT
  // --------------------------------------------------

  Future<void> createShiftWithNozzles({
    required AuthenticatedSession? actor,
    required String id,
    required String outletId,
    String? operatorAccountId,
    String? secondOperatorAccountId,
    List<String>? employeeIds,
    Map<String, String>? nozzleEmployeeIds,
    required List<String> nozzleIds,
    DateTime? startedAt,
  }) async {
    final auth = authentication;
    if (auth == null) {
      throw StateError('Authenticated shift management is not configured.');
    }
    await requireActorPermission(auth, actor, AppPermission.manageShifts);

    if (id.trim().isEmpty) {
      throw ArgumentError('Shift ID is required.');
    }

    if (nozzleIds.isEmpty) {
      throw ArgumentError('Select at least one nozzle.');
    }

    final uniqueIds = nozzleIds.toSet();
    if (uniqueIds.length != nozzleIds.length) {
      throw ArgumentError('A nozzle was selected more than once.');
    }

    await database.transaction(() async {
      await verifyActorInTransaction(database, actor!, {
        AppRole.owner,
        AppRole.manager,
      });
      final outlet = await (database.select(
        database.outlets,
      )..where((o) => o.id.equals(outletId))).getSingleOrNull();
      if (outlet == null) throw StateError('Outlet not found.');
      if (actor.outletId != outletId) {
        throw StateError(
          'Shift outlet does not match the authenticated manager.',
        );
      }
      final employees = EmployeeRepository(database, auth);
      final assignedEmployees = <Employee>[];
      Account? primaryOperator;
      if (employeeIds != null && employeeIds.isNotEmpty) {
        final uniqueEmployees = employeeIds.toSet();
        if (uniqueEmployees.length != employeeIds.length) {
          throw ArgumentError('An employee was selected more than once.');
        }
        if (uniqueEmployees.length > 2) {
          throw ArgumentError('A shift can have at most two employees.');
        }
        for (final employeeId in employeeIds) {
          final employee =
              await (database.select(database.employees)..where(
                    (e) =>
                        e.id.equals(employeeId) &
                        e.outletId.equals(outletId) &
                        e.isActive.equals(true),
                  ))
                  .getSingleOrNull();
          if (employee == null) {
            throw StateError('Select active employees for this outlet.');
          }
          assignedEmployees.add(employee);
        }
        final linkedId = assignedEmployees
            .map((employee) => employee.accountId)
            .firstWhere((id) => id != null, orElse: () => null);
        if (linkedId != null) {
          primaryOperator =
              await (database.select(database.accounts)..where(
                    (a) =>
                        a.id.equals(linkedId) &
                        a.outletId.equals(outletId) &
                        a.role.equals(AppRole.pumpOperator.name) &
                        a.isActive.equals(true),
                  ))
                  .getSingleOrNull();
        }
      } else {
        if (operatorAccountId == null || operatorAccountId.trim().isEmpty) {
          throw ArgumentError('Select at least one employee for this shift.');
        }
        primaryOperator =
            await (database.select(database.accounts)..where(
                  (a) =>
                      a.id.equals(operatorAccountId) &
                      a.outletId.equals(outletId) &
                      a.role.equals(AppRole.pumpOperator.name) &
                      a.isActive.equals(true),
                ))
                .getSingleOrNull();
        if (primaryOperator == null) {
          throw StateError(
            'Select an active Pump Operator account for this outlet.',
          );
        }
        assignedEmployees.add(
          await employees.ensureEmployeeForOperatorAccount(
            actor: actor,
            operator: primaryOperator,
          ),
        );
        if (secondOperatorAccountId != null &&
            secondOperatorAccountId.trim().isNotEmpty) {
          if (secondOperatorAccountId == operatorAccountId) {
            throw ArgumentError('Select two different employees for the shift.');
          }
          final secondOperator =
              await (database.select(database.accounts)..where(
                    (a) =>
                        a.id.equals(secondOperatorAccountId) &
                        a.outletId.equals(outletId) &
                        a.role.equals(AppRole.pumpOperator.name) &
                        a.isActive.equals(true),
                  ))
                  .getSingleOrNull();
          if (secondOperator == null) {
            throw StateError(
              'Select an active Pump Operator account for this outlet.',
            );
          }
          assignedEmployees.add(
            await employees.ensureEmployeeForOperatorAccount(
              actor: actor,
              operator: secondOperator,
            ),
          );
        }
      }

      for (final employee in assignedEmployees) {
        final overlapping =
            await (database.select(database.shiftEmployees).join([
                  innerJoin(
                    database.shifts,
                    database.shifts.id.equalsExp(
                      database.shiftEmployees.shiftId,
                    ),
                  ),
                ])..where(
                  database.shiftEmployees.employeeId.equals(employee.id) &
                      database.shifts.status.equals(openStatus),
                ))
                .get();
        if (overlapping.isNotEmpty) {
          throw StateError(
            '${employee.displayName} is already assigned to an open shift.',
          );
        }
      }

      final selectedNozzles = <Nozzle>[];
      for (final nozzleId in uniqueIds) {
        final nozzle =
            await (database.select(database.nozzles)..where(
                  (n) => n.id.equals(nozzleId) & n.outletId.equals(outletId),
                ))
                .getSingleOrNull();
        if (nozzle == null) {
          throw StateError('Nozzle $nozzleId does not belong to this outlet.');
        }
        if (!nozzle.isActive) {
          throw StateError('Inactive nozzles cannot be assigned.');
        }
        if (!nozzle.isVerified ||
            nozzle.physicallyVerifiedFuelType != nozzle.fuelType) {
          throw StateError(
            'Nozzle ${nozzle.nozzleNumber} has not passed fuel verification.',
          );
        }

        final activeAssignments =
            await (database.select(database.shiftNozzleAssignments).join([
                  innerJoin(
                    database.shifts,
                    database.shifts.id.equalsExp(
                      database.shiftNozzleAssignments.shiftId,
                    ),
                  ),
                ])..where(
                  database.shiftNozzleAssignments.nozzleId.equals(nozzleId) &
                      database.shifts.status.equals(openStatus),
                ))
                .get();
        if (activeAssignments.isNotEmpty) {
          throw StateError(
            'Nozzle ${nozzle.nozzleNumber} is already assigned to another open shift.',
          );
        }
        selectedNozzles.add(nozzle);
      }

      final start = startedAt ?? DateTime.now();
      final employeeNames = assignedEmployees
          .map((employee) => employee.displayName)
          .join(' / ');
      await database
          .into(database.shifts)
          .insert(
            ShiftsCompanion.insert(
              id: id,
              outletId: outletId,
              operatorAccountId: Value(primaryOperator?.id),
              employeeName: employeeNames,
              startedAt: start,
              createdAt: DateTime.now(),
            ),
          );

      for (var i = 0; i < assignedEmployees.length; i++) {
        await database
            .into(database.shiftEmployees)
            .insert(
              ShiftEmployeesCompanion.insert(
                id: '${id}_employee_${i + 1}',
                shiftId: id,
                employeeId: assignedEmployees[i].id,
                outletId: outletId,
                slot: i + 1,
                assignedAt: DateTime.now(),
              ),
            );
      }

      for (final nozzle in selectedNozzles) {
        final responsibleId =
            nozzleEmployeeIds?[nozzle.id] ?? assignedEmployees.first.id;
        if (!assignedEmployees.any((employee) => employee.id == responsibleId)) {
          throw StateError(
            'Nozzle ${nozzle.nozzleNumber} must be assigned to a shift employee.',
          );
        }
        await database
            .into(database.shiftNozzleAssignments)
            .insert(
              ShiftNozzleAssignmentsCompanion.insert(
                id: '${id}_${nozzle.id}',
                shiftId: id,
                nozzleId: nozzle.id,
                employeeId: Value(responsibleId),
                assignedAt: DateTime.now(),
              ),
            );
      }
    });
  }

  Future<void> linkLegacyShiftToOperator({
    required AuthenticatedSession? actor,
    required String shiftId,
    required String operatorAccountId,
    required String reason,
  }) async {
    final auth = authentication;
    if (auth == null) {
      throw StateError('Authenticated shift management is not configured.');
    }
    await requireActorPermission(
      auth,
      actor,
      AppPermission.linkLegacyShiftOperators,
    );
    final cleanReason = reason.trim();
    if (cleanReason.isEmpty) {
      throw ArgumentError('A reason is required to link a historical shift.');
    }
    await database.transaction(() async {
      await verifyActorInTransaction(database, actor!, {
        AppRole.owner,
        AppRole.manager,
      });
      final shift = await (database.select(
        database.shifts,
      )..where((s) => s.id.equals(shiftId))).getSingleOrNull();
      if (shift == null) {
        throw StateError('Shift not found.');
      }
      if (shift.operatorAccountId != null) {
        throw StateError('This shift is already linked to an operator.');
      }
      final operator =
          await (database.select(database.accounts)..where(
                (a) =>
                    a.id.equals(operatorAccountId) &
                    a.outletId.equals(shift.outletId) &
                    a.role.equals(AppRole.pumpOperator.name) &
                    a.isActive.equals(true),
              ))
              .getSingleOrNull();
      if (operator == null) {
        throw StateError(
          'Operator must be active and belong to the shift outlet.',
        );
      }
      final now = DateTime.now();
      await database
          .into(database.shiftOperatorMappingEvents)
          .insert(
            ShiftOperatorMappingEventsCompanion.insert(
              id: 'shift_link_${now.microsecondsSinceEpoch}',
              shiftId: shift.id,
              outletId: shift.outletId,
              previousOperatorAccountId: const Value(null),
              operatorAccountId: operator.id,
              actorAccountId: actor.accountId,
              actorRole: actor.role.name,
              reason: cleanReason,
              occurredAt: now,
            ),
          );
      await (database.update(database.shifts)
            ..where((s) => s.id.equals(shiftId)))
          .write(ShiftsCompanion(operatorAccountId: Value(operator.id)));
    });
  }

  // --------------------------------------------------
  // GET SHIFT
  // --------------------------------------------------

  Future<Shift?> getShift(String shiftId) {
    return (database.select(
      database.shifts,
    )..where((s) => s.id.equals(shiftId))).getSingleOrNull();
  }

  Future<List<Shift>> getOutletShifts(String outletId) {
    return (database.select(database.shifts)
          ..where((s) => s.outletId.equals(outletId))
          ..orderBy([(s) => OrderingTerm.desc(s.startedAt)]))
        .get();
  }

  Future<List<Shift>> getOpenShifts(String outletId) {
    return (database.select(database.shifts)
          ..where(
            (s) => s.outletId.equals(outletId) & s.status.equals(openStatus),
          )
          ..orderBy([(s) => OrderingTerm.desc(s.startedAt)]))
        .get();
  }

  Future<List<Nozzle>> getNozzlesAssignedToShift(
    String shiftId, {
    bool activeOnly = false,
  }) {
    final query = database.select(database.nozzles).join([
      innerJoin(
        database.shiftNozzleAssignments,
        database.shiftNozzleAssignments.nozzleId.equalsExp(database.nozzles.id),
      ),
    ]);

    Expression<bool> filter = database.shiftNozzleAssignments.shiftId.equals(
      shiftId,
    );
    if (activeOnly) {
      filter = filter & database.nozzles.isActive.equals(true);
    }

    query
      ..where(filter)
      ..orderBy([
        OrderingTerm.asc(database.nozzles.pumpId),
        OrderingTerm.asc(database.nozzles.faceId),
        OrderingTerm.asc(database.nozzles.positionNumber),
      ]);
    return query.map((row) => row.readTable(database.nozzles)).get();
  }

  // --------------------------------------------------
  // CLOSE SHIFT
  // Every assigned nozzle must have a saved reading.
  // --------------------------------------------------

  Future<void> closeShift({
    required String shiftId,
    required DateTime endedAt,
    AuthenticatedSession? actor,
  }) async {
    final auth = authentication;
    if (auth != null) {
      await requireActorPermission(auth, actor, AppPermission.manageShifts);
    }
    await database.transaction(() async {
      if (auth != null) {
        await verifyActorInTransaction(database, actor!, {
          AppRole.owner,
          AppRole.manager,
        });
      }
      final shift = await (database.select(
        database.shifts,
      )..where((s) => s.id.equals(shiftId))).getSingleOrNull();

      if (shift == null) {
        throw StateError('Shift not found.');
      }

      if (shift.status != openStatus || shift.endedAt != null) {
        throw StateError('This shift is already closed.');
      }
      if (auth != null && actor!.outletId != shift.outletId) {
        throw StateError('Shift outlet does not match the signed-in account.');
      }

      if (!endedAt.isAfter(shift.startedAt)) {
        throw ArgumentError('Shift end time must be later than start time.');
      }

      final assignments = await (database.select(
        database.shiftNozzleAssignments,
      )..where((a) => a.shiftId.equals(shiftId))).get();

      if (assignments.isEmpty) {
        throw StateError('Cannot close a shift without nozzle assignments.');
      }

      for (final assignment in assignments) {
        final reading =
            await (database.select(database.nozzleReadings)..where(
                  (r) =>
                      r.shiftId.equals(shiftId) &
                      r.nozzleId.equals(assignment.nozzleId),
                ))
                .getSingleOrNull();

        if (reading == null) {
          throw StateError(
            'Every assigned nozzle must have a closing reading '
            'before the shift can close.',
          );
        }
      }

      await (database.update(
        database.shifts,
      )..where((s) => s.id.equals(shiftId))).write(
        ShiftsCompanion(
          endedAt: Value(endedAt),
          status: const Value(closedStatus),
        ),
      );
    });
  }
}
