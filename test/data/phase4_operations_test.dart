import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petrol_bunk_audit_app/data/analytics_repository.dart';
import 'package:petrol_bunk_audit_app/data/app_database.dart';
import 'package:petrol_bunk_audit_app/data/authentication_repository.dart';
import 'package:petrol_bunk_audit_app/data/calibration_repository.dart';
import 'package:petrol_bunk_audit_app/data/credential_security.dart';
import 'package:petrol_bunk_audit_app/data/dashboard_sales_repository.dart';
import 'package:petrol_bunk_audit_app/data/dip_reading_repository.dart';
import 'package:petrol_bunk_audit_app/data/duty_less_repository.dart';
import 'package:petrol_bunk_audit_app/data/employee_repository.dart';
import 'package:petrol_bunk_audit_app/data/nozzle_product_mapping_repository.dart';
import 'package:petrol_bunk_audit_app/data/nozzle_reading_repository.dart';
import 'package:petrol_bunk_audit_app/data/outlet_repository.dart';
import 'package:petrol_bunk_audit_app/data/payment_handover_repository.dart';
import 'package:petrol_bunk_audit_app/data/product_price_repository.dart';
import 'package:petrol_bunk_audit_app/data/report_repository.dart';
import 'package:petrol_bunk_audit_app/data/salary_repository.dart';
import 'package:petrol_bunk_audit_app/data/shift_repository.dart';
import 'package:petrol_bunk_audit_app/data/stock_repository.dart';
import 'package:petrol_bunk_audit_app/data/tank_repository.dart';
import 'package:petrol_bunk_audit_app/domain/app_role.dart';

void main() {
  late AppDatabase db;
  late AuthenticationRepository ownerAuth;
  late AuthenticationRepository accountantAuth;
  late AuthenticationRepository operatorAuth;
  late AuthenticatedSession owner;
  late AuthenticatedSession accountant;
  late AuthenticatedSession operator;
  final start = DateTime.utc(2026, 12, 21, 8);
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
      productId: 'product_power_petrol',
      pricePaisePerLitre: 11000,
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

  test('schema version is 8 and preserves outlet identity', () async {
    expect(db.schemaVersion, 8);
    expect((await db.select(db.outlets).getSingle()).id, 'outlet-1');
    expect(await db.select(db.paymentHandoverCorrections).get(), isEmpty);
  });

  test('owner can create tanks and accountant can record exact-mm dips', () async {
    final tanks = TankRepository(db, ownerAuth, clock: () => start);
    await tanks.createTank(
      actor: owner,
      id: 'tank-1',
      tankNumber: 1,
      productId: 'product_regular_petrol',
      capacityMilliLitres: 20000000,
    );
    await tanks.createTank(
      actor: owner,
      id: 'tank-2',
      tankNumber: 2,
      productId: 'product_diesel',
      capacityMilliLitres: 20000000,
    );
    await CalibrationRepository(db, ownerAuth, clock: () => start)
        .publishCalibration(
          actor: owner,
          tankId: 'tank-1',
          minimumWholeMillimetre: 100,
          maximumWholeMillimetre: 110,
          perMillimetreMilliLitres: 1000,
          chartValuesMilliLitres: {105: 5000000},
          chartReference: 'chart-regular.pdf',
        );
    final dips = DipReadingRepository(db, accountantAuth, clock: () => start);
    await expectLater(
      dips.recordDailyDip(
        actor: operator,
        tankId: 'tank-1',
        measurementTenthsMillimetre: 1056,
        submissionId: 'dip-denied',
      ),
      throwsStateError,
    );
    final saved = await dips.recordDailyDip(
      actor: accountant,
      tankId: 'tank-1',
      measurementTenthsMillimetre: 1056,
      submissionId: 'dip-1',
    );
    expect(saved.calculatedMilliLitres, 5006000);
    expect(saved.decimalDigit, 6);
    await expectLater(
      dips.recordDailyDip(
        actor: accountant,
        tankId: 'tank-1',
        measurementTenthsMillimetre: 1060,
        submissionId: 'dip-missing-chart',
      ),
      throwsA(isA<FormatException>()),
    );
  });

  test('handover correction preserves original sales and records actor', () async {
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
    final handovers = PaymentHandoverRepository(
      db,
      accountantAuth,
      clock: () => start,
    );
    final original = await handovers.recordHandover(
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
    expect(original.totalSalesPaise, 100000);
    final dutyLess = await DutyLessRepository(
      db,
      accountantAuth,
    ).listOutletEntries('outlet-1');
    expect(dutyLess, hasLength(1));
    expect(dutyLess.single.amountPaise, 5000);
    expect(dutyLess.single.status, 'PENDING');
    await expectLater(
      handovers.correctHandover(
        actor: accountant,
        handoverId: original.id,
        cashCollectedPaise: 70000,
        upiPaise: 20000,
        cardPaise: 10000,
        otherNonCashPaise: 0,
        actualCashHandedOverPaise: 70000,
        reason: '',
      ),
      throwsArgumentError,
    );
    final correction = await PaymentHandoverRepository(
      db,
      ownerAuth,
      clock: () => start,
    ).correctHandover(
      actor: owner,
      handoverId: original.id,
      cashCollectedPaise: 70000,
      upiPaise: 20000,
      cardPaise: 10000,
      otherNonCashPaise: 0,
      actualCashHandedOverPaise: 70000,
      reason: 'Recount confirmed full cash',
    );
    expect(correction.actorAccountId, owner.accountId);
    expect(correction.previousActualCashHandedOverPaise, 65000);
    expect(correction.replacementActualCashHandedOverPaise, 70000);
    final unchanged = await (db.select(
      db.paymentHandovers,
    )..where((h) => h.id.equals(original.id))).getSingle();
    expect(unchanged.actualCashHandedOverPaise, 65000);
    expect(unchanged.totalSalesPaise, 100000);
    final reading = await db.select(db.nozzleReadings).getSingle();
    expect(reading.salesAmountPaise, 100000);
    final after = await DutyLessRepository(
      db,
      ownerAuth,
    ).listOutletEntries('outlet-1');
    expect(after.first.status, 'ADJUSTED');
  });

  test('salary history is employee-wise and does not rewrite prior months', () async {
    final employees = EmployeeRepository(db, ownerAuth, clock: () => start);
    await employees.createEmployee(
      actor: owner,
      id: 'emp-1',
      outletId: 'outlet-1',
      displayName: 'Attendant',
    );
    final salary = SalaryRepository(db, ownerAuth, clock: () => start);
    final first = await salary.recordSalary(
      actor: owner,
      employeeId: 'emp-1',
      periodYear: 2026,
      periodMonth: 11,
      grossSalaryPaise: 1500000,
    );
    await salary.recordSalary(
      actor: owner,
      employeeId: 'emp-1',
      periodYear: 2026,
      periodMonth: 12,
      grossSalaryPaise: 1600000,
    );
    await salary.addDeduction(
      actor: owner,
      salaryEntryId: first.id,
      amountPaise: 10000,
      reason: 'Uniform recovery',
    );
    final history = await salary.listEmployeeSalaries('emp-1');
    expect(history, hasLength(2));
    expect(
      history.firstWhere((entry) => entry.periodMonth == 11).grossSalaryPaise,
      1500000,
    );
    await expectLater(
      salary.recordSalary(
        actor: accountant,
        employeeId: 'emp-1',
        periodYear: 2026,
        periodMonth: 10,
        grossSalaryPaise: 100,
      ),
      throwsStateError,
    );
  });

  test('dashboard keeps Regular, Power and Diesel separate and uses today', () async {
    await addVerifiedNozzle(
      id: 'ms-2',
      fuel: 'MS',
      productId: 'product_power_petrol',
    );
    final shifts = ShiftRepository(db, authentication: ownerAuth);
    await shifts.createShiftWithNozzles(
      actor: owner,
      id: 'shift-today',
      outletId: 'outlet-1',
      operatorAccountId: operator.accountId,
      startedAt: start,
      nozzleIds: const ['ms-1', 'ms-2', 'hsd-1'],
    );
    final readings = NozzleReadingRepository(db, authentication: accountantAuth);
    await readings.saveProductAwareNozzleReading(
      actor: accountant,
      id: 'r-reg',
      shiftId: 'shift-today',
      nozzleId: 'ms-1',
      openingMilliLitres: 0,
      closingMilliLitres: 10000,
      ordinaryTestingDispensedMilliLitres: 0,
      ordinaryTestingReturnedMilliLitres: 0,
      densityTestingDispensedMilliLitres: 0,
      densityTestingReturnedMilliLitres: 0,
      recordedAt: start,
    );
    await readings.saveProductAwareNozzleReading(
      actor: accountant,
      id: 'r-power',
      shiftId: 'shift-today',
      nozzleId: 'ms-2',
      openingMilliLitres: 0,
      closingMilliLitres: 5000,
      ordinaryTestingDispensedMilliLitres: 0,
      ordinaryTestingReturnedMilliLitres: 0,
      densityTestingDispensedMilliLitres: 0,
      densityTestingReturnedMilliLitres: 0,
      recordedAt: start,
    );
    await readings.saveProductAwareNozzleReading(
      actor: accountant,
      id: 'r-hsd',
      shiftId: 'shift-today',
      nozzleId: 'hsd-1',
      openingMilliLitres: 0,
      closingMilliLitres: 8000,
      ordinaryTestingDispensedMilliLitres: 0,
      ordinaryTestingReturnedMilliLitres: 0,
      densityTestingDispensedMilliLitres: 0,
      densityTestingReturnedMilliLitres: 0,
      recordedAt: start,
    );
    final snapshot = await DashboardSalesRepository(
      db,
      authentication: ownerAuth,
      clock: () => start,
    ).loadOwnerDashboard('outlet-1');
    expect(snapshot.todaySalesPaise, 100000 + 55000 + 72000);
    expect(
      snapshot.todayProducts
          .firstWhere((p) => p.productId == 'product_regular_petrol')
          .netMilliLitres,
      10000,
    );
    expect(
      snapshot.todayProducts
          .firstWhere((p) => p.productId == 'product_power_petrol')
          .netMilliLitres,
      5000,
    );
    expect(
      snapshot.todayProducts
          .firstWhere((p) => p.productId == 'product_diesel')
          .netMilliLitres,
      8000,
    );
    expect(
      snapshot.stock.every((product) => product.actualMilliLitres == null),
      isTrue,
    );
  });

  test('stock reconciliation does not invent missing dips', () async {
    final tanks = TankRepository(db, ownerAuth, clock: () => start);
    await tanks.createTank(
      actor: owner,
      id: 'tank-d',
      tankNumber: 1,
      productId: 'product_diesel',
      capacityMilliLitres: 20000000,
    );
    final stock = StockRepository(db, ownerAuth, clock: () => start);
    final current = await stock.currentStock('outlet-1');
    expect(
      current.firstWhere((p) => p.productId == 'product_diesel').missingDip,
      isTrue,
    );
    final variance = await stock.previewVariance(
      outletId: 'outlet-1',
      asOf: start,
    );
    expect(
      variance.firstWhere((p) => p.productId == 'product_diesel').incomplete,
      isTrue,
    );
    await stock.recordAdjustment(
      actor: owner,
      tankId: 'tank-d',
      quantityMilliLitres: -1000,
      reason: 'Authorized evaporation adjustment',
    );
    expect(await db.select(db.stockAdjustments).get(), hasLength(1));
  });

  test('reports use persisted data and role permissions stay enforced', () async {
    final report = await ReportRepository(
      db,
      ownerAuth,
      clock: () => start,
    ).buildReport(actor: owner, reportType: 'product');
    expect(report, contains('Regular Petrol'));
    expect(report, contains('Power/Speed Petrol'));
    expect(report, contains('Diesel'));
    await expectLater(
      ReportRepository(db, operatorAuth).buildReport(
        actor: operator,
        reportType: 'daily',
      ),
      throwsStateError,
    );
    expect(
      AppRolePermissions.allows(AppRole.manager, AppPermission.manageSalary),
      isTrue,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.manager,
        AppPermission.manageManagerAccounts,
      ),
      isFalse,
    );
    expect(
      AppRolePermissions.allows(AppRole.accountant, AppPermission.manageStock),
      isFalse,
    );
    final analytics = await AnalyticsRepository(
      db,
      ownerAuth,
      clock: () => start,
    ).load(actor: owner, period: 'daily');
    expect(analytics, isNotEmpty);
  });
}
