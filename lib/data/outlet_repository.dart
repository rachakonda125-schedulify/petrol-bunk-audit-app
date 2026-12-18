import 'package:drift/drift.dart';

import 'app_database.dart';

class OutletRepository {
  final AppDatabase database;

  OutletRepository(this.database);

  // --------------------------------------------------
  // SAVE OUTLET AND CREATE ITS DISPENSER MACHINES
  // --------------------------------------------------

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

  // --------------------------------------------------
  // ADD A PHYSICAL INSTALLATION LABEL TO A MACHINE
  // Example: Front Machine, Back Machine, Left Machine
  // --------------------------------------------------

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

    if (pump == null) {
      throw StateError('Dispenser machine not found.');
    }

    await (database.update(database.pumps)..where((p) => p.id.equals(pumpId)))
        .write(PumpsCompanion(installationLabel: Value(cleanLabel)));
  }

  // --------------------------------------------------
  // ADD A FACE TO A DISPENSER MACHINE
  // Examples: Front, Back, Left, Right, Side A, Side B
  // --------------------------------------------------

  Future<void> addPumpFace({
    required String id,
    required String pumpId,
    required String faceName,
    required int faceOrder,
  }) async {
    final cleanName = faceName.trim();

    if (cleanName.isEmpty) {
      throw ArgumentError('Enter a face name.');
    }

    if (faceOrder < 1) {
      throw ArgumentError('Face order must be at least 1.');
    }

    final pump = await (database.select(
      database.pumps,
    )..where((p) => p.id.equals(pumpId))).getSingleOrNull();

    if (pump == null) {
      throw StateError('Dispenser machine not found.');
    }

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

  // --------------------------------------------------
  // ADD AN INDIVIDUAL NOZZLE
  // Official fuel type must be MS or HSD.
  // --------------------------------------------------

  Future<void> addNozzle({
    required String id,
    required String outletId,
    required String pumpId,
    required String faceId,
    required String nozzleNumber,
    required int positionNumber,
    required String fuelType,
  }) async {
    final officialFuelType = fuelType.trim().toUpperCase();

    if (officialFuelType != 'MS' && officialFuelType != 'HSD') {
      throw ArgumentError('Fuel type must be MS or HSD.');
    }

    if (positionNumber < 1) {
      throw ArgumentError('Nozzle position must be at least 1.');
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

    
final existingPosition =
    await (database.select(database.nozzles)
          ..where((n) =>
              n.faceId.equals(faceId) &
              n.positionNumber.equals(positionNumber)))
        .getSingleOrNull();

if (existingPosition != null) {
  throw StateError('This nozzle position is already occupied.');
}

await database.into(database.nozzles).insert(
  NozzlesCompanion.insert(
    id: id,
    outletId: outletId,
    pumpId: pumpId,
    faceId: Value(faceId),
    nozzleNumber: nozzleNumber,
    positionNumber: Value(positionNumber),
    fuelType: officialFuelType,
    createdAt: DateTime.now(),
  ),
);
}


  // --------------------------------------------------
  // VERIFY PHYSICAL FUEL TYPE
  // Activation is allowed only when both types match.
  // --------------------------------------------------

  Future<void> verifyNozzleFuelType({
    required String nozzleId,
    required String physicallyCheckedFuelType,
  }) async {
    final checkedFuelType = physicallyCheckedFuelType.trim().toUpperCase();

    if (checkedFuelType != 'MS' && checkedFuelType != 'HSD') {
      throw ArgumentError('Verified fuel type must be MS or HSD.');
    }

    final nozzle = await (database.select(
      database.nozzles,
    )..where((n) => n.id.equals(nozzleId))).getSingleOrNull();

    if (nozzle == null) {
      throw StateError('Nozzle not found.');
    }

    if (nozzle.fuelType != checkedFuelType) {
      throw StateError(
        'FUEL TYPE MISMATCH: Official record says '
        '${nozzle.fuelType}, but physical check says '
        '$checkedFuelType. Correct and verify the mapping first.',
      );
    }

    await (database.update(
      database.nozzles,
    )..where((n) => n.id.equals(nozzleId))).write(
      NozzlesCompanion(
        physicallyVerifiedFuelType: Value(checkedFuelType),
        isVerified: const Value(true),
      ),
    );
  }

  // --------------------------------------------------
  // GET ONE OUTLET
  // --------------------------------------------------

  Future<Outlet?> getOutlet(String outletId) {
    return (database.select(
      database.outlets,
    )..where((outlet) => outlet.id.equals(outletId))).getSingleOrNull();
  }

  // --------------------------------------------------
  // GET ALL OUTLETS
  // --------------------------------------------------

  Future<List<Outlet>> getAllOutlets() {
    return database.select(database.outlets).get();
  }

  // --------------------------------------------------
  // GET MACHINES BELONGING TO AN OUTLET
  // --------------------------------------------------

  Future<List<Pump>> getPumps(String outletId) {
    return (database.select(database.pumps)
          ..where((pump) => pump.outletId.equals(outletId))
          ..orderBy([(pump) => OrderingTerm.asc(pump.pumpNumber)]))
        .get();
  }

  // --------------------------------------------------
  // GET FACES BELONGING TO A MACHINE
  // --------------------------------------------------

  Future<List<PumpFace>> getPumpFaces(String pumpId) {
    return (database.select(database.pumpFaces)
          ..where((face) => face.pumpId.equals(pumpId))
          ..orderBy([(face) => OrderingTerm.asc(face.faceOrder)]))
        .get();
  }

  // --------------------------------------------------
  // GET NOZZLES BELONGING TO A FACE
  // --------------------------------------------------

  Future<List<Nozzle>> getNozzlesForFace(String faceId) {
    return (database.select(database.nozzles)
          ..where((nozzle) => nozzle.faceId.equals(faceId))
          ..orderBy([(nozzle) => OrderingTerm.asc(nozzle.positionNumber)]))
        .get();
  }
}
