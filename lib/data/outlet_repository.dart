import 'package:drift/drift.dart';

import 'app_database.dart';

class OutletRepository {
  final AppDatabase database;

  OutletRepository(this.database);

  Future<void> saveOutlet({
    required String id,
    required String ownerName,
    required String name,
    required String dealerCode,
    required String oilCompany,
    required String address,
    required String city,
    required String state,
    required String pinCode,
    required int numberOfPumps,
  }) async {
    if (numberOfPumps < 1 || numberOfPumps > 12) {
      throw ArgumentError('Number of pumps must be between 1 and 12.');
    }

    await database.transaction(() async {
      await database
          .into(database.outlets)
          .insert(
            OutletsCompanion.insert(
              id: id,
              ownerName: ownerName,
              name: name,
              dealerCode: dealerCode,
              oilCompany: oilCompany,
              address: address,
              city: city,
              state: state,
              pinCode: pinCode,
              createdAt: DateTime.now(),
            ),
          );

      for (int i = 1; i <= numberOfPumps; i++) {
        await database
            .into(database.pumps)
            .insert(
              PumpsCompanion.insert(
                id: '${id}_pump_$i',
                outletId: id,
                pumpNumber: i,
              ),
            );
      }
    });
  }

  Future<void> setPumpInstallationLabel({
    required String pumpId,
    required String label,
  }) async {
    final cleanLabel = label.trim();
    if (cleanLabel.isEmpty) {
      throw ArgumentError('Enter a machine installation label.');
    }

    final pump = await (database.select(
      database.pumps,
    )..where((p) => p.id.equals(pumpId))).getSingleOrNull();

    if (pump == null) throw StateError('Machine not found.');

    await (database.update(database.pumps)..where((p) => p.id.equals(pumpId)))
        .write(PumpsCompanion(installationLabel: Value(cleanLabel)));
  }

  Future<void> deletePumpIfEmpty(String pumpId) async {
    final faces = await getPumpFaces(pumpId);
    final nozzles = await (database.select(
      database.nozzles,
    )..where((n) => n.pumpId.equals(pumpId))).get();

    if (faces.isNotEmpty || nozzles.isNotEmpty) {
      throw StateError(
        'This machine has faces or nozzle records. Remove or archive '
        'its configuration first. Historical records are protected.',
      );
    }

    await (database.delete(
      database.pumps,
    )..where((p) => p.id.equals(pumpId))).go();
  }

  Future<void> addPumpFace({
    required String id,
    required String pumpId,
    required String faceName,
    required int faceOrder,
  }) async {
    final cleanName = faceName.trim();
    if (cleanName.isEmpty) throw ArgumentError('Enter a face name.');
    if (faceOrder < 1) throw ArgumentError('Invalid face order.');

    final pump = await (database.select(
      database.pumps,
    )..where((p) => p.id.equals(pumpId))).getSingleOrNull();

    if (pump == null) throw StateError('Machine not found.');

    await database
        .into(database.pumpFaces)
        .insert(
          PumpFacesCompanion.insert(
            id: id,
            pumpId: pumpId,
            faceName: cleanName,
            faceOrder: faceOrder,
          ),
        );
  }

  Future<void> updatePumpFace({
    required String faceId,
    required String faceName,
  }) async {
    final cleanName = faceName.trim();
    if (cleanName.isEmpty) throw ArgumentError('Enter a face name.');

    final face = await (database.select(
      database.pumpFaces,
    )..where((f) => f.id.equals(faceId))).getSingleOrNull();

    if (face == null) throw StateError('Machine face not found.');

    await (database.update(database.pumpFaces)
          ..where((f) => f.id.equals(faceId)))
        .write(PumpFacesCompanion(faceName: Value(cleanName)));
  }

  Future<void> deletePumpFaceIfEmpty(String faceId) async {
    final nozzles = await (database.select(
      database.nozzles,
    )..where((n) => n.faceId.equals(faceId))).get();

    if (nozzles.isNotEmpty) {
      throw StateError(
        'This face contains nozzle records. Move or archive the '
        'nozzles before deleting this face.',
      );
    }

    await (database.delete(
      database.pumpFaces,
    )..where((f) => f.id.equals(faceId))).go();
  }

  Future<void> addNozzle({
    required String id,
    required String outletId,
    required String pumpId,
    required String faceId,
    required String nozzleNumber,
    required int positionNumber,
    required String fuelType,
  }) async {
    final fuel = fuelType.trim().toUpperCase();
    if (fuel != 'MS' && fuel != 'HSD') {
      throw ArgumentError('Fuel type must be MS or HSD.');
    }
    if (positionNumber < 1) {
      throw ArgumentError('Nozzle position must be at least 1.');
    }
    if (nozzleNumber.trim().isEmpty) {
      throw ArgumentError('Enter nozzle identification.');
    }

    final pump =
        await (database.select(database.pumps)
              ..where((p) => p.id.equals(pumpId) & p.outletId.equals(outletId)))
            .getSingleOrNull();

    if (pump == null) {
      throw StateError('Machine does not belong to this outlet.');
    }

    final face =
        await (database.select(database.pumpFaces)
              ..where((f) => f.id.equals(faceId) & f.pumpId.equals(pumpId)))
            .getSingleOrNull();

    if (face == null) {
      throw StateError('Selected face does not belong to this machine.');
    }

    final existing =
        await (database.select(database.nozzles)..where(
              (n) =>
                  n.faceId.equals(faceId) &
                  n.positionNumber.equals(positionNumber) &
                  n.isActive.equals(true),
            ))
            .getSingleOrNull();

    if (existing != null) {
      throw StateError('This nozzle position is already occupied.');
    }

    await database
        .into(database.nozzles)
        .insert(
          NozzlesCompanion.insert(
            id: id,
            outletId: outletId,
            pumpId: pumpId,
            faceId: Value(faceId),
            nozzleNumber: nozzleNumber.trim(),
            positionNumber: Value(positionNumber),
            fuelType: fuel,
            createdAt: DateTime.now(),
          ),
        );
  }

  Future<bool> hasNozzleReadings(String nozzleId) async {
    final reading = await (database.select(
      database.nozzleReadings,
    )..where((r) => r.nozzleId.equals(nozzleId))).getSingleOrNull();
    return reading != null;
  }

  Future<void> updateNozzle({
    required String nozzleId,
    required String nozzleNumber,
    required int positionNumber,
    required String fuelType,
    required String physicallyCheckedFuelType,
  }) async {
    final name = nozzleNumber.trim();
    final fuel = fuelType.trim().toUpperCase();
    final checked = physicallyCheckedFuelType.trim().toUpperCase();

    if (name.isEmpty) throw ArgumentError('Enter nozzle identification.');
    if (positionNumber < 1) throw ArgumentError('Invalid position number.');
    if (fuel != 'MS' && fuel != 'HSD') {
      throw ArgumentError('Fuel type must be MS or HSD.');
    }
    if (checked != fuel) {
      throw StateError('Official and physically checked fuel types differ.');
    }

    final nozzle = await (database.select(
      database.nozzles,
    )..where((n) => n.id.equals(nozzleId))).getSingleOrNull();

    if (nozzle == null) throw StateError('Nozzle not found.');

    if (await hasNozzleReadings(nozzleId)) {
      throw StateError(
        'This nozzle already has saved readings. Its identity and '
        'configuration cannot be edited because historical records '
        'must remain unchanged.',
      );
    }

    final currentFaceId = nozzle.faceId;

    if (currentFaceId == null) {
      throw StateError(
        'This nozzle is not assigned to a machine face. '
        'Assign it to a face before editing.',
      );
    }

    final duplicate =
        await (database.select(database.nozzles)..where(
              (n) =>
                  n.faceId.equals(currentFaceId) &
                  n.positionNumber.equals(positionNumber) &
                  n.isActive.equals(true) &
                  n.id.equals(nozzleId).not(),
            ))
            .getSingleOrNull();
    if (duplicate != null) {
      throw StateError('That position is already occupied.');
    }

    await (database.update(
      database.nozzles,
    )..where((n) => n.id.equals(nozzleId))).write(
      NozzlesCompanion(
        nozzleNumber: Value(name),
        positionNumber: Value(positionNumber),
        fuelType: Value(fuel),
        physicallyVerifiedFuelType: Value(checked),
        isVerified: const Value(true),
      ),
    );
  }

  Future<void> deleteOrArchiveNozzle(String nozzleId) async {
    final nozzle = await (database.select(
      database.nozzles,
    )..where((n) => n.id.equals(nozzleId))).getSingleOrNull();

    if (nozzle == null) throw StateError('Nozzle not found.');

    final used = await hasNozzleReadings(nozzleId);

    if (used) {
      await (database.update(database.nozzles)
            ..where((n) => n.id.equals(nozzleId)))
          .write(const NozzlesCompanion(isActive: Value(false)));
    } else {
      await (database.delete(
        database.nozzles,
      )..where((n) => n.id.equals(nozzleId))).go();
    }
  }

  Future<void> verifyNozzleFuelType({
    required String nozzleId,
    required String physicallyCheckedFuelType,
  }) async {
    final checked = physicallyCheckedFuelType.trim().toUpperCase();
    if (checked != 'MS' && checked != 'HSD') {
      throw ArgumentError('Verified fuel type must be MS or HSD.');
    }

    final nozzle = await (database.select(
      database.nozzles,
    )..where((n) => n.id.equals(nozzleId))).getSingleOrNull();

    if (nozzle == null) throw StateError('Nozzle not found.');

    if (nozzle.fuelType != checked) {
      throw StateError(
        'FUEL TYPE MISMATCH: Official record says ${nozzle.fuelType}, '
        'but physical check says $checked.',
      );
    }

    await (database.update(
      database.nozzles,
    )..where((n) => n.id.equals(nozzleId))).write(
      NozzlesCompanion(
        physicallyVerifiedFuelType: Value(checked),
        isVerified: const Value(true),
      ),
    );
  }


  // --------------------------------------------------
  // SHIFT MANAGEMENT
  // --------------------------------------------------

  Future<void> createShift({
    required String id,
    required String outletId,
    required String employeeName,
    DateTime? startedAt,
  }) async {
    final cleanEmployeeName = employeeName.trim();

    if (cleanEmployeeName.isEmpty) {
      throw ArgumentError('Enter the employee name.');
    }

    final outlet = await getOutlet(outletId);
    if (outlet == null) {
      throw StateError('Outlet not found.');
    }

    final startTime = startedAt ?? DateTime.now();

    await database.into(database.shifts).insert(
      ShiftsCompanion.insert(
        id: id,
        outletId: outletId,
        employeeName: cleanEmployeeName,
        startedAt: startTime,
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<void> assignNozzlesToShift({
    required String shiftId,
    required List<String> nozzleIds,
  }) async {
    final uniqueNozzleIds = nozzleIds.toSet().toList();

    if (uniqueNozzleIds.isEmpty) {
      throw ArgumentError('Select at least one nozzle for this shift.');
    }

    if (uniqueNozzleIds.length != nozzleIds.length) {
      throw ArgumentError('A nozzle has been selected more than once.');
    }

    await database.transaction(() async {
      final shift = await (database.select(
        database.shifts,
      )..where((s) => s.id.equals(shiftId))).getSingleOrNull();

      if (shift == null) {
        throw StateError('Shift not found.');
      }

      if (shift.status != 'OPEN' || shift.endedAt != null) {
        throw StateError('Nozzles can only be assigned to an open shift.');
      }

      for (final nozzleId in uniqueNozzleIds) {
        final nozzle = await (database.select(
          database.nozzles,
        )..where(
          (n) =>
              n.id.equals(nozzleId) &
              n.outletId.equals(shift.outletId) &
              n.isActive.equals(true),
        )).getSingleOrNull();

        if (nozzle == null) {
          throw StateError(
            'A selected nozzle is inactive or does not belong to this outlet.',
          );
        }

        final activeAssignments = await (database.select(
          database.shiftNozzleAssignments,
        ).join([
          innerJoin(
            database.shifts,
            database.shifts.id.equalsExp(
              database.shiftNozzleAssignments.shiftId,
            ),
          ),
        ])..where(
          database.shiftNozzleAssignments.nozzleId.equals(nozzleId) &
              database.shifts.status.equals('OPEN'),
        )).get();

        final assignedToAnotherOpenShift = activeAssignments.any(
          (row) => row.readTable(database.shifts).id != shiftId,
        );

        if (assignedToAnotherOpenShift) {
          throw StateError(
            'Nozzle ${nozzle.nozzleNumber} is already assigned to another open shift.',
          );
        }

        final existingAssignment = await (database.select(
          database.shiftNozzleAssignments,
        )..where(
          (a) => a.shiftId.equals(shiftId) & a.nozzleId.equals(nozzleId),
        )).getSingleOrNull();

        if (existingAssignment == null) {
          await database.into(database.shiftNozzleAssignments).insert(
            ShiftNozzleAssignmentsCompanion.insert(
              id: '${shiftId}_$nozzleId',
              shiftId: shiftId,
              nozzleId: nozzleId,
              assignedAt: DateTime.now(),
            ),
          );
        }
      }
    });
  }

  Future<void> closeShift({
    required String shiftId,
    DateTime? endedAt,
  }) async {
    final shift = await (database.select(
      database.shifts,
    )..where((s) => s.id.equals(shiftId))).getSingleOrNull();

    if (shift == null) {
      throw StateError('Shift not found.');
    }

    if (shift.status != 'OPEN' || shift.endedAt != null) {
      throw StateError('This shift is already closed.');
    }

    final endTime = endedAt ?? DateTime.now();
    if (endTime.isBefore(shift.startedAt)) {
      throw ArgumentError('Shift end time cannot be before its start time.');
    }

    await (database.update(
      database.shifts,
    )..where((s) => s.id.equals(shiftId))).write(
      ShiftsCompanion(
        endedAt: Value(endTime),
        status: const Value('CLOSED'),
      ),
    );
  }

  Future<List<Shift>> getOpenShifts(String outletId) =>
      (database.select(database.shifts)
            ..where(
              (s) =>
                  s.outletId.equals(outletId) & s.status.equals('OPEN'),
            )
            ..orderBy([(s) => OrderingTerm.desc(s.startedAt)]))
          .get();

  Future<List<Nozzle>> getNozzlesAssignedToShift(String shiftId) {
    final query = database.select(database.nozzles).join([
      innerJoin(
        database.shiftNozzleAssignments,
        database.shiftNozzleAssignments.nozzleId.equalsExp(
          database.nozzles.id,
        ),
      ),
    ])
      ..where(database.shiftNozzleAssignments.shiftId.equals(shiftId))
      ..orderBy([
        OrderingTerm.asc(database.nozzles.pumpId),
        OrderingTerm.asc(database.nozzles.faceId),
        OrderingTerm.asc(database.nozzles.positionNumber),
      ]);

    return query.map((row) => row.readTable(database.nozzles)).get();
  }

  Future<Outlet?> getOutlet(String outletId) => (database.select(
    database.outlets,
  )..where((o) => o.id.equals(outletId))).getSingleOrNull();

  Future<List<Outlet>> getAllOutlets() =>
      database.select(database.outlets).get();

  Future<List<Pump>> getPumps(String outletId) =>
      (database.select(database.pumps)
            ..where((p) => p.outletId.equals(outletId))
            ..orderBy([(p) => OrderingTerm.asc(p.pumpNumber)]))
          .get();

  Future<List<PumpFace>> getPumpFaces(String pumpId) =>
      (database.select(database.pumpFaces)
            ..where((f) => f.pumpId.equals(pumpId))
            ..orderBy([(f) => OrderingTerm.asc(f.faceOrder)]))
          .get();


  Future<List<Nozzle>> getNozzlesForFace(String faceId) =>
      (database.select(database.nozzles)
            ..where((n) => n.faceId.equals(faceId) & n.isActive.equals(true))
            ..orderBy([(n) => OrderingTerm.asc(n.positionNumber)]))
          .get();

  Future<List<Nozzle>> getActiveNozzlesForOutlet(String outletId) =>
      (database.select(database.nozzles)
            ..where(
              (n) =>
                  n.outletId.equals(outletId) &
                  n.isActive.equals(true),
            )
            ..orderBy([
              (n) => OrderingTerm.asc(n.pumpId),
              (n) => OrderingTerm.asc(n.faceId),
              (n) => OrderingTerm.asc(n.positionNumber),
            ]))
          .get();
}
