import 'package:drift/drift.dart';

import 'app_database.dart';

class NozzleReadingRepository {
  final AppDatabase database;

  NozzleReadingRepository(this.database);

  static const String openStatus = 'OPEN';

  Future<List<Shift>> getOpenShifts(String outletId) {
    return (database.select(database.shifts)
          ..where(
            (s) => s.outletId.equals(outletId) & s.status.equals(openStatus),
          )
          ..orderBy([(s) => OrderingTerm.desc(s.startedAt)]))
        .get();
  }

  Future<List<Nozzle>> getAssignedNozzles(String shiftId) {
    final query = database.select(database.nozzles).join([
      innerJoin(
        database.shiftNozzleAssignments,
        database.shiftNozzleAssignments.nozzleId.equalsExp(
          database.nozzles.id,
        ),
      ),
    ])
      ..where(
        database.shiftNozzleAssignments.shiftId.equals(shiftId) &
            database.nozzles.isActive.equals(true),
      )
      ..orderBy([
        OrderingTerm.asc(database.nozzles.pumpId),
        OrderingTerm.asc(database.nozzles.faceId),
        OrderingTerm.asc(database.nozzles.positionNumber),
      ]);

    return query.map((row) => row.readTable(database.nozzles)).get();
  }

  Future<int?> getLastClosingReading(String nozzleId) async {
    final reading =
        await (database.select(database.nozzleReadings)
              ..where((r) => r.nozzleId.equals(nozzleId))
              ..orderBy([(r) => OrderingTerm.desc(r.recordedAt)])
              ..limit(1))
            .getSingleOrNull();

    return reading?.closingMilliLitres;
  }

  Future<NozzleReading?> getReadingForShiftAndNozzle({
    required String shiftId,
    required String nozzleId,
  }) {
    return (database.select(database.nozzleReadings)..where(
          (r) => r.shiftId.equals(shiftId) & r.nozzleId.equals(nozzleId),
        ))
        .getSingleOrNull();
  }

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
    if (openingMilliLitres < 0 || closingMilliLitres < openingMilliLitres) {
      throw ArgumentError('Check the opening and closing meter readings.');
    }

    final quantities = [
      ordinaryTestingDispensedMilliLitres,
      ordinaryTestingReturnedMilliLitres,
      densityTestingDispensedMilliLitres,
      densityTestingReturnedMilliLitres,
    ];
    if (quantities.any((value) => value < 0)) {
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
      final shift = await (database.select(database.shifts)
            ..where((s) => s.id.equals(shiftId)))
          .getSingleOrNull();
      if (shift == null || shift.status != openStatus || shift.endedAt != null) {
        throw StateError('Select an active open shift.');
      }

      final nozzle = await (database.select(database.nozzles)
            ..where(
              (n) =>
                  n.id.equals(nozzleId) &
                  n.outletId.equals(shift.outletId) &
                  n.isActive.equals(true),
            ))
          .getSingleOrNull();
      if (nozzle == null || !nozzle.isVerified) {
        throw StateError('This nozzle is inactive or not verified.');
      }

      final assignment = await (database.select(
        database.shiftNozzleAssignments,
      )..where(
        (a) => a.shiftId.equals(shiftId) & a.nozzleId.equals(nozzleId),
      )).getSingleOrNull();
      if (assignment == null) {
        throw StateError('This nozzle is not assigned to the selected shift.');
      }

      final existing = await (database.select(database.nozzleReadings)
            ..where(
              (r) => r.shiftId.equals(shiftId) & r.nozzleId.equals(nozzleId),
            ))
          .getSingleOrNull();
      if (existing != null) {
        throw StateError('A reading is already saved for this nozzle and shift.');
      }

      final previousClosing = await getLastClosingReading(nozzleId);
      if (previousClosing != null && openingMilliLitres != previousClosing) {
        throw StateError(
          'Opening reading must match the previous closing reading '
          '(${previousClosing / 1000} L).',
        );
      }

      final gross = closingMilliLitres - openingMilliLitres;
      final net = gross -
          ordinaryTestingDispensedMilliLitres -
          densityTestingDispensedMilliLitres;
      if (net < 0) {
        throw StateError(
          'Testing dispensed cannot exceed the gross meter difference.',
        );
      }

      final amountPaise =
          (net * fuelPricePaisePerLitre + 500) ~/ 1000;

      await database.into(database.nozzleReadings).insert(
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
          netSalesMilliLitres: net,
          salesAmountPaise: amountPaise,
          recordedAt: DateTime.now(),
        ),
      );
    });
  }
}
