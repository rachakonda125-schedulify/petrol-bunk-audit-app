import 'package:drift/drift.dart' show OrderingTerm, Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petrol_bunk_audit_app/data/app_database.dart';
import 'package:petrol_bunk_audit_app/data/authentication_repository.dart';
import 'package:petrol_bunk_audit_app/data/calibration_repository.dart';
import 'package:petrol_bunk_audit_app/data/credential_security.dart';
import 'package:petrol_bunk_audit_app/data/dip_reading_repository.dart';
import 'package:petrol_bunk_audit_app/data/nozzle_product_mapping_repository.dart';
import 'package:petrol_bunk_audit_app/data/nozzle_reading_repository.dart';
import 'package:petrol_bunk_audit_app/data/product_price_repository.dart';
import 'package:petrol_bunk_audit_app/data/shift_repository.dart';

void main() {
  late AppDatabase db;
  late AuthenticationRepository ownerAuth;
  late AuthenticationRepository managerAuth;
  late AuthenticationRepository accountantAuth;
  late AuthenticationRepository operatorAuth;
  late AuthenticationRepository secondOperatorAuth;
  late AuthenticationRepository otherOwnerAuth;
  late AuthenticatedSession owner;
  late AuthenticatedSession manager;
  late AuthenticatedSession accountant;
  late AuthenticatedSession operator;
  late AuthenticatedSession secondOperator;
  final start = DateTime.utc(2026, 12, 20, 8);
  final security = CredentialSecurity(workFactor: 1000);

  Future<AuthenticatedSession> addOwner({
    required String id,
    required String mobile,
    required String outletId,
  }) async {
    final auth = id == 'owner-1'
        ? ownerAuth
        : AuthenticationRepository(db, credentialSecurity: security);
    if (id == 'owner-2') otherOwnerAuth = auth;
    final credential = await auth.hashCredential('owner-credential-$id');
    await db.customStatement(
      "INSERT INTO accounts (id,outlet_id,display_name,mobile_number,role,credential_hash,credential_salt,created_at) "
      "VALUES ('$id','$outletId','Owner $id','$mobile','owner','${credential.hash}','${credential.salt}',${start.millisecondsSinceEpoch ~/ 1000})",
    );
    return auth.signInOwner(
      mobileNumber: mobile,
      password: 'owner-credential-$id',
    );
  }

  Future<void> addNozzle(String id, {String fuel = 'MS'}) async {
    await db
        .into(db.nozzles)
        .insert(
          NozzlesCompanion.insert(
            id: id,
            outletId: 'outlet-1',
            pumpId: 'pump-1',
            nozzleNumber: id,
            fuelType: fuel,
            physicallyVerifiedFuelType: Value(fuel),
            isVerified: const Value(true),
            createdAt: start,
          ),
        );
  }

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    ownerAuth = AuthenticationRepository(db, credentialSecurity: security);
    await db
        .into(db.outlets)
        .insert(
          OutletsCompanion.insert(
            id: 'outlet-1',
            ownerName: 'Owner',
            name: 'Station One',
            dealerCode: 'D1',
            oilCompany: 'Oil',
            address: 'A',
            city: 'C',
            state: 'AP',
            pinCode: '533001',
            createdAt: start,
          ),
        );
    await db
        .into(db.outlets)
        .insert(
          OutletsCompanion.insert(
            id: 'outlet-2',
            ownerName: 'Owner Two',
            name: 'Station Two',
            dealerCode: 'D2',
            oilCompany: 'Oil',
            address: 'B',
            city: 'C',
            state: 'AP',
            pinCode: '533002',
            createdAt: start,
          ),
        );
    owner = await addOwner(
      id: 'owner-1',
      mobile: '9000000001',
      outletId: 'outlet-1',
    );
    await ownerAuth.createManager(
      actor: owner,
      id: 'manager-1',
      displayName: 'Manager',
      mobileNumber: '9000000002',
      initialPin: '12345678',
    );
    managerAuth = AuthenticationRepository(db, credentialSecurity: security);
    manager = await managerAuth.signInManager(
      mobileNumber: '9000000002',
      pin: '12345678',
    );
    accountantAuth = AuthenticationRepository(db, credentialSecurity: security);
    final credential = await accountantAuth.hashCredential('accountant-pass');
    await db.customStatement(
      "INSERT INTO accounts (id,outlet_id,display_name,mobile_number,role,credential_hash,credential_salt,created_at) "
      "VALUES ('accountant-1','outlet-1','Accountant','9000000003','accountant','${credential.hash}','${credential.salt}',${start.millisecondsSinceEpoch ~/ 1000})",
    );
    accountant = await accountantAuth.signInAccountant(
      mobileNumber: '9000000003',
      credential: 'accountant-pass',
    );
    operatorAuth = AuthenticationRepository(db, credentialSecurity: security);
    final operatorCredential = await operatorAuth.hashCredential(
      'operator-pass',
    );
    await db.customStatement(
      "INSERT INTO accounts (id,outlet_id,display_name,mobile_number,role,credential_hash,credential_salt,created_at) "
      "VALUES ('operator-1','outlet-1','Pump Operator','9000000005','pumpOperator','${operatorCredential.hash}','${operatorCredential.salt}',${start.millisecondsSinceEpoch ~/ 1000})",
    );
    operator = await operatorAuth.signInPumpOperator(
      mobileNumber: '9000000005',
      credential: 'operator-pass',
    );
    secondOperatorAuth = AuthenticationRepository(
      db,
      credentialSecurity: security,
    );
    final secondOperatorCredential = await secondOperatorAuth.hashCredential(
      'operator-two-pass',
    );
    await db.customStatement(
      "INSERT INTO accounts (id,outlet_id,display_name,mobile_number,role,credential_hash,credential_salt,created_at) "
      "VALUES ('operator-2','outlet-1','Second Operator','9000000006','pumpOperator','${secondOperatorCredential.hash}','${secondOperatorCredential.salt}',${start.millisecondsSinceEpoch ~/ 1000})",
    );
    secondOperator = await secondOperatorAuth.signInPumpOperator(
      mobileNumber: '9000000006',
      credential: 'operator-two-pass',
    );
    await db
        .into(db.pumps)
        .insert(
          PumpsCompanion.insert(
            id: 'pump-1',
            outletId: 'outlet-1',
            pumpNumber: 1,
          ),
        );
    await addNozzle('nozzle-ms');
    await addNozzle('nozzle-hsd', fuel: 'HSD');
    await db
        .into(db.tanks)
        .insert(
          TanksCompanion.insert(
            id: 'tank-1',
            outletId: 'outlet-1',
            tankNumber: 1,
            productId: 'product_diesel',
            productCategory: 'HSD',
            capacityMilliLitres: 6000000,
            createdByAccountId: owner.accountId,
            createdAt: start,
          ),
        );
    await db
        .into(db.calibrationVersions)
        .insert(
          CalibrationVersionsCompanion.insert(
            id: 'cal-1',
            tankId: 'tank-1',
            versionNumber: 1,
            minimumWholeMillimetre: 100,
            maximumWholeMillimetre: 200,
            perMillimetreMilliLitres: 6729,
            createdByAccountId: owner.accountId,
            createdAt: start,
          ),
        );
    await db
        .into(db.calibrationPoints)
        .insert(
          CalibrationPointsCompanion.insert(
            calibrationVersionId: 'cal-1',
            wholeMillimetre: 105,
            chartValueMilliLitres: 5627101,
          ),
        );
    await db
        .into(db.currentTankCalibrations)
        .insert(
          CurrentTankCalibrationsCompanion.insert(
            tankId: 'tank-1',
            calibrationVersionId: 'cal-1',
            publishedByAccountId: owner.accountId,
            publishedAt: start,
          ),
        );
  });

  tearDown(() async => db.close());

  test(
    'calibration edit audits actual actor and leaves saved dips unchanged',
    () async {
      final dips = DipReadingRepository(db, accountantAuth, clock: () => start);
      final oldDip = await dips.recordDailyDip(
        actor: accountant,
        tankId: 'tank-1',
        measurementTenthsMillimetre: 1056,
        submissionId: 'dip-original',
      );
      final calibrations = CalibrationRepository(
        db,
        managerAuth,
        clock: () => start,
      );
      await calibrations.updateChartValue(
        actor: manager,
        calibrationVersionId: 'cal-1',
        wholeMillimetre: 105,
        correctedMilliLitres: 5627200,
      );
      final storedOld = await (db.select(
        db.dipReadings,
      )..where((d) => d.id.equals('dip-original'))).getSingle();
      expect(storedOld.calculatedMilliLitres, oldDip.calculatedMilliLitres);
      expect(storedOld.chartValueAtReadingMilliLitres, 5627101);
      final newDip = await dips.recordDailyDip(
        actor: accountant,
        tankId: 'tank-1',
        measurementTenthsMillimetre: 1056,
        submissionId: 'dip-after-edit',
      );
      expect(newDip.calculatedMilliLitres, 5667574);
      final audit = await db.select(db.calibrationEditAuditEvents).getSingle();
      expect(audit.previousValue, 5627101);
      expect(audit.correctedValue, 5627200);
      expect(audit.actorAccountId, manager.accountId);
      expect(audit.actorRole, 'MANAGER');
      expect(audit.tankId, 'tank-1');
      expect(audit.calibrationVersionId, 'cal-1');
    },
  );

  test('audit insertion failure rolls back calibration update', () async {
    await db.customStatement('''CREATE TRIGGER fail_calibration_audit
      BEFORE INSERT ON calibration_edit_audit_events
      BEGIN SELECT RAISE(ABORT, 'forced audit failure'); END''');
    final repository = CalibrationRepository(db, ownerAuth, clock: () => start);
    await expectLater(
      repository.updatePerMillimetre(
        actor: owner,
        calibrationVersionId: 'cal-1',
        correctedMilliLitres: 7000,
      ),
      throwsA(anything),
    );
    final version = await db.select(db.calibrationVersions).getSingle();
    expect(version.perMillimetreMilliLitres, 6729);
    expect(await db.select(db.calibrationEditAuditEvents).get(), isEmpty);
  });

  test('inactive Manager sessions cannot edit calibration', () async {
    await (db.update(db.accounts)..where((a) => a.id.equals(manager.accountId)))
        .write(const AccountsCompanion(isActive: Value(false)));
    await expectLater(
      CalibrationRepository(db, managerAuth).updatePerMillimetre(
        actor: manager,
        calibrationVersionId: 'cal-1',
        correctedMilliLitres: 7000,
      ),
      throwsStateError,
    );
    expect(
      (await db.select(db.calibrationVersions).getSingle())
          .perMillimetreMilliLitres,
      6729,
    );
  });

  test(
    'dip requires the exact chart point and supports reasoned Owner correction',
    () async {
      final repository = DipReadingRepository(
        db,
        accountantAuth,
        clock: () => start,
      );
      await expectLater(
        repository.recordDailyDip(
          actor: accountant,
          tankId: 'tank-1',
          measurementTenthsMillimetre: 1201,
          submissionId: 'dip-missing',
        ),
        throwsA(
          isA<FormatException>().having(
            (e) => e.message,
            'message',
            contains('120 mm'),
          ),
        ),
      );
      final saved = await repository.recordDailyDip(
        actor: accountant,
        tankId: 'tank-1',
        measurementTenthsMillimetre: 1056,
        submissionId: 'dip-1',
      );
      await expectLater(
        repository.recordDailyDip(
          actor: accountant,
          tankId: 'tank-1',
          measurementTenthsMillimetre: 1056,
          submissionId: 'dip-1',
        ),
        throwsStateError,
      );
      final correctionRepo = DipReadingRepository(
        db,
        ownerAuth,
        clock: () => start,
      );
      await expectLater(
        correctionRepo.correctDipReading(
          actor: owner,
          dipReadingId: saved.id,
          replacementMeasurementTenthsMillimetre: 1057,
          reason: ' ',
        ),
        throwsArgumentError,
      );
      final correction = await correctionRepo.correctDipReading(
        actor: owner,
        dipReadingId: saved.id,
        replacementMeasurementTenthsMillimetre: 1057,
        reason: 'Corrected dip entry',
      );
      expect(correction.revisionNumber, 1);
      expect(
        correction.previousCalculatedMilliLitres,
        saved.calculatedMilliLitres,
      );
      expect(
        (await correctionRepo.getEffectiveDip(
          actor: owner,
          dipReadingId: saved.id,
        )).measurementTenthsMillimetre,
        1057,
      );
      expect(
        (await db.select(db.dipReadings).getSingle())
            .measurementTenthsMillimetre,
        1056,
      );
      await expectLater(
        correctionRepo.correctDipReading(
          actor: accountant,
          dipReadingId: saved.id,
          replacementMeasurementTenthsMillimetre: 1058,
          reason: 'Not allowed',
        ),
        throwsStateError,
      );
    },
  );

  test(
    'price history resolves effective price and enforces outlet authorization',
    () async {
      final prices = ProductPriceRepository(
        db,
        managerAuth,
        clock: () => start,
      );
      await prices.createPrice(
        actor: manager,
        productId: 'product_regular_petrol',
        pricePaisePerLitre: 10000,
        effectiveAt: start,
      );
      await prices.createPrice(
        actor: manager,
        productId: 'product_regular_petrol',
        pricePaisePerLitre: 10500,
        effectiveAt: start.add(const Duration(hours: 2)),
      );
      expect(
        (await prices.resolvePrice(
          actor: manager,
          outletId: 'outlet-1',
          productId: 'product_regular_petrol',
          at: start,
        ))!.pricePaisePerLitre,
        10000,
      );
      expect(
        (await prices.resolvePrice(
          actor: manager,
          outletId: 'outlet-1',
          productId: 'product_regular_petrol',
          at: start.add(const Duration(hours: 3)),
        ))!.pricePaisePerLitre,
        10500,
      );
      final otherOwner = await addOwner(
        id: 'owner-2',
        mobile: '9000000004',
        outletId: 'outlet-2',
      );
      await ProductPriceRepository(db, otherOwnerAuth).createPrice(
        actor: otherOwner,
        productId: 'product_diesel',
        pricePaisePerLitre: 20000,
      );
      await expectLater(
        ProductPriceRepository(db, otherOwnerAuth).resolvePrice(
          actor: otherOwner,
          outletId: 'outlet-1',
          productId: 'product_regular_petrol',
          at: start,
        ),
        throwsStateError,
      );
      final history = await db.select(db.productPrices).get();
      expect(history, hasLength(3));
      expect(history.where((p) => p.outletId == 'outlet-2'), hasLength(1));
    },
  );

  test(
    'mapping is Owner-only, category-safe, atomic and concurrency-safe',
    () async {
      final repo = NozzleProductMappingRepository(
        db,
        ownerAuth,
        clock: () => start,
      );
      await expectLater(
        repo.classifyLegacyMsNozzle(
          actor: manager,
          nozzleId: 'nozzle-ms',
          productId: 'product_regular_petrol',
        ),
        throwsStateError,
      );
      await expectLater(
        repo.classifyLegacyMsNozzle(
          actor: owner,
          nozzleId: 'nozzle-ms',
          productId: 'product_diesel',
        ),
        throwsStateError,
      );
      await repo.classifyLegacyMsNozzle(
        actor: owner,
        nozzleId: 'nozzle-ms',
        productId: 'product_regular_petrol',
      );
      await expectLater(
        repo.classifyLegacyMsNozzle(
          actor: owner,
          nozzleId: 'nozzle-ms',
          productId: 'product_power_petrol',
        ),
        throwsStateError,
      );
      final outcomes = await Future.wait([
        repo
            .correctProductMapping(
              actor: owner,
              nozzleId: 'nozzle-ms',
              productId: 'product_power_petrol',
              reason: 'Nozzle label verified',
            )
            .then((_) => true, onError: (_) => false),
        repo
            .correctProductMapping(
              actor: owner,
              nozzleId: 'nozzle-ms',
              productId: 'product_power_petrol',
              reason: 'Concurrent duplicate',
            )
            .then((_) => true, onError: (_) => false),
      ]);
      expect(outcomes.where((ok) => ok), hasLength(1));
      final events =
          await (db.select(db.nozzleProductMappingEvents)
                ..where((e) => e.nozzleId.equals('nozzle-ms'))
                ..orderBy([(e) => OrderingTerm.asc(e.occurredAt)]))
              .get();
      expect(events, hasLength(2));
      expect(events.last.previousProductId, 'product_regular_petrol');
      expect(events.last.productId, 'product_power_petrol');
      expect(events.last.actorAccountId, owner.accountId);
      expect(events.last.reason, isNotEmpty);
    },
  );

  test('mapping audit failure rolls back nozzle change and cross-outlet mapping is rejected', () async {
    final repo = NozzleProductMappingRepository(
      db,
      ownerAuth,
      clock: () => start,
    );
    await db.customStatement('''CREATE TRIGGER fail_mapping_audit
      BEFORE INSERT ON nozzle_product_mapping_events
      BEGIN SELECT RAISE(ABORT, 'forced mapping audit failure'); END''');
    await expectLater(
      repo.classifyLegacyMsNozzle(
        actor: owner,
        nozzleId: 'nozzle-ms',
        productId: 'product_regular_petrol',
      ),
      throwsA(anything),
    );
    expect(
      (await (db.select(
        db.nozzles,
      )..where((n) => n.id.equals('nozzle-ms'))).getSingle()).productId,
      isNull,
    );
    expect(await db.select(db.nozzleProductMappingEvents).get(), isEmpty);
    await db.customStatement('DROP TRIGGER fail_mapping_audit');
    final otherOwner = await addOwner(
      id: 'owner-2',
      mobile: '9000000004',
      outletId: 'outlet-2',
    );
    await expectLater(
      NozzleProductMappingRepository(db, otherOwnerAuth).classifyLegacyMsNozzle(
        actor: otherOwner,
        nozzleId: 'nozzle-ms',
        productId: 'product_regular_petrol',
      ),
      throwsStateError,
    );
  });

  test('new sales snapshot nozzle product and effective price; remapping does not rewrite history', () async {
    final mapping = NozzleProductMappingRepository(
      db,
      ownerAuth,
      clock: () => start,
    );
    await mapping.classifyLegacyMsNozzle(
      actor: owner,
      nozzleId: 'nozzle-ms',
      productId: 'product_regular_petrol',
    );
    final prices = ProductPriceRepository(db, ownerAuth, clock: () => start);
    await prices.createPrice(
      actor: owner,
      productId: 'product_regular_petrol',
      pricePaisePerLitre: 10000,
      effectiveAt: start,
    );
    final shifts = ShiftRepository(db, authentication: ownerAuth);
    await shifts.createShiftWithNozzles(
      actor: owner,
      id: 'shift-sale',
      outletId: 'outlet-1',
      operatorAccountId: operator.accountId,
      startedAt: start,
      nozzleIds: ['nozzle-ms'],
    );
    final sales = NozzleReadingRepository(db, authentication: operatorAuth);
    await sales.saveProductAwareNozzleReading(
      actor: operator,
      id: 'sale-1',
      shiftId: 'shift-sale',
      nozzleId: 'nozzle-ms',
      openingMilliLitres: 1000000,
      closingMilliLitres: 1500000,
      ordinaryTestingDispensedMilliLitres: 2000,
      ordinaryTestingReturnedMilliLitres: 0,
      densityTestingDispensedMilliLitres: 0,
      densityTestingReturnedMilliLitres: 0,
      recordedAt: start,
    );
    await mapping.correctProductMapping(
      actor: owner,
      nozzleId: 'nozzle-ms',
      productId: 'product_power_petrol',
      reason: 'Confirmed Power Petrol nozzle',
    );
    await prices.createPrice(
      actor: owner,
      productId: 'product_regular_petrol',
      pricePaisePerLitre: 12500,
      effectiveAt: start.add(const Duration(hours: 1)),
    );
    final sale = await db.select(db.nozzleReadings).getSingle();
    expect(sale.productId, 'product_regular_petrol');
    expect(sale.fuelPricePaisePerLitre, 10000);
    expect(sale.netSalesMilliLitres, 498000);
    expect(sale.salesAmountPaise, 4980000);
    await expectLater(
      db.customStatement(
        "UPDATE nozzle_readings SET product_id = 'product_power_petrol' WHERE id = 'sale-1'",
      ),
      throwsA(anything),
    );
    await expectLater(
      db.customStatement(
        "UPDATE nozzle_readings SET fuel_price_paise_per_litre = 1 WHERE id = 'sale-1'",
      ),
      throwsA(anything),
    );
    await expectLater(
      sales.saveProductAwareNozzleReading(
        actor: operator,
        id: 'sale-2',
        shiftId: 'shift-sale',
        nozzleId: 'nozzle-ms',
        openingMilliLitres: 1500000,
        closingMilliLitres: 1600000,
        ordinaryTestingDispensedMilliLitres: 0,
        ordinaryTestingReturnedMilliLitres: 0,
        densityTestingDispensedMilliLitres: 0,
        densityTestingReturnedMilliLitres: 0,
        recordedAt: start,
      ),
      throwsStateError,
    );
    expect(await db.select(db.nozzleReadings).get(), hasLength(1));
  });

  test(
    'product-aware sales reject unresolved mapping and missing outlet price',
    () async {
      await ShiftRepository(
        db,
        authentication: ownerAuth,
      ).createShiftWithNozzles(
        actor: owner,
        id: 'shift-unresolved',
        outletId: 'outlet-1',
        operatorAccountId: operator.accountId,
        startedAt: start,
        nozzleIds: ['nozzle-ms'],
      );
      final sales = NozzleReadingRepository(db, authentication: operatorAuth);
      await expectLater(
        sales.saveProductAwareNozzleReading(
          actor: operator,
          id: 'sale-unmapped',
          shiftId: 'shift-unresolved',
          nozzleId: 'nozzle-ms',
          openingMilliLitres: 0,
          closingMilliLitres: 1000,
          ordinaryTestingDispensedMilliLitres: 0,
          ordinaryTestingReturnedMilliLitres: 0,
          densityTestingDispensedMilliLitres: 0,
          densityTestingReturnedMilliLitres: 0,
          recordedAt: start,
        ),
        throwsStateError,
      );
      await NozzleProductMappingRepository(
        db,
        ownerAuth,
        clock: () => start,
      ).classifyLegacyMsNozzle(
        actor: owner,
        nozzleId: 'nozzle-ms',
        productId: 'product_regular_petrol',
      );
      await expectLater(
        sales.saveProductAwareNozzleReading(
          actor: operator,
          id: 'sale-no-price',
          shiftId: 'shift-unresolved',
          nozzleId: 'nozzle-ms',
          openingMilliLitres: 0,
          closingMilliLitres: 1000,
          ordinaryTestingDispensedMilliLitres: 0,
          ordinaryTestingReturnedMilliLitres: 0,
          densityTestingDispensedMilliLitres: 0,
          densityTestingReturnedMilliLitres: 0,
          recordedAt: start,
        ),
        throwsStateError,
      );
      expect(await db.select(db.nozzleReadings).get(), isEmpty);
    },
  );

  test(
    'Pump Operator sales are restricted to the operator assigned to the shift',
    () async {
      await addNozzle('nozzle-ms-2');
      await ShiftRepository(
        db,
        authentication: ownerAuth,
      ).createShiftWithNozzles(
        actor: owner,
        id: 'shift-other-operator',
        outletId: 'outlet-1',
        operatorAccountId: secondOperator.accountId,
        startedAt: start,
        nozzleIds: ['nozzle-ms-2'],
      );
      final sales = NozzleReadingRepository(db, authentication: operatorAuth);
      await expectLater(
        sales.saveProductAwareNozzleReading(
          actor: operator,
          id: 'sale-other-operator',
          shiftId: 'shift-other-operator',
          nozzleId: 'nozzle-ms-2',
          openingMilliLitres: 0,
          closingMilliLitres: 1000,
          ordinaryTestingDispensedMilliLitres: 0,
          ordinaryTestingReturnedMilliLitres: 0,
          densityTestingDispensedMilliLitres: 0,
          densityTestingReturnedMilliLitres: 0,
          recordedAt: start,
        ),
        throwsStateError,
      );
      expect(await db.select(db.nozzleReadings).get(), isEmpty);
    },
  );

  test('Accountant can record authorized operational nozzle sales', () async {
    await NozzleProductMappingRepository(
      db,
      ownerAuth,
      clock: () => start,
    ).classifyLegacyMsNozzle(
      actor: owner,
      nozzleId: 'nozzle-ms',
      productId: 'product_regular_petrol',
    );
    await ProductPriceRepository(db, ownerAuth, clock: () => start).createPrice(
      actor: owner,
      productId: 'product_regular_petrol',
      pricePaisePerLitre: 10000,
      effectiveAt: start,
    );
    await ShiftRepository(db, authentication: ownerAuth).createShiftWithNozzles(
      actor: owner,
      id: 'shift-accountant',
      outletId: 'outlet-1',
      operatorAccountId: operator.accountId,
      startedAt: start,
      nozzleIds: ['nozzle-ms'],
    );
    await expectLater(
      NozzleReadingRepository(
        db,
        authentication: accountantAuth,
      ).saveProductAwareNozzleReading(
        actor: accountant,
        id: 'sale-accountant',
        shiftId: 'shift-accountant',
        nozzleId: 'nozzle-ms',
        openingMilliLitres: 0,
        closingMilliLitres: 1000,
        ordinaryTestingDispensedMilliLitres: 0,
        ordinaryTestingReturnedMilliLitres: 0,
        densityTestingDispensedMilliLitres: 0,
        densityTestingReturnedMilliLitres: 0,
        recordedAt: start,
      ),
      completes,
    );
    expect(await db.select(db.nozzleReadings).get(), hasLength(1));
    expect(
      (await db.select(db.nozzleReadings).getSingle()).recordedByAccountId,
      accountant.accountId,
    );
  });

  test('Owner and Manager cannot record nozzle sales', () async {
    await ShiftRepository(db, authentication: ownerAuth).createShiftWithNozzles(
      actor: owner,
      id: 'shift-admin-denial',
      outletId: 'outlet-1',
      operatorAccountId: operator.accountId,
      startedAt: start,
      nozzleIds: ['nozzle-ms'],
    );
    for (final entry in [(ownerAuth, owner), (managerAuth, manager)]) {
      await expectLater(
        NozzleReadingRepository(
          db,
          authentication: entry.$1,
        ).saveProductAwareNozzleReading(
          actor: entry.$2,
          id: 'admin-sale-${entry.$2.accountId}',
          shiftId: 'shift-admin-denial',
          nozzleId: 'nozzle-ms',
          openingMilliLitres: 0,
          closingMilliLitres: 1000,
          ordinaryTestingDispensedMilliLitres: 0,
          ordinaryTestingReturnedMilliLitres: 0,
          densityTestingDispensedMilliLitres: 0,
          densityTestingReturnedMilliLitres: 0,
          recordedAt: start,
        ),
        throwsStateError,
      );
    }
    expect(await db.select(db.nozzleReadings).get(), isEmpty);
  });

  test('Pump Operator cannot use another outlet shift', () async {
    final otherOwner = await addOwner(
      id: 'owner-2',
      mobile: '9000000004',
      outletId: 'outlet-2',
    );
    await otherOwnerAuth.createPumpOperator(
      actor: otherOwner,
      id: 'operator-outlet-2',
      displayName: 'Remote Operator',
      mobileNumber: '9000000007',
      initialCredential: 'remote-operator-secret',
    );
    final remoteOperator = await otherOwnerAuth.signInPumpOperator(
      mobileNumber: '9000000007',
      credential: 'remote-operator-secret',
    );
    await ShiftRepository(db, authentication: ownerAuth).createShiftWithNozzles(
      actor: owner,
      id: 'shift-cross-outlet',
      outletId: 'outlet-1',
      operatorAccountId: operator.accountId,
      startedAt: start,
      nozzleIds: ['nozzle-ms'],
    );
    await expectLater(
      NozzleReadingRepository(
        db,
        authentication: otherOwnerAuth,
      ).saveProductAwareNozzleReading(
        actor: remoteOperator,
        id: 'sale-cross-outlet',
        shiftId: 'shift-cross-outlet',
        nozzleId: 'nozzle-ms',
        openingMilliLitres: 0,
        closingMilliLitres: 1000,
        ordinaryTestingDispensedMilliLitres: 0,
        ordinaryTestingReturnedMilliLitres: 0,
        densityTestingDispensedMilliLitres: 0,
        densityTestingReturnedMilliLitres: 0,
        recordedAt: start,
      ),
      throwsStateError,
    );
    expect(await db.select(db.nozzleReadings).get(), isEmpty);
  });

  test('legacy sales API fails closed without writing a reading', () async {
    final sales = NozzleReadingRepository(db, authentication: operatorAuth);
    await expectLater(
      sales.saveNozzleReading(
        id: 'legacy-sale',
        shiftId: 'missing-shift',
        nozzleId: 'nozzle-ms',
        openingMilliLitres: 0,
        closingMilliLitres: 1000,
        ordinaryTestingDispensedMilliLitres: 0,
        ordinaryTestingReturnedMilliLitres: 0,
        densityTestingDispensedMilliLitres: 0,
        densityTestingReturnedMilliLitres: 0,
        fuelPricePaisePerLitre: 1,
      ),
      throwsStateError,
    );
    expect(await db.select(db.nozzleReadings).get(), isEmpty);
  });
}
