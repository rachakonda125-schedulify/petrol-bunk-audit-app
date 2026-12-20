import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:petrol_bunk_audit_app/data/app_database.dart';
import 'package:petrol_bunk_audit_app/data/nozzle_reading_repository.dart';
import 'package:petrol_bunk_audit_app/data/authentication_repository.dart';
import 'package:petrol_bunk_audit_app/data/credential_security.dart';
import 'package:petrol_bunk_audit_app/data/product_price_repository.dart';
import 'package:petrol_bunk_audit_app/data/shift_repository.dart';

void main() {
  late AppDatabase database;
  late ShiftRepository repository;
  late NozzleReadingRepository readingRepository;
  late AuthenticationRepository auth;
  late AuthenticationRepository ownerAuth;
  late AuthenticatedSession operator;
  late AuthenticatedSession owner;

  final startedAt = DateTime(2026, 12, 19, 6);

  Future<void> insertNozzle({
    required String id,
    required String outletId,
    required String pumpId,
    bool active = true,
    bool verified = true,
    String fuelType = 'MS',
    String? physicalFuelType = 'MS',
  }) async {
    await database
        .into(database.nozzles)
        .insert(
          NozzlesCompanion.insert(
            id: id,
            outletId: outletId,
            pumpId: pumpId,
            nozzleNumber: id,
            fuelType: fuelType,
            physicallyVerifiedFuelType: Value(physicalFuelType),
            isVerified: Value(verified),
            isActive: Value(active),
            createdAt: startedAt,
          ),
        );
  }

  Future<void> createAssignedShift({
    String shiftId = 'shift-01',
    String? operatorAccountId,
    String outletId = 'outlet-01',
    List<String> nozzleIds = const ['nozzle-01'],
    DateTime? shiftStart,
  }) async {
    await repository.createShiftWithNozzles(
      actor: owner,
      id: shiftId,
      outletId: outletId,
      operatorAccountId: operatorAccountId ?? operator.accountId,
      startedAt: shiftStart ?? startedAt,
      nozzleIds: nozzleIds,
    );
  }

  Future<void> saveReading({
    required String readingId,
    required String shiftId,
    required String nozzleId,
    required int opening,
    required int closing,
  }) async {
    await readingRepository.saveProductAwareNozzleReading(
      actor: operator,
      id: readingId,
      shiftId: shiftId,
      nozzleId: nozzleId,
      openingMilliLitres: opening,
      closingMilliLitres: closing,
      ordinaryTestingDispensedMilliLitres: 0,
      ordinaryTestingReturnedMilliLitres: 0,
      densityTestingDispensedMilliLitres: 0,
      densityTestingReturnedMilliLitres: 0,
    );
  }

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    auth = AuthenticationRepository(
      database,
      credentialSecurity: CredentialSecurity(workFactor: 1000),
    );
    ownerAuth = AuthenticationRepository(
      database,
      credentialSecurity: CredentialSecurity(workFactor: 1000),
    );
    repository = ShiftRepository(database, authentication: ownerAuth);
    readingRepository = NozzleReadingRepository(database, authentication: auth);

    await database
        .into(database.outlets)
        .insert(
          OutletsCompanion.insert(
            id: 'outlet-01',
            ownerName: 'Test Owner',
            name: 'Test Petrol Bunk',
            dealerCode: 'TEST001',
            oilCompany: 'BPCL',
            address: 'Test Address',
            city: 'Test City',
            state: 'Andhra Pradesh',
            pinCode: '533001',
            createdAt: startedAt,
          ),
        );

    await database
        .into(database.pumps)
        .insert(
          PumpsCompanion.insert(
            id: 'pump-01',
            outletId: 'outlet-01',
            pumpNumber: 1,
          ),
        );

    await insertNozzle(
      id: 'nozzle-01',
      outletId: 'outlet-01',
      pumpId: 'pump-01',
    );
    final credential = await auth.hashCredential('operator-password');
    await database.customStatement(
      "INSERT INTO accounts (id,outlet_id,display_name,mobile_number,role,credential_hash,credential_salt,created_at) "
      "VALUES ('operator-01','outlet-01','Employee One','9000000001','pumpOperator','${credential.hash}','${credential.salt}',${startedAt.millisecondsSinceEpoch ~/ 1000})",
    );
    operator = await auth.signInPumpOperator(
      mobileNumber: '9000000001',
      credential: 'operator-password',
    );
    await (database.update(
      database.nozzles,
    )..where((nozzle) => nozzle.id.equals('nozzle-01'))).write(
      const NozzlesCompanion(productId: Value('product_regular_petrol')),
    );
    final ownerCredential = await ownerAuth.hashCredential('owner-password');
    await database.customStatement(
      "INSERT INTO accounts (id,outlet_id,display_name,mobile_number,role,credential_hash,credential_salt,created_at) "
      "VALUES ('owner-01','outlet-01','Test Owner Account','9000000002','owner','${ownerCredential.hash}','${ownerCredential.salt}',${startedAt.millisecondsSinceEpoch ~/ 1000})",
    );
    owner = await ownerAuth.signInOwner(
      mobileNumber: '9000000002',
      password: 'owner-password',
    );
    await ProductPriceRepository(database, ownerAuth).createPrice(
      actor: owner,
      productId: 'product_regular_petrol',
      pricePaisePerLitre: 10550,
      effectiveAt: startedAt,
    );
  });

  tearDown(() async {
    await database.close();
  });

  group('Shift repository', () {
    test('creates a shift with correct employee and outlet', () async {
      await repository.createShiftWithNozzles(
        actor: owner,
        id: 'shift-01',
        outletId: 'outlet-01',
        operatorAccountId: operator.accountId,
        startedAt: startedAt,
        nozzleIds: ['nozzle-01'],
      );

      final shift = await repository.getShift('shift-01');

      expect(shift, isNotNull);
      expect(shift!.employeeName, operator.displayName);
      expect(shift.outletId, 'outlet-01');
      expect(shift.status, ShiftRepository.openStatus);
    });

    test('assigns a verified nozzle to an open shift', () async {
      await createAssignedShift();

      final assignedNozzles = await repository.getNozzlesAssignedToShift(
        'shift-01',
      );

      expect(assignedNozzles.length, 1);
      expect(assignedNozzles.first.id, 'nozzle-01');
    });

    test('can return only active assigned nozzles for reading entry', () async {
      await createAssignedShift();
      await (database.update(database.nozzles)
            ..where((n) => n.id.equals('nozzle-01')))
          .write(const NozzlesCompanion(isActive: Value(false)));

      final allAssigned = await repository.getNozzlesAssignedToShift(
        'shift-01',
      );
      final activeAssigned = await repository.getNozzlesAssignedToShift(
        'shift-01',
        activeOnly: true,
      );

      expect(allAssigned.map((nozzle) => nozzle.id), ['nozzle-01']);
      expect(activeAssigned, isEmpty);
    });

    test('rejects duplicate nozzle IDs without creating a shift', () async {
      await expectLater(
        createAssignedShift(nozzleIds: ['nozzle-01', 'nozzle-01']),
        throwsArgumentError,
      );
      expect(await repository.getShift('shift-01'), isNull);
    });

    test('saves reading and calculates net sales correctly', () async {
      await createAssignedShift();

      await readingRepository.saveProductAwareNozzleReading(
        actor: operator,
        id: 'reading-01',
        shiftId: 'shift-01',
        nozzleId: 'nozzle-01',
        openingMilliLitres: 1000000,
        closingMilliLitres: 1500000,
        ordinaryTestingDispensedMilliLitres: 2000,
        ordinaryTestingReturnedMilliLitres: 500,
        densityTestingDispensedMilliLitres: 1000,
        densityTestingReturnedMilliLitres: 1000,
      );

      final readings = await database.select(database.nozzleReadings).get();

      expect(readings.length, 1);

      final reading = readings.first;

      expect(reading.shiftId, 'shift-01');
      expect(reading.closingMilliLitres - reading.openingMilliLitres, 500000);
      expect(reading.netSalesMilliLitres, 497000);
      expect(reading.salesAmountPaise, 5243350);
      expect(reading.ordinaryTestingReturnedMilliLitres, 500);
      expect(reading.densityTestingReturnedMilliLitres, 1000);
    });

    test('prevents closing a shift without all nozzle readings', () async {
      await insertNozzle(
        id: 'nozzle-02',
        outletId: 'outlet-01',
        pumpId: 'pump-01',
      );
      await createAssignedShift(nozzleIds: ['nozzle-01', 'nozzle-02']);

      await saveReading(
        readingId: 'reading-01',
        shiftId: 'shift-01',
        nozzleId: 'nozzle-01',
        opening: 1000000,
        closing: 1500000,
      );

      await expectLater(
        repository.closeShift(
          shiftId: 'shift-01',
          endedAt: startedAt.add(const Duration(hours: 8)),
          actor: owner,
        ),
        throwsStateError,
      );
    });

    test('rejects incorrect opening reading during handover', () async {
      await createAssignedShift();

      await saveReading(
        readingId: 'reading-01',
        shiftId: 'shift-01',
        nozzleId: 'nozzle-01',
        opening: 1000000,
        closing: 1500000,
      );

      await repository.closeShift(
        shiftId: 'shift-01',
        endedAt: startedAt.add(const Duration(hours: 8)),
        actor: owner,
      );

      await repository.createShiftWithNozzles(
        actor: owner,
        id: 'shift-02',
        outletId: 'outlet-01',
        operatorAccountId: operator.accountId,
        startedAt: startedAt.add(const Duration(hours: 8)),
        nozzleIds: ['nozzle-01'],
      );

      await expectLater(
        saveReading(
          readingId: 'reading-02',
          shiftId: 'shift-02',
          nozzleId: 'nozzle-01',
          opening: 1400000,
          closing: 1600000,
        ),
        throwsStateError,
      );
    });
  });

  group('Shift repository hardening', () {
    test('rejects a Pump Operator account from another outlet', () async {
      await database.customStatement(
        "INSERT INTO outlets VALUES ('outlet-02','Owner','Other','D','Oil','A','C','S','1',0,100)",
      );
      final credential = await auth.hashCredential('remote-password');
      await database.customStatement(
        "INSERT INTO accounts (id,outlet_id,display_name,mobile_number,role,credential_hash,credential_salt,created_at) "
        "VALUES ('remote-operator','outlet-02','Employee One','9000000099','pumpOperator','${credential.hash}','${credential.salt}',100)",
      );
      await expectLater(
        repository.createShiftWithNozzles(
          actor: owner,
          id: 'cross-outlet-shift',
          outletId: 'outlet-01',
          operatorAccountId: 'remote-operator',
          nozzleIds: ['nozzle-01'],
        ),
        throwsStateError,
      );
    });

    test(
      'name changes retain account ownership and shift name snapshot',
      () async {
        await createAssignedShift();
        await (database.update(
          database.accounts,
        )..where((a) => a.id.equals(operator.accountId))).write(
          const AccountsCompanion(displayName: Value('Renamed Operator')),
        );
        await saveReading(
          readingId: 'reading-renamed',
          shiftId: 'shift-01',
          nozzleId: 'nozzle-01',
          opening: 1000000,
          closing: 1100000,
        );
        final shift = await repository.getShift('shift-01');
        final reading = await database
            .select(database.nozzleReadings)
            .getSingle();
        expect(shift!.operatorAccountId, operator.accountId);
        expect(shift.employeeName, 'Employee One');
        expect(reading.recordedByAccountId, operator.accountId);
      },
    );

    test(
      'deactivation blocks new readings while preserving shift history',
      () async {
        await createAssignedShift();
        await saveReading(
          readingId: 'reading-before-deactivation',
          shiftId: 'shift-01',
          nozzleId: 'nozzle-01',
          opening: 1000000,
          closing: 1100000,
        );
        await ownerAuth.deactivatePumpOperator(
          actor: owner,
          pumpOperatorId: operator.accountId,
        );
        await expectLater(
          saveReading(
            readingId: 'reading-after-deactivation',
            shiftId: 'shift-01',
            nozzleId: 'nozzle-01',
            opening: 1000000,
            closing: 1100000,
          ),
          throwsStateError,
        );
        expect(await repository.getShift('shift-01'), isNotNull);
        final history = await database.select(database.nozzleReadings).get();
        expect(history.map((reading) => reading.id), [
          'reading-before-deactivation',
        ]);
      },
    );

    test(
      'historical unlinked shift requires a reasoned authorized link',
      () async {
        await database.customStatement(
          'DROP TRIGGER shifts_require_operator_insert',
        );
        await database.customStatement(
          "INSERT INTO shifts (id,outlet_id,employee_name,started_at,status,created_at) "
          "VALUES ('legacy-shift','outlet-01','Old Snapshot',100,'OPEN',100)",
        );
        final unlinked = await repository.getShift('legacy-shift');
        expect(unlinked!.operatorAccountId, isNull);
        await expectLater(
          repository.linkLegacyShiftToOperator(
            actor: owner,
            shiftId: 'legacy-shift',
            operatorAccountId: operator.accountId,
            reason: '  ',
          ),
          throwsArgumentError,
        );
        await repository.linkLegacyShiftToOperator(
          actor: owner,
          shiftId: 'legacy-shift',
          operatorAccountId: operator.accountId,
          reason: 'Verified against the paper shift register',
        );
        final linked = await repository.getShift('legacy-shift');
        expect(linked!.operatorAccountId, operator.accountId);
        expect(linked.employeeName, 'Old Snapshot');
        final audit = await database
            .select(database.shiftOperatorMappingEvents)
            .getSingle();
        expect(audit.actorAccountId, owner.accountId);
        expect(audit.actorRole, 'owner');
        expect(audit.reason, 'Verified against the paper shift register');
        await expectLater(
          database.customStatement('DELETE FROM shift_operator_mapping_events'),
          throwsA(anything),
        );
      },
    );

    test(
      'prevents one nozzle from being assigned to two open shifts',
      () async {
        await createAssignedShift();

        await expectLater(
          createAssignedShift(
            shiftId: 'shift-02',
            operatorAccountId: operator.accountId,
          ),
          throwsStateError,
        );
        expect(await repository.getShift('shift-02'), isNull);
      },
    );

    test('rejects assignment of an inactive nozzle', () async {
      await (database.update(database.nozzles)
            ..where((n) => n.id.equals('nozzle-01')))
          .write(const NozzlesCompanion(isActive: Value(false)));

      await expectLater(createAssignedShift(), throwsStateError);
      expect(await repository.getShift('shift-01'), isNull);
    });

    test('rejects assignment of an unverified nozzle', () async {
      await (database.update(database.nozzles)
            ..where((n) => n.id.equals('nozzle-01')))
          .write(const NozzlesCompanion(isVerified: Value(false)));

      await expectLater(createAssignedShift(), throwsStateError);
      expect(await repository.getShift('shift-01'), isNull);
    });

    test('rejects assignment when physical and official fuel differ', () async {
      await (database.update(
        database.nozzles,
      )..where((n) => n.id.equals('nozzle-01'))).write(
        const NozzlesCompanion(physicallyVerifiedFuelType: Value('HSD')),
      );

      await expectLater(createAssignedShift(), throwsStateError);
      expect(await repository.getShift('shift-01'), isNull);
    });

    test('rejects reading for a nozzle not assigned to the shift', () async {
      await database
          .into(database.shifts)
          .insert(
            ShiftsCompanion.insert(
              id: 'shift-01',
              outletId: 'outlet-01',
              operatorAccountId: Value(operator.accountId),
              employeeName: operator.displayName,
              startedAt: startedAt,
              createdAt: startedAt,
            ),
          );

      await expectLater(
        saveReading(
          readingId: 'reading-01',
          shiftId: 'shift-01',
          nozzleId: 'nozzle-01',
          opening: 1000000,
          closing: 1100000,
        ),
        throwsStateError,
      );
    });

    test('rejects duplicate reading for the same nozzle and shift', () async {
      await createAssignedShift();

      await saveReading(
        readingId: 'reading-01',
        shiftId: 'shift-01',
        nozzleId: 'nozzle-01',
        opening: 1000000,
        closing: 1500000,
      );

      await expectLater(
        saveReading(
          readingId: 'reading-02',
          shiftId: 'shift-01',
          nozzleId: 'nozzle-01',
          opening: 1500000,
          closing: 1600000,
        ),
        throwsStateError,
      );
    });

    test('rejects a new reading after the shift is closed', () async {
      await createAssignedShift();

      await saveReading(
        readingId: 'reading-01',
        shiftId: 'shift-01',
        nozzleId: 'nozzle-01',
        opening: 1000000,
        closing: 1500000,
      );

      await repository.closeShift(
        shiftId: 'shift-01',
        endedAt: startedAt.add(const Duration(hours: 8)),
        actor: owner,
      );

      await expectLater(
        saveReading(
          readingId: 'reading-02',
          shiftId: 'shift-01',
          nozzleId: 'nozzle-01',
          opening: 1500000,
          closing: 1600000,
        ),
        throwsStateError,
      );
    });

    test('rejects a nozzle belonging to another outlet', () async {
      await database
          .into(database.outlets)
          .insert(
            OutletsCompanion.insert(
              id: 'outlet-02',
              ownerName: 'Another Owner',
              name: 'Another Petrol Bunk',
              dealerCode: 'TEST002',
              oilCompany: 'BPCL',
              address: 'Another Address',
              city: 'Another City',
              state: 'Andhra Pradesh',
              pinCode: '533002',
              createdAt: startedAt,
            ),
          );

      await database
          .into(database.pumps)
          .insert(
            PumpsCompanion.insert(
              id: 'pump-02',
              outletId: 'outlet-02',
              pumpNumber: 1,
            ),
          );

      await insertNozzle(
        id: 'nozzle-02',
        outletId: 'outlet-02',
        pumpId: 'pump-02',
      );

      await expectLater(
        repository.createShiftWithNozzles(
          actor: owner,
          id: 'shift-01',
          outletId: 'outlet-01',
          operatorAccountId: operator.accountId,
          startedAt: startedAt,
          nozzleIds: ['nozzle-01', 'nozzle-02'],
        ),
        throwsStateError,
      );
      expect(await repository.getShift('shift-01'), isNull);
      expect(
        await database.select(database.shiftNozzleAssignments).get(),
        isEmpty,
      );
    });
  });
}
