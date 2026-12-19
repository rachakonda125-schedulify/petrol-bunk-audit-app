import 'package:drift/drift.dart';

import 'app_database.dart';

class ShiftRepository {
  final AppDatabase database;

  ShiftRepository(this.database);

  static const String openStatus = 'OPEN';
  static const String closedStatus = 'CLOSED';

  // --------------------------------------------------
  // CREATE SHIFT
  // --------------------------------------------------

  Future<void> createShiftWithNozzles({
    required String id,
    required String outletId,
    required String employeeName,
    required List<String> nozzleIds,
    DateTime? startedAt,
  }) async {
    final name = employeeName.trim();

    if (id.trim().isEmpty) {
      throw ArgumentError('Shift ID is required.');
    }

    if (name.isEmpty) {
      throw ArgumentError('Enter employee name.');
    }

    if (nozzleIds.isEmpty) {
      throw ArgumentError('Select at least one nozzle.');
    }

    final uniqueIds = nozzleIds.toSet();
    if (uniqueIds.length != nozzleIds.length) {
      throw ArgumentError('A nozzle was selected more than once.');
    }

    await database.transaction(() async {
      final outlet = await (database.select(
        database.outlets,
      )..where((o) => o.id.equals(outletId))).getSingleOrNull();
      if (outlet == null) throw StateError('Outlet not found.');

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
      await database
          .into(database.shifts)
          .insert(
            ShiftsCompanion.insert(
              id: id,
              outletId: outletId,
              employeeName: name,
              startedAt: start,
              createdAt: DateTime.now(),
            ),
          );

      for (final nozzle in selectedNozzles) {
        await database
            .into(database.shiftNozzleAssignments)
            .insert(
              ShiftNozzleAssignmentsCompanion.insert(
                id: '${id}_${nozzle.id}',
                shiftId: id,
                nozzleId: nozzle.id,
                assignedAt: DateTime.now(),
              ),
            );
      }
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
  }) async {
    await database.transaction(() async {
      final shift = await (database.select(
        database.shifts,
      )..where((s) => s.id.equals(shiftId))).getSingleOrNull();

      if (shift == null) {
        throw StateError('Shift not found.');
      }

      if (shift.status != openStatus || shift.endedAt != null) {
        throw StateError('This shift is already closed.');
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
