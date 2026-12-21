import 'package:drift/drift.dart';

import 'app_database.dart';
import 'authentication_repository.dart';
import 'subscription_repository.dart';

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
    OwnerAccountSetup? ownerAccount,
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

      if (ownerAccount != null) {
        final mobileNumber = ownerAccount.mobileNumber.trim();
        final existingAccount = await (database.select(
          database.accounts,
        )..where((account) => account.mobileNumber.equals(mobileNumber)))
            .getSingleOrNull();
        if (existingAccount != null) {
          throw StateError('This mobile number is already registered.');
        }

        await database
            .into(database.accounts)
            .insert(
              AccountsCompanion.insert(
                id: ownerAccount.accountId,
                outletId: Value(id),
                displayName: ownerAccount.displayName,
                mobileNumber: mobileNumber,
                email: Value(ownerAccount.email),
                role: 'owner',
                credentialHash: ownerAccount.credential.hash,
                credentialSalt: ownerAccount.credential.salt,
                createdAt: DateTime.now(),
              ),
            );
        await database
            .into(database.accountAuditEvents)
            .insert(
              AccountAuditEventsCompanion.insert(
                id: 'account_event_${ownerAccount.accountId}_created',
                accountId: ownerAccount.accountId,
                actorAccountId: ownerAccount.accountId,
                eventType: 'OWNER_ACCOUNT_CREATED',
                occurredAt: DateTime.now(),
              ),
            );
      }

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
    await SubscriptionRepository(database).ensureTrial(id);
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
            productId: fuel == 'HSD'
                ? const Value('product_diesel')
                : const Value.absent(),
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
        productId: fuel == 'HSD'
            ? const Value('product_diesel')
            : const Value.absent(),
        physicallyVerifiedProductId: fuel == 'HSD'
            ? const Value('product_diesel')
            : const Value.absent(),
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
        productId: checked == 'HSD'
            ? const Value('product_diesel')
            : const Value.absent(),
        physicallyVerifiedProductId: checked == 'HSD'
            ? const Value('product_diesel')
            : const Value.absent(),
      ),
    );
  }

  Future<bool> isDispenserConfigurationComplete(String outletId) async {
    final pumps = await getPumps(outletId);
    if (pumps.isEmpty) return false;
    for (final pump in pumps) {
      final faces = await getPumpFaces(pump.id);
      if (faces.isEmpty) return false;
      var nozzleCount = 0;
      for (final face in faces) {
        nozzleCount += (await getNozzlesForFace(face.id)).length;
      }
      if (nozzleCount == 0) return false;
    }
    return true;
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
              (n) => n.outletId.equals(outletId) & n.isActive.equals(true),
            )
            ..orderBy([
              (n) => OrderingTerm.asc(n.pumpId),
              (n) => OrderingTerm.asc(n.faceId),
              (n) => OrderingTerm.asc(n.positionNumber),
            ]))
          .get();
}
