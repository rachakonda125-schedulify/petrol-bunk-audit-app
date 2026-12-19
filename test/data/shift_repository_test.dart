import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:petrol_bunk_audit_app/data/app_database.dart';
import 'package:petrol_bunk_audit_app/data/shift_repository.dart';

void main() {
  late AppDatabase database;
  late ShiftRepository repository;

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

  Future<void> createShift({
    String shiftId = 'shift-01',
    String employeeName = 'Employee One',
    String outletId = 'outlet-01',
  }) async {
    await repository.createShift(
      id: shiftId,
      outletId: outletId,
      employeeName: employeeName,
      startedAt: startedAt,
    );
  }

  Future<void> createAssignedShift({String shiftId = 'shift-01'}) async {
    await createShift(shiftId: shiftId);

    await repository.assignNozzles(shiftId: shiftId, nozzleIds: ['nozzle-01']);
  }

  Future<void> saveReading({
    required String readingId,
    required String shiftId,
    required String nozzleId,
    required int opening,
    required int closing,
  }) async {
    await repository.saveNozzleReading(
      id: readingId,
      shiftId: shiftId,
      nozzleId: nozzleId,
      openingMilliLitres: opening,
      closingMilliLitres: closing,
      ordinaryTestingDispensedMilliLitres: 0,
      ordinaryTestingReturnedMilliLitres: 0,
      densityTestingDispensedMilliLitres: 0,
      densityTestingReturnedMilliLitres: 0,
      fuelPricePaisePerLitre: 10550,
    );
  }

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    repository = ShiftRepository(database);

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
  });

  tearDown(() async {
    await database.close();
  });

  group('Shift repository', () {
    test('creates a shift with correct employee and outlet', () async {
      await repository.createShift(
        id: 'shift-01',
        outletId: 'outlet-01',
        employeeName: ' Employee One ',
        startedAt: startedAt,
      );

      final shift = await repository.getShift('shift-01');

      expect(shift, isNotNull);
      expect(shift!.employeeName, 'Employee One');
      expect(shift.outletId, 'outlet-01');
      expect(shift.status, ShiftRepository.openStatus);
    });

    test('assigns a verified nozzle to an open shift', () async {
      await createAssignedShift();

      final assignments = await repository.getAssignedNozzles('shift-01');

      expect(assignments.length, 1);
      expect(assignments.first.nozzleId, 'nozzle-01');
    });

    test('rejects assigning the same nozzle twice', () async {
      await createAssignedShift();

      await expectLater(
        repository.assignNozzles(shiftId: 'shift-01', nozzleIds: ['nozzle-01']),
        throwsStateError,
      );
    });

    test('saves reading and calculates net sales correctly', () async {
      await createAssignedShift();

      await repository.saveNozzleReading(
        id: 'reading-01',
        shiftId: 'shift-01',
        nozzleId: 'nozzle-01',
        openingMilliLitres: 1000000,
        closingMilliLitres: 1500000,
        ordinaryTestingDispensedMilliLitres: 2000,
        ordinaryTestingReturnedMilliLitres: 500,
        densityTestingDispensedMilliLitres: 1000,
        densityTestingReturnedMilliLitres: 1000,
        fuelPricePaisePerLitre: 10550,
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
      await createAssignedShift();

      await expectLater(
        repository.closeShift(
          shiftId: 'shift-01',
          endedAt: startedAt.add(const Duration(hours: 8)),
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
      );

      await repository.createShift(
        id: 'shift-02',
        outletId: 'outlet-01',
        employeeName: 'Employee Two',
        startedAt: startedAt.add(const Duration(hours: 8)),
      );

      await repository.assignNozzles(
        shiftId: 'shift-02',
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
    test(
      'prevents one nozzle from being assigned to two open shifts',
      () async {
        await createAssignedShift();

        await createShift(shiftId: 'shift-02', employeeName: 'Employee Two');

        await expectLater(
          repository.assignNozzles(
            shiftId: 'shift-02',
            nozzleIds: ['nozzle-01'],
          ),
          throwsStateError,
        );
      },
    );

    test('rejects assignment of an inactive nozzle', () async {
      await (database.update(database.nozzles)
            ..where((n) => n.id.equals('nozzle-01')))
          .write(const NozzlesCompanion(isActive: Value(false)));

      await createShift();

      await expectLater(
        repository.assignNozzles(shiftId: 'shift-01', nozzleIds: ['nozzle-01']),
        throwsStateError,
      );
    });

    test('rejects assignment of an unverified nozzle', () async {
      await (database.update(database.nozzles)
            ..where((n) => n.id.equals('nozzle-01')))
          .write(const NozzlesCompanion(isVerified: Value(false)));

      await createShift();

      await expectLater(
        repository.assignNozzles(shiftId: 'shift-01', nozzleIds: ['nozzle-01']),
        throwsStateError,
      );
    });

    test('rejects assignment when physical and official fuel differ', () async {
      await (database.update(
        database.nozzles,
      )..where((n) => n.id.equals('nozzle-01'))).write(
        const NozzlesCompanion(physicallyVerifiedFuelType: Value('HSD')),
      );

      await createShift();

      await expectLater(
        repository.assignNozzles(shiftId: 'shift-01', nozzleIds: ['nozzle-01']),
        throwsStateError,
      );
    });

    test('rejects reading for a nozzle not assigned to the shift', () async {
      await createShift();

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

      await createShift();

      await expectLater(
        repository.assignNozzles(shiftId: 'shift-01', nozzleIds: ['nozzle-02']),
        throwsStateError,
      );
    });
  });
}
