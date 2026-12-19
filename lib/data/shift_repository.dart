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

  Future<void> createShift({
    required String id,
    required String outletId,
    required String employeeName,
    required DateTime startedAt,
  }) async {
    final name = employeeName.trim();

    if (id.trim().isEmpty) {
      throw ArgumentError('Shift ID is required.');
    }

    if (name.isEmpty) {
      throw ArgumentError('Enter employee name.');
    }

    final outlet = await (database.select(
      database.outlets,
    )..where((o) => o.id.equals(outletId))).getSingleOrNull();

    if (outlet == null) {
      throw StateError('Outlet not found.');
    }

    await database
        .into(database.shifts)
        .insert(
          ShiftsCompanion.insert(
            id: id,
            outletId: outletId,
            employeeName: name,
            startedAt: startedAt,
            createdAt: DateTime.now(),
          ),
        );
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
          ..orderBy([(s) => OrderingTerm.asc(s.startedAt)]))
        .get();
  }

  // --------------------------------------------------
  // LAST ACCEPTED CLOSING READING
  // This becomes the next shift's opening reading.
  // --------------------------------------------------

  Future<int?> getLastClosingReading(String nozzleId) async {
    final reading =
        await (database.select(database.nozzleReadings)
              ..where((r) => r.nozzleId.equals(nozzleId))
              ..orderBy([(r) => OrderingTerm.desc(r.recordedAt)])
              ..limit(1))
            .getSingleOrNull();

    return reading?.closingMilliLitres;
  }

  // --------------------------------------------------
  // ASSIGN NOZZLES TO SHIFT
  // Manager controls the assignment.
  // A nozzle cannot belong to two open shifts.
  // --------------------------------------------------

  Future<void> assignNozzles({
    required String shiftId,
    required List<String> nozzleIds,
  }) async {
    if (nozzleIds.isEmpty) {
      throw ArgumentError('Select at least one nozzle.');
    }

    final uniqueIds = nozzleIds.toSet();

    if (uniqueIds.length != nozzleIds.length) {
      throw ArgumentError('A nozzle was selected more than once.');
    }

    await database.transaction(() async {
      final shift = await (database.select(
        database.shifts,
      )..where((s) => s.id.equals(shiftId))).getSingleOrNull();

      if (shift == null) {
        throw StateError('Shift not found.');
      }

      if (shift.status != openStatus) {
        throw StateError('This shift is already closed.');
      }

      final openShifts = await (database.select(
        database.shifts,
      )..where((s) => s.status.equals(openStatus))).get();

      final openShiftIds = openShifts.map((s) => s.id).toList();

      for (final nozzleId in uniqueIds) {
        final nozzle =
            await (database.select(database.nozzles)..where(
                  (n) =>
                      n.id.equals(nozzleId) & n.outletId.equals(shift.outletId),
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

        final existingAssignment =
            await (database.select(database.shiftNozzleAssignments)..where(
                  (a) =>
                      a.nozzleId.equals(nozzleId) &
                      a.shiftId.isIn(openShiftIds),
                ))
                .getSingleOrNull();

        if (existingAssignment != null) {
          throw StateError(
            'Nozzle ${nozzle.nozzleNumber} is already assigned '
            'to another open shift.',
          );
        }

        final existingReading =
            await (database.select(database.nozzleReadings)..where(
                  (r) =>
                      r.shiftId.equals(shiftId) & r.nozzleId.equals(nozzleId),
                ))
                .getSingleOrNull();

        if (existingReading != null) {
          throw StateError('This nozzle already has a reading in this shift.');
        }

        await database
            .into(database.shiftNozzleAssignments)
            .insert(
              ShiftNozzleAssignmentsCompanion.insert(
                id: '${shiftId}_$nozzleId',
                shiftId: shiftId,
                nozzleId: nozzleId,
                assignedAt: DateTime.now(),
              ),
            );
      }
    });
  }

  // --------------------------------------------------
  // GET ASSIGNED NOZZLES
  // --------------------------------------------------

  Future<List<ShiftNozzleAssignment>> getAssignedNozzles(String shiftId) {
    return (database.select(database.shiftNozzleAssignments)
          ..where((a) => a.shiftId.equals(shiftId))
          ..orderBy([(a) => OrderingTerm.asc(a.assignedAt)]))
        .get();
  }

  // --------------------------------------------------
  // SAVE NOZZLE READING
  // --------------------------------------------------

  Future<void> saveNozzleReading({
    required String id,
    required String shiftId,
    required String nozzleId,
    required int openingMilliLitres,
    required int closingMilliLitres,
    required int ordinaryTestingDispensedMilliLitres,
    required int ordinaryTestingReturnedMilliLitres,
    required int densityTestingDispensedMilliLitres,
    required int densityTestingReturnedMilliLitres,
    required int fuelPricePaisePerLitre,
  }) async {
    if (openingMilliLitres < 0 || closingMilliLitres < 0) {
      throw ArgumentError('Meter readings cannot be negative.');
    }

    if (closingMilliLitres < openingMilliLitres) {
      throw ArgumentError(
        'Closing meter reading cannot be less than opening reading.',
      );
    }

    final testingValues = [
      ordinaryTestingDispensedMilliLitres,
      ordinaryTestingReturnedMilliLitres,
      densityTestingDispensedMilliLitres,
      densityTestingReturnedMilliLitres,
    ];

    if (testingValues.any((value) => value < 0)) {
      throw ArgumentError('Testing quantities cannot be negative.');
    }

    if (ordinaryTestingReturnedMilliLitres >
        ordinaryTestingDispensedMilliLitres) {
      throw ArgumentError(
        'Ordinary testing returned cannot exceed dispensed quantity.',
      );
    }

    if (densityTestingReturnedMilliLitres >
        densityTestingDispensedMilliLitres) {
      throw ArgumentError(
        'Density testing returned cannot exceed dispensed quantity.',
      );
    }

    if (fuelPricePaisePerLitre <= 0) {
      throw ArgumentError('Enter a valid fuel price.');
    }

    await database.transaction(() async {
      final shift = await (database.select(
        database.shifts,
      )..where((s) => s.id.equals(shiftId))).getSingleOrNull();

      if (shift == null) {
        throw StateError('Shift not found.');
      }

      if (shift.status != openStatus) {
        throw StateError('Cannot add readings to a closed shift.');
      }

      final nozzle =
          await (database.select(database.nozzles)..where(
                (n) =>
                    n.id.equals(nozzleId) & n.outletId.equals(shift.outletId),
              ))
              .getSingleOrNull();

      if (nozzle == null || !nozzle.isActive || !nozzle.isVerified) {
        throw StateError('Nozzle is unavailable or not verified.');
      }

      final assignment =
          await (database.select(database.shiftNozzleAssignments)..where(
                (a) => a.shiftId.equals(shiftId) & a.nozzleId.equals(nozzleId),
              ))
              .getSingleOrNull();

      if (assignment == null) {
        throw StateError(
          'This nozzle was not assigned to this shift by the manager.',
        );
      }

      final previousClosing = await getLastClosingReading(nozzleId);

      if (previousClosing != null && openingMilliLitres != previousClosing) {
        throw StateError(
          'Opening reading must match the previous accepted closing '
          'reading of $previousClosing milli-litres.',
        );
      }

      final existingReading =
          await (database.select(database.nozzleReadings)..where(
                (r) => r.shiftId.equals(shiftId) & r.nozzleId.equals(nozzleId),
              ))
              .getSingleOrNull();

      if (existingReading != null) {
        throw StateError(
          'A reading already exists for this nozzle in this shift.',
        );
      }

      final gross = closingMilliLitres - openingMilliLitres;

      final deductions =
          ordinaryTestingDispensedMilliLitres +
          densityTestingDispensedMilliLitres;

      final netSales = gross - deductions;

      if (netSales < 0) {
        throw StateError(
          'Testing dispensed cannot exceed the gross meter difference.',
        );
      }

      // Price is paise per litre.
      // Volume is milli-litres.
      // Divide by 1000 and round to nearest paise.
      final salesAmountPaise =
          (netSales * fuelPricePaisePerLitre + 500) ~/ 1000;

      await database
          .into(database.nozzleReadings)
          .insert(
            NozzleReadingsCompanion.insert(
              id: id,
              outletId: shift.outletId,
              nozzleId: nozzleId,
              shiftId: Value(shiftId),
              openingMilliLitres: openingMilliLitres,
              closingMilliLitres: closingMilliLitres,
              ordinaryTestingDispensedMilliLitres:
                  ordinaryTestingDispensedMilliLitres,
              ordinaryTestingReturnedMilliLitres:
                  ordinaryTestingReturnedMilliLitres,
              densityTestingDispensedMilliLitres:
                  densityTestingDispensedMilliLitres,
              densityTestingReturnedMilliLitres:
                  densityTestingReturnedMilliLitres,
              fuelPricePaisePerLitre: fuelPricePaisePerLitre,
              netSalesMilliLitres: netSales,
              salesAmountPaise: salesAmountPaise,
              recordedAt: DateTime.now(),
            ),
          );
    });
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

      if (shift.status != openStatus) {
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
