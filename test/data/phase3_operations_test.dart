import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petrol_bunk_audit_app/data/app_database.dart';
import 'package:petrol_bunk_audit_app/data/authentication_repository.dart';
import 'package:petrol_bunk_audit_app/data/credential_security.dart';
import 'package:petrol_bunk_audit_app/data/dashboard_sales_repository.dart';
import 'package:petrol_bunk_audit_app/data/employee_repository.dart';
import 'package:petrol_bunk_audit_app/data/nozzle_product_mapping_repository.dart';
import 'package:petrol_bunk_audit_app/data/nozzle_reading_repository.dart';
import 'package:petrol_bunk_audit_app/data/outlet_repository.dart';
import 'package:petrol_bunk_audit_app/data/payment_handover_repository.dart';
import 'package:petrol_bunk_audit_app/data/product_price_repository.dart';
import 'package:petrol_bunk_audit_app/data/shift_repository.dart';
import 'package:petrol_bunk_audit_app/domain/app_role.dart';
import 'package:petrol_bunk_audit_app/domain/nozzle_sales_calculator.dart';

void main() {
  late AppDatabase db;
  late AuthenticationRepository ownerAuth;
  late AuthenticationRepository accountantAuth;
  late AuthenticationRepository operatorAuth;
  late AuthenticatedSession owner;
  late AuthenticatedSession accountant;
  late AuthenticatedSession operator;
  final start = DateTime.utc(2026, 12, 21, 6);
  final security = CredentialSecurity(workFactor: 1000);

  Future<void> addVerifiedNozzle({
    required String id,
    required String fuel,
    String? productId,
  }) async {
    await db
        .into(db.nozzles)
        .insert(
          NozzlesCompanion.insert(
            id: id,
            outletId: 'outlet-1',
            pumpId: 'outlet-1_pump_1',
            nozzleNumber: id,
            fuelType: fuel,
            physicallyVerifiedFuelType: Value(fuel),
            isVerified: const Value(true),
            productId: Value(productId),
            createdAt: start,
          ),
        );
  }

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    ownerAuth = AuthenticationRepository(db, credentialSecurity: security);
    accountantAuth = AuthenticationRepository(db, credentialSecurity: security);
    operatorAuth = AuthenticationRepository(db, credentialSecurity: security);
    final ownerCredential = await ownerAuth.hashCredential('OwnerSecret1!');
    await OutletRepository(db).saveOutlet(
      id: 'outlet-1',
      ownerName: 'Owner',
      name: 'Station',
      dealerCode: 'D1',
      oilCompany: 'Oil',
      address: 'A',
      city: 'C',
      state: 'Andhra Pradesh',
      pinCode: '533002',
      numberOfPumps: 2,
      ownerAccount: OwnerAccountSetup(
        accountId: 'owner-1',
        displayName: 'Owner',
        mobileNumber: '9000000001',
        email: 'owner@example.test',
        credential: ownerCredential,
      ),
    );
    owner = await ownerAuth.signInOwner(
      mobileNumber: '9000000001',
      password: 'OwnerSecret1!',
    );
    final accountantCredential = await accountantAuth.hashCredential(
      'AccountantSecret1!',
    );
    await db.customStatement(
      "INSERT INTO accounts (id,outlet_id,display_name,mobile_number,role,credential_hash,credential_salt,created_at) "
      "VALUES ('accountant-1','outlet-1','Accountant','9000000002','accountant','${accountantCredential.hash}','${accountantCredential.salt}',${start.millisecondsSinceEpoch ~/ 1000})",
    );
    accountant = await accountantAuth.signInAccountant(
      mobileNumber: '9000000002',
      credential: 'AccountantSecret1!',
    );
    await ownerAuth.createPumpOperator(
      actor: owner,
      id: 'operator-1',
      displayName: 'Operator One',
      mobileNumber: '9000000003',
      initialCredential: 'OperatorSecret1!',
    );
    operator = await operatorAuth.signInPumpOperator(
      mobileNumber: '9000000003',
      credential: 'OperatorSecret1!',
    );
    await addVerifiedNozzle(id: 'ms-1', fuel: 'MS');
    await addVerifiedNozzle(
      id: 'hsd-1',
      fuel: 'HSD',
      productId: 'product_diesel',
    );
    await NozzleProductMappingRepository(
      db,
      ownerAuth,
      clock: () => start,
    ).classifyLegacyMsNozzle(
      actor: owner,
      nozzleId: 'ms-1',
      productId: 'product_regular_petrol',
    );
    await ProductPriceRepository(db, ownerAuth, clock: () => start).createPrice(
      actor: owner,
      productId: 'product_regular_petrol',
      pricePaisePerLitre: 10000,
      effectiveAt: start,
    );
    await ProductPriceRepository(db, ownerAuth, clock: () => start).createPrice(
      actor: owner,
      productId: 'product_diesel',
      pricePaisePerLitre: 9000,
      effectiveAt: start,
    );
  });

  tearDown(() async => db.close());

  test('outlet registration creates pumps without inventing nozzles', () async {
    expect(await db.select(db.pumps).get(), hasLength(2));
    expect(await db.select(db.pumpFaces).get(), isEmpty);
    expect(
      await OutletRepository(db).isDispenserConfigurationComplete('outlet-1'),
      isFalse,
    );
  });

  test('employees can be created without a login account', () async {
    final employees = EmployeeRepository(db, ownerAuth, clock: () => start);
    final employee = await employees.createEmployee(
      actor: owner,
      id: 'emp-1',
      outletId: 'outlet-1',
      displayName: 'Pump Attendant',
    );
    expect(employee.accountId, isNull);
    expect(employee.displayName, 'Pump Attendant');
  });

  test('shift supports two employees and eight nozzle assignments', () async {
    for (var i = 2; i <= 4; i++) {
      await addVerifiedNozzle(
        id: 'ms-$i',
        fuel: 'MS',
        productId: 'product_regular_petrol',
      );
    }
    for (var i = 2; i <= 4; i++) {
      await addVerifiedNozzle(
        id: 'hsd-$i',
        fuel: 'HSD',
        productId: 'product_diesel',
      );
    }
    final employees = EmployeeRepository(db, ownerAuth, clock: () => start);
    await employees.createEmployee(
      actor: owner,
      id: 'emp-a',
      outletId: 'outlet-1',
      displayName: 'Attendant A',
    );
    await employees.createEmployee(
      actor: owner,
      id: 'emp-b',
      outletId: 'outlet-1',
      displayName: 'Attendant B',
    );
    await ShiftRepository(db, authentication: ownerAuth).createShiftWithNozzles(
      actor: owner,
      id: 'shift-two',
      outletId: 'outlet-1',
      employeeIds: const ['emp-a', 'emp-b'],
      startedAt: start,
      nozzleIds: const [
        'ms-1',
        'ms-2',
        'ms-3',
        'ms-4',
        'hsd-1',
        'hsd-2',
        'hsd-3',
        'hsd-4',
      ],
    );
    final assigned = await EmployeeRepository(
      db,
      ownerAuth,
    ).getEmployeesForShift('shift-two');
    expect(assigned.map((e) => e.id), ['emp-a', 'emp-b']);
    expect(
      await ShiftRepository(db).getNozzlesAssignedToShift('shift-two'),
      hasLength(8),
    );
  });

  test('overlapping employee assignment is rejected', () async {
    final employees = EmployeeRepository(db, ownerAuth, clock: () => start);
    await employees.createEmployee(
      actor: owner,
      id: 'emp-a',
      outletId: 'outlet-1',
      displayName: 'Attendant A',
    );
    final shifts = ShiftRepository(db, authentication: ownerAuth);
    await shifts.createShiftWithNozzles(
      actor: owner,
      id: 'shift-1',
      outletId: 'outlet-1',
      employeeIds: const ['emp-a'],
      startedAt: start,
      nozzleIds: const ['ms-1'],
    );
    await expectLater(
      shifts.createShiftWithNozzles(
        actor: owner,
        id: 'shift-2',
        outletId: 'outlet-1',
        employeeIds: const ['emp-a'],
        startedAt: start,
        nozzleIds: const ['hsd-1'],
      ),
      throwsStateError,
    );
  });

  test('testing returned is stored and not subtracted from net sales', () {
    const input = NozzleReadingInput(
      openingReading: '100',
      closingReading: '110',
      ordinaryTestingDispensed: '1',
      ordinaryTestingReturned: '0.5',
      densityTestingDispensed: '1',
      densityTestingReturned: '1',
      fuelPricePerLitre: '100',
    );
    final result = NozzleSalesCalculator.calculate(input);
    expect(result.grossMeterDifferenceLitres, 10);
    expect(result.netCustomerSalesLitres, 8);
    expect(result.ordinaryTestingReturnedMilliLitres, 500);
    expect(result.densityTestingReturnedMilliLitres, 1000);
  });

  test('closing reading becomes the next opening and duplicates are rejected', () async {
    final shifts = ShiftRepository(db, authentication: ownerAuth);
    final readings = NozzleReadingRepository(db, authentication: operatorAuth);
    await shifts.createShiftWithNozzles(
      actor: owner,
      id: 'shift-1',
      outletId: 'outlet-1',
      operatorAccountId: operator.accountId,
      startedAt: start,
      nozzleIds: const ['ms-1'],
    );
    await readings.saveProductAwareNozzleReading(
      actor: operator,
      id: 'reading-1',
      shiftId: 'shift-1',
      nozzleId: 'ms-1',
      openingMilliLitres: 100000,
      closingMilliLitres: 150000,
      ordinaryTestingDispensedMilliLitres: 1000,
      ordinaryTestingReturnedMilliLitres: 500,
      densityTestingDispensedMilliLitres: 0,
      densityTestingReturnedMilliLitres: 0,
      recordedAt: start,
    );
    await expectLater(
      readings.saveProductAwareNozzleReading(
        actor: operator,
        id: 'reading-dup',
        shiftId: 'shift-1',
        nozzleId: 'ms-1',
        openingMilliLitres: 100000,
        closingMilliLitres: 150000,
        ordinaryTestingDispensedMilliLitres: 0,
        ordinaryTestingReturnedMilliLitres: 0,
        densityTestingDispensedMilliLitres: 0,
        densityTestingReturnedMilliLitres: 0,
        recordedAt: start,
      ),
      throwsStateError,
    );
    await shifts.closeShift(
      shiftId: 'shift-1',
      endedAt: start.add(const Duration(hours: 8)),
      actor: owner,
    );
    await shifts.createShiftWithNozzles(
      actor: owner,
      id: 'shift-2',
      outletId: 'outlet-1',
      operatorAccountId: operator.accountId,
      startedAt: start.add(const Duration(hours: 8)),
      nozzleIds: const ['ms-1'],
    );
    await expectLater(
      readings.saveProductAwareNozzleReading(
        actor: operator,
        id: 'reading-2',
        shiftId: 'shift-2',
        nozzleId: 'ms-1',
        openingMilliLitres: 140000,
        closingMilliLitres: 160000,
        ordinaryTestingDispensedMilliLitres: 0,
        ordinaryTestingReturnedMilliLitres: 0,
        densityTestingDispensedMilliLitres: 0,
        densityTestingReturnedMilliLitres: 0,
        recordedAt: start.add(const Duration(hours: 8)),
      ),
      throwsStateError,
    );
    await readings.saveProductAwareNozzleReading(
      actor: operator,
      id: 'reading-2',
      shiftId: 'shift-2',
      nozzleId: 'ms-1',
      openingMilliLitres: 150000,
      closingMilliLitres: 160000,
      ordinaryTestingDispensedMilliLitres: 0,
      ordinaryTestingReturnedMilliLitres: 0,
      densityTestingDispensedMilliLitres: 0,
      densityTestingReturnedMilliLitres: 0,
      recordedAt: start.add(const Duration(hours: 8)),
    );
    final saved = await (db.select(
      db.nozzleReadings,
    )..where((r) => r.id.equals('reading-1'))).getSingle();
    expect(saved.ordinaryTestingReturnedMilliLitres, 500);
    expect(saved.netSalesMilliLitres, 49000);
    expect(saved.fuelPricePaisePerLitre, 10000);
    expect(saved.recordedByAccountId, operator.accountId);
  });

  test('payment handover preserves cash difference and explanation', () async {
    final shifts = ShiftRepository(db, authentication: ownerAuth);
    await shifts.createShiftWithNozzles(
      actor: owner,
      id: 'shift-pay',
      outletId: 'outlet-1',
      operatorAccountId: operator.accountId,
      startedAt: start,
      nozzleIds: const ['ms-1'],
    );
    await NozzleReadingRepository(
      db,
      authentication: accountantAuth,
    ).saveProductAwareNozzleReading(
      actor: accountant,
      id: 'reading-pay',
      shiftId: 'shift-pay',
      nozzleId: 'ms-1',
      openingMilliLitres: 0,
      closingMilliLitres: 10000,
      ordinaryTestingDispensedMilliLitres: 0,
      ordinaryTestingReturnedMilliLitres: 0,
      densityTestingDispensedMilliLitres: 0,
      densityTestingReturnedMilliLitres: 0,
      recordedAt: start,
    );
    final handover = await PaymentHandoverRepository(
      db,
      accountantAuth,
      clock: () => start,
    ).recordHandover(
      actor: accountant,
      id: 'handover-1',
      shiftId: 'shift-pay',
      cashCollectedPaise: 70000,
      upiPaise: 20000,
      cardPaise: 10000,
      otherNonCashPaise: 0,
      actualCashHandedOverPaise: 65000,
      explanation: 'Shortage counted at handover',
    );
    expect(handover.totalSalesPaise, 100000);
    expect(handover.expectedCashPaise, 70000);
    expect(handover.cashDifferencePaise, -5000);
    expect(handover.explanation, 'Shortage counted at handover');
    expect(handover.recordedByAccountId, accountant.accountId);
    final summary = await DashboardSalesRepository(db).loadOutletSummary(
      'outlet-1',
    );
    expect(summary.totalSalesPaise, 100000);
    expect(summary.cashHandedOverPaise, 65000);
    expect(summary.nonCashPaise, 30000);
  });

  test('accountant cannot manage shifts and owner inherits manager rights', () {
    expect(
      AppRolePermissions.allows(AppRole.accountant, AppPermission.manageShifts),
      isFalse,
    );
    expect(
      AppRolePermissions.allows(AppRole.owner, AppPermission.manageShifts),
      isTrue,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.accountant,
        AppPermission.recordNozzleReadings,
      ),
      isTrue,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.accountant,
        AppPermission.correctDipReadings,
      ),
      isFalse,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.accountant,
        AppPermission.manageDipReadings,
      ),
      isTrue,
    );
  });

  test('unclassified MS nozzles are not auto-classified as Regular or Power', () async {
    await addVerifiedNozzle(id: 'ms-legacy', fuel: 'MS');
    final nozzle = await (db.select(
      db.nozzles,
    )..where((n) => n.id.equals('ms-legacy'))).getSingle();
    expect(nozzle.productId, isNull);
  });
}
