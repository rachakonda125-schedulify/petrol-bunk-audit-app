import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

// --------------------------------------------------
// OUTLETS
// --------------------------------------------------

class Outlets extends Table {
  TextColumn get id => text()();
  TextColumn get ownerName => text()();
  TextColumn get name => text()();
  TextColumn get dealerCode => text()();
  TextColumn get oilCompany => text()();
  TextColumn get address => text()();
  TextColumn get city => text()();
  TextColumn get state => text()();
  TextColumn get pinCode => text()();
  IntColumn get businessDayStartMinutes =>
      integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// Commercial products are distinct from the broader MS/HSD fuel categories.
// These fixed catalog rows are shared; prices and tanks are outlet-specific.
class Products extends Table {
  TextColumn get id => text()();
  TextColumn get code => text()();
  TextColumn get displayName => text()();
  TextColumn get fuelCategory => text().customConstraint(
    "NOT NULL CHECK (fuel_category IN ('MS', 'HSD'))",
  )();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {code},
    {id, fuelCategory},
  ];
}

// --------------------------------------------------
// DISPENSER MACHINES
// --------------------------------------------------

class Pumps extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  IntColumn get pumpNumber => integer()();
  TextColumn get installationLabel => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// --------------------------------------------------
// PUMP FACES
// --------------------------------------------------

class PumpFaces extends Table {
  TextColumn get id => text()();
  TextColumn get pumpId => text().references(Pumps, #id)();
  TextColumn get faceName => text()();
  IntColumn get faceOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

// --------------------------------------------------
// NOZZLES
// --------------------------------------------------

@TableIndex(
  name: 'nozzles_product_lookup_idx',
  columns: {#outletId, #productId},
)
class Nozzles extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get pumpId => text().references(Pumps, #id)();
  TextColumn get nozzleNumber => text()();
  TextColumn get fuelType => text()();
  TextColumn get faceId => text().nullable().references(PumpFaces, #id)();
  IntColumn get positionNumber => integer().withDefault(const Constant(1))();
  TextColumn get physicallyVerifiedFuelType => text().nullable()();
  @ReferenceName('currentProductNozzles')
  TextColumn get productId => text().nullable().references(Products, #id)();
  @ReferenceName('verifiedProductNozzles')
  TextColumn get physicallyVerifiedProductId =>
      text().nullable().references(Products, #id)();
  BoolColumn get isVerified => boolean().withDefault(const Constant(false))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (product_id, fuel_type) REFERENCES products (id, fuel_category)',
    'FOREIGN KEY (physically_verified_product_id, physically_verified_fuel_type) REFERENCES products (id, fuel_category)',
  ];
}

// --------------------------------------------------
// SHIFTS
// One shift belongs to one outlet and one employee.
// Actual timestamps support variable shift lengths
// and shifts that cross midnight.
// --------------------------------------------------

class Shifts extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get operatorAccountId => text().nullable()();
  TextColumn get employeeName => text()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();

  // OPEN, CLOSED
  TextColumn get status => text().withDefault(const Constant('OPEN'))();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (operator_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

// --------------------------------------------------
// SHIFT NOZZLE ASSIGNMENTS
// Manager selects which nozzles belong to each shift.
// Assignment is retained as historical information.
// --------------------------------------------------

class ShiftNozzleAssignments extends Table {
  TextColumn get id => text()();
  TextColumn get shiftId => text().references(Shifts, #id)();
  TextColumn get nozzleId => text().references(Nozzles, #id)();
  TextColumn get employeeId => text().nullable()();
  DateTimeColumn get assignedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {shiftId, nozzleId},
  ];
}

class Employees extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get displayName => text()();
  TextColumn get mobileNumber => text().nullable()();
  TextColumn get accountId => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get deactivatedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {id, outletId},
    {accountId},
  ];

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

class ShiftEmployees extends Table {
  TextColumn get id => text()();
  TextColumn get shiftId => text().references(Shifts, #id)();
  TextColumn get employeeId => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  IntColumn get slot =>
      integer().customConstraint('NOT NULL CHECK (slot IN (1, 2))')();
  DateTimeColumn get assignedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {shiftId, employeeId},
    {shiftId, slot},
  ];

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (employee_id, outlet_id) REFERENCES employees (id, outlet_id)',
  ];
}

class EmployeeAuditEvents extends Table {
  TextColumn get id => text()();
  TextColumn get employeeId => text().references(Employees, #id)();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get actorAccountId => text()();
  TextColumn get actorRole => text().customConstraint(
    "NOT NULL CHECK (actor_role IN ('owner', 'manager'))",
  )();
  TextColumn get eventType => text().customConstraint(
    "NOT NULL CHECK (event_type IN ('EMPLOYEE_CREATED', 'EMPLOYEE_DEACTIVATED', 'EMPLOYEE_LINKED_ACCOUNT'))",
  )();
  TextColumn get details => text().nullable()();
  DateTimeColumn get occurredAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (actor_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

// --------------------------------------------------
// NOZZLE READINGS
// Existing historical columns are preserved.
// New readings link to a shift.
// Old readings retain a null shiftId.
// All volume values use milli-litres.
// All monetary values use paise.
// --------------------------------------------------

class NozzleReadings extends Table {
  TextColumn get id => text()();

  TextColumn get outletId => text().references(Outlets, #id)();

  TextColumn get nozzleId => text().references(Nozzles, #id)();

  TextColumn get shiftId => text().nullable().references(Shifts, #id)();
  TextColumn get productId => text().nullable().references(Products, #id)();
  TextColumn get recordedByAccountId => text().nullable()();
  TextColumn get responsibleEmployeeId => text().nullable()();

  IntColumn get openingMilliLitres => integer()();
  IntColumn get closingMilliLitres => integer()();

  IntColumn get ordinaryTestingDispensedMilliLitres => integer()();

  IntColumn get ordinaryTestingReturnedMilliLitres => integer()();

  IntColumn get densityTestingDispensedMilliLitres => integer()();

  IntColumn get densityTestingReturnedMilliLitres => integer()();

  IntColumn get fuelPricePaisePerLitre => integer()();
  IntColumn get netSalesMilliLitres => integer()();
  IntColumn get salesAmountPaise => integer()();

  DateTimeColumn get recordedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {shiftId, nozzleId},
  ];

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (recorded_by_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

class ShiftOperatorMappingEvents extends Table {
  TextColumn get id => text()();
  TextColumn get shiftId => text().references(Shifts, #id)();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get previousOperatorAccountId => text().nullable()();
  TextColumn get operatorAccountId => text()();
  TextColumn get actorAccountId => text()();
  TextColumn get actorRole => text().customConstraint(
    "NOT NULL CHECK (actor_role IN ('owner', 'manager'))",
  )();
  TextColumn get reason =>
      text().customConstraint("NOT NULL CHECK (length(trim(reason)) > 0)")();
  DateTimeColumn get occurredAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (previous_operator_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
    'FOREIGN KEY (operator_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
    'FOREIGN KEY (actor_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

// --------------------------------------------------
// AUTHENTICATED ACCOUNTS
// Credentials are salted PBKDF2 hashes; plaintext secrets are never stored.
// --------------------------------------------------

class Accounts extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().nullable().references(Outlets, #id)();
  TextColumn get displayName => text()();
  TextColumn get mobileNumber => text()();
  TextColumn get email => text().nullable()();
  TextColumn get role => text()();
  TextColumn get credentialHash => text()();
  TextColumn get credentialSalt => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get failedLoginAttempts =>
      integer().withDefault(const Constant(0))();
  DateTimeColumn get lockedUntil => dateTime().nullable()();
  TextColumn get createdByAccountId => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get deactivatedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {mobileNumber},
    {id, outletId},
  ];
}

class AccountAuditEvents extends Table {
  TextColumn get id => text()();
  TextColumn get accountId => text().references(Accounts, #id)();
  @ReferenceName('actorAccount')
  TextColumn get actorAccountId => text().references(Accounts, #id)();
  TextColumn get eventType => text()();
  DateTimeColumn get occurredAt => dateTime()();
  TextColumn get details => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@TableIndex(
  name: 'product_prices_history_idx',
  columns: {#outletId, #productId, #effectiveAt},
)
class ProductPrices extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get productId => text().references(Products, #id)();
  IntColumn get pricePaisePerLitre => integer().customConstraint(
    'NOT NULL CHECK (price_paise_per_litre > 0)',
  )();
  DateTimeColumn get effectiveAt => dateTime()();
  TextColumn get actorAccountId => text().references(Accounts, #id)();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {outletId, productId, effectiveAt},
  ];

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (actor_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

class Tanks extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  IntColumn get tankNumber => integer()();
  TextColumn get productId => text().references(Products, #id)();
  TextColumn get productCategory => text()();
  IntColumn get capacityMilliLitres => integer().customConstraint(
    'NOT NULL CHECK (capacity_milli_litres > 0)',
  )();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get createdByAccountId => text().references(Accounts, #id)();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {outletId, tankNumber},
    {id, productId},
  ];

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (product_id, product_category) REFERENCES products (id, fuel_category)',
  ];
}

@TableIndex(
  name: 'calibrations_tank_history_idx',
  columns: {#tankId, #versionNumber},
)
class CalibrationVersions extends Table {
  TextColumn get id => text()();
  TextColumn get tankId => text().references(Tanks, #id)();
  IntColumn get versionNumber => integer()();
  IntColumn get minimumWholeMillimetre => integer().customConstraint(
    'NOT NULL CHECK (minimum_whole_millimetre >= 0)',
  )();
  IntColumn get maximumWholeMillimetre => integer().customConstraint(
    'NOT NULL CHECK (maximum_whole_millimetre >= minimum_whole_millimetre)',
  )();
  IntColumn get perMillimetreMilliLitres => integer().customConstraint(
    'NOT NULL CHECK (per_millimetre_milli_litres >= 0)',
  )();
  TextColumn get chartReference => text().nullable()();
  TextColumn get createdByAccountId => text().references(Accounts, #id)();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {tankId, versionNumber},
    {id, tankId},
  ];

  @override
  List<String> get customConstraints => ['CHECK (version_number > 0)'];
}

class CalibrationPoints extends Table {
  TextColumn get calibrationVersionId =>
      text().references(CalibrationVersions, #id)();
  IntColumn get wholeMillimetre =>
      integer().customConstraint('NOT NULL CHECK (whole_millimetre >= 0)')();
  IntColumn get chartValueMilliLitres => integer().customConstraint(
    'NOT NULL CHECK (chart_value_milli_litres >= 0)',
  )();

  @override
  Set<Column> get primaryKey => {calibrationVersionId, wholeMillimetre};

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (calibration_version_id) REFERENCES calibration_versions (id)',
  ];
}

class CurrentTankCalibrations extends Table {
  TextColumn get tankId => text().references(Tanks, #id)();
  TextColumn get calibrationVersionId => text()();
  TextColumn get publishedByAccountId => text().references(Accounts, #id)();
  DateTimeColumn get publishedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {tankId};

  @override
  List<String> get customConstraints => [
    'UNIQUE (calibration_version_id)',
    'FOREIGN KEY (calibration_version_id, tank_id) REFERENCES calibration_versions (id, tank_id)',
  ];
}

@TableIndex(
  name: 'dip_readings_tank_history_idx',
  columns: {#tankId, #recordedAt},
)
class DipReadings extends Table {
  TextColumn get id => text()();
  TextColumn get tankId => text().references(Tanks, #id)();
  IntColumn get measurementTenthsMillimetre => integer().customConstraint(
    'NOT NULL CHECK (measurement_tenths_millimetre >= 0)',
  )();
  IntColumn get calculatedMilliLitres => integer().customConstraint(
    'NOT NULL CHECK (calculated_milli_litres >= 0)',
  )();
  IntColumn get capacityAtReadingMilliLitres => integer().customConstraint(
    'NOT NULL CHECK (capacity_at_reading_milli_litres > 0 AND calculated_milli_litres <= capacity_at_reading_milli_litres)',
  )();
  TextColumn get calibrationVersionId => text()();
  IntColumn get chartValueAtReadingMilliLitres => integer().customConstraint(
    'NOT NULL CHECK (chart_value_at_reading_milli_litres >= 0)',
  )();
  IntColumn get perMillimetreAtReadingMilliLitres => integer().customConstraint(
    'NOT NULL CHECK (per_millimetre_at_reading_milli_litres >= 0)',
  )();
  IntColumn get decimalDigitAtReading => integer().customConstraint(
    'NOT NULL CHECK (decimal_digit_at_reading BETWEEN 0 AND 9)',
  )();
  TextColumn get actorAccountId => text().references(Accounts, #id)();
  DateTimeColumn get recordedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'UNIQUE (id, tank_id)',
    'FOREIGN KEY (calibration_version_id, tank_id) REFERENCES calibration_versions (id, tank_id)',
  ];
}

@TableIndex(
  name: 'dip_corrections_history_idx',
  columns: {#dipReadingId, #revisionNumber},
)
class DipReadingCorrections extends Table {
  TextColumn get id => text()();
  TextColumn get dipReadingId => text()();
  TextColumn get tankId => text()();
  IntColumn get revisionNumber =>
      integer().customConstraint('NOT NULL CHECK (revision_number > 0)')();
  IntColumn get previousMeasurementTenthsMillimetre =>
      integer().customConstraint(
        'NOT NULL CHECK (previous_measurement_tenths_millimetre >= 0)',
      )();
  IntColumn get previousCalculatedMilliLitres => integer().customConstraint(
    'NOT NULL CHECK (previous_calculated_milli_litres >= 0)',
  )();
  IntColumn get replacementMeasurementTenthsMillimetre =>
      integer().customConstraint(
        'NOT NULL CHECK (replacement_measurement_tenths_millimetre >= 0)',
      )();
  IntColumn get replacementCalculatedMilliLitres => integer().customConstraint(
    'NOT NULL CHECK (replacement_calculated_milli_litres >= 0)',
  )();
  IntColumn get capacityAtCorrectionMilliLitres => integer().customConstraint(
    'NOT NULL CHECK (capacity_at_correction_milli_litres > 0 AND replacement_calculated_milli_litres <= capacity_at_correction_milli_litres)',
  )();
  IntColumn get chartValueAtCorrectionMilliLitres => integer().customConstraint(
    'NOT NULL CHECK (chart_value_at_correction_milli_litres >= 0)',
  )();
  IntColumn get perMillimetreAtCorrectionMilliLitres =>
      integer().customConstraint(
        'NOT NULL CHECK (per_millimetre_at_correction_milli_litres >= 0)',
      )();
  IntColumn get decimalDigitAtCorrection => integer().customConstraint(
    'NOT NULL CHECK (decimal_digit_at_correction BETWEEN 0 AND 9)',
  )();
  TextColumn get calibrationVersionId => text()();
  TextColumn get actorAccountId => text().references(Accounts, #id)();
  DateTimeColumn get correctedAt => dateTime()();
  TextColumn get reason =>
      text().customConstraint('NOT NULL CHECK (length(trim(reason)) > 0)')();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {dipReadingId, revisionNumber},
  ];

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (dip_reading_id, tank_id) REFERENCES dip_readings (id, tank_id)',
    'FOREIGN KEY (calibration_version_id, tank_id) REFERENCES calibration_versions (id, tank_id)',
  ];
}

class TankAuditEvents extends Table {
  TextColumn get id => text()();
  TextColumn get tankId => text().references(Tanks, #id)();
  TextColumn get actorAccountId => text().references(Accounts, #id)();
  TextColumn get eventType => text().customConstraint(
    "NOT NULL CHECK (event_type IN ('TANK_CREATED', 'TANK_UPDATED', 'TANK_DEACTIVATED'))",
  )();
  TextColumn get details => text().nullable()();
  DateTimeColumn get occurredAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class NozzleProductMappingEvents extends Table {
  TextColumn get id => text()();
  TextColumn get nozzleId => text().references(Nozzles, #id)();
  @ReferenceName('previousMappingProduct')
  TextColumn get previousProductId =>
      text().nullable().references(Products, #id)();
  @ReferenceName('newMappingProduct')
  TextColumn get productId => text().references(Products, #id)();
  TextColumn get actorAccountId =>
      text().nullable().references(Accounts, #id)();
  TextColumn get reason => text().nullable()();
  TextColumn get actorRole => text().nullable().customConstraint(
    "CHECK (actor_role IS NULL OR actor_role = 'OWNER')",
  )();
  TextColumn get eventSource => text().customConstraint(
    "NOT NULL CHECK (event_source IN ('SCHEMA_MIGRATION', 'OWNER_INITIAL_CLASSIFICATION', 'OWNER_CORRECTION'))",
  )();
  DateTimeColumn get occurredAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    "CHECK ((event_source = 'SCHEMA_MIGRATION' AND actor_account_id IS NULL AND actor_role IS NULL) OR (event_source = 'OWNER_INITIAL_CLASSIFICATION' AND actor_account_id IS NOT NULL AND actor_role = 'OWNER' AND previous_product_id IS NULL) OR (event_source = 'OWNER_CORRECTION' AND actor_account_id IS NOT NULL AND actor_role = 'OWNER' AND previous_product_id IS NOT NULL AND reason IS NOT NULL AND length(trim(reason)) > 0))",
  ];
}

class PaymentHandovers extends Table {
  TextColumn get id => text()();
  TextColumn get shiftId => text().references(Shifts, #id)();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get recordedByAccountId => text()();
  TextColumn get responsibleEmployeeId => text().nullable()();
  IntColumn get cashCollectedPaise =>
      integer().customConstraint('NOT NULL CHECK (cash_collected_paise >= 0)')();
  IntColumn get upiPaise =>
      integer().customConstraint('NOT NULL CHECK (upi_paise >= 0)')();
  IntColumn get cardPaise =>
      integer().customConstraint('NOT NULL CHECK (card_paise >= 0)')();
  IntColumn get otherNonCashPaise => integer().customConstraint(
    'NOT NULL CHECK (other_non_cash_paise >= 0)',
  )();
  IntColumn get actualCashHandedOverPaise => integer().customConstraint(
    'NOT NULL CHECK (actual_cash_handed_over_paise >= 0)',
  )();
  IntColumn get totalSalesPaise =>
      integer().customConstraint('NOT NULL CHECK (total_sales_paise >= 0)')();
  IntColumn get expectedCashPaise => integer()();
  IntColumn get cashDifferencePaise => integer()();
  TextColumn get explanation => text().nullable()();
  DateTimeColumn get recordedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {shiftId},
  ];

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (recorded_by_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
    'FOREIGN KEY (responsible_employee_id, outlet_id) REFERENCES employees (id, outlet_id)',
  ];
}

class PaymentHandoverAuditEvents extends Table {
  TextColumn get id => text()();
  TextColumn get handoverId => text().references(PaymentHandovers, #id)();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get actorAccountId => text()();
  TextColumn get actorRole => text()();
  TextColumn get eventType => text().customConstraint(
    "NOT NULL CHECK (event_type IN ('HANDOVER_RECORDED', 'HANDOVER_CORRECTED'))",
  )();
  TextColumn get details => text().nullable()();
  DateTimeColumn get occurredAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (actor_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

class PaymentHandoverCorrections extends Table {
  TextColumn get id => text()();
  TextColumn get handoverId => text().references(PaymentHandovers, #id)();
  TextColumn get outletId => text().references(Outlets, #id)();
  IntColumn get revisionNumber =>
      integer().customConstraint('NOT NULL CHECK (revision_number > 0)')();
  IntColumn get previousCashCollectedPaise => integer()();
  IntColumn get previousUpiPaise => integer()();
  IntColumn get previousCardPaise => integer()();
  IntColumn get previousOtherNonCashPaise => integer()();
  IntColumn get previousActualCashHandedOverPaise => integer()();
  IntColumn get previousExpectedCashPaise => integer()();
  IntColumn get previousCashDifferencePaise => integer()();
  IntColumn get replacementCashCollectedPaise => integer()();
  IntColumn get replacementUpiPaise => integer()();
  IntColumn get replacementCardPaise => integer()();
  IntColumn get replacementOtherNonCashPaise => integer()();
  IntColumn get replacementActualCashHandedOverPaise => integer()();
  IntColumn get replacementExpectedCashPaise => integer()();
  IntColumn get replacementCashDifferencePaise => integer()();
  TextColumn get reason =>
      text().customConstraint('NOT NULL CHECK (length(trim(reason)) > 0)')();
  TextColumn get actorAccountId => text()();
  TextColumn get actorRole => text()();
  DateTimeColumn get correctedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {handoverId, revisionNumber},
  ];

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (actor_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

class DutyLessEntries extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get employeeId => text()();
  TextColumn get handoverId => text().references(PaymentHandovers, #id)();
  TextColumn get correctionId => text().nullable()();
  IntColumn get amountPaise =>
      integer().customConstraint('NOT NULL CHECK (amount_paise > 0)')();
  TextColumn get status => text().customConstraint(
    "NOT NULL CHECK (status IN ('PENDING', 'RECOVERED', 'WAIVED', 'ADJUSTED'))",
  )();
  TextColumn get reason => text().nullable()();
  TextColumn get actorAccountId => text()();
  DateTimeColumn get recordedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (employee_id, outlet_id) REFERENCES employees (id, outlet_id)',
    'FOREIGN KEY (actor_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

class DutyLessAuditEvents extends Table {
  TextColumn get id => text()();
  TextColumn get dutyLessEntryId => text().references(DutyLessEntries, #id)();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get previousStatus => text().nullable()();
  TextColumn get newStatus => text()();
  IntColumn get amountPaise => integer()();
  TextColumn get reason =>
      text().customConstraint('NOT NULL CHECK (length(trim(reason)) > 0)')();
  TextColumn get actorAccountId => text()();
  TextColumn get actorRole => text()();
  DateTimeColumn get occurredAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (actor_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

class EmployeeSalaryEntries extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get employeeId => text()();
  IntColumn get periodYear => integer()();
  IntColumn get periodMonth =>
      integer().customConstraint('NOT NULL CHECK (period_month BETWEEN 1 AND 12)')();
  IntColumn get grossSalaryPaise =>
      integer().customConstraint('NOT NULL CHECK (gross_salary_paise >= 0)')();
  TextColumn get paymentStatus => text().customConstraint(
    "NOT NULL CHECK (payment_status IN ('PENDING', 'PAID'))",
  )();
  DateTimeColumn get paidAt => dateTime().nullable()();
  TextColumn get actorAccountId => text()();
  DateTimeColumn get recordedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {employeeId, periodYear, periodMonth},
  ];

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (employee_id, outlet_id) REFERENCES employees (id, outlet_id)',
    'FOREIGN KEY (actor_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

class EmployeeSalaryDeductions extends Table {
  TextColumn get id => text()();
  TextColumn get salaryEntryId => text().references(EmployeeSalaryEntries, #id)();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get employeeId => text()();
  TextColumn get dutyLessEntryId => text().nullable()();
  IntColumn get amountPaise =>
      integer().customConstraint('NOT NULL CHECK (amount_paise > 0)')();
  TextColumn get reason =>
      text().customConstraint('NOT NULL CHECK (length(trim(reason)) > 0)')();
  TextColumn get actorAccountId => text()();
  DateTimeColumn get recordedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (employee_id, outlet_id) REFERENCES employees (id, outlet_id)',
    'FOREIGN KEY (actor_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

class TankReceipts extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get tankId => text().references(Tanks, #id)();
  TextColumn get productId => text().references(Products, #id)();
  IntColumn get quantityMilliLitres => integer().customConstraint(
    'NOT NULL CHECK (quantity_milli_litres > 0)',
  )();
  TextColumn get actorAccountId => text()();
  DateTimeColumn get receivedAt => dateTime()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (actor_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

class StockAdjustments extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get tankId => text().references(Tanks, #id)();
  TextColumn get productId => text().references(Products, #id)();
  IntColumn get quantityMilliLitres => integer()();
  TextColumn get reason =>
      text().customConstraint('NOT NULL CHECK (length(trim(reason)) > 0)')();
  TextColumn get actorAccountId => text()();
  DateTimeColumn get adjustedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (actor_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

class StockReconciliations extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get productId => text().references(Products, #id)();
  DateTimeColumn get businessDate => dateTime()();
  IntColumn get openingMilliLitres => integer()();
  IntColumn get receiptsMilliLitres => integer()();
  IntColumn get salesMilliLitres => integer()();
  IntColumn get adjustmentsMilliLitres => integer()();
  IntColumn get expectedClosingMilliLitres => integer()();
  IntColumn get actualClosingMilliLitres => integer().nullable()();
  IntColumn get differenceMilliLitres => integer().nullable()();
  TextColumn get actorAccountId => text()();
  DateTimeColumn get recordedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (actor_account_id, outlet_id) REFERENCES accounts (id, outlet_id)',
  ];
}

class SubscriptionPlans extends Table {
  TextColumn get id => text()();
  TextColumn get code => text()();
  TextColumn get displayName => text()();
  IntColumn get durationDays => integer()();
  IntColumn get pricePaise =>
      integer().customConstraint('NOT NULL CHECK (price_paise > 0)')();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {code},
  ];
}

class OutletSubscriptions extends Table {
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get status => text().customConstraint(
    "NOT NULL CHECK (status IN ('TRIAL', 'ACTIVE', 'READ_ONLY', 'SUSPENDED'))",
  )();
  TextColumn get planId => text().nullable().references(SubscriptionPlans, #id)();
  DateTimeColumn get trialStartedAt => dateTime()();
  DateTimeColumn get trialEndsAt => dateTime()();
  DateTimeColumn get currentPeriodEndsAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {outletId};
}

class SubscriptionReminderEvents extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  IntColumn get trialDay => integer()();
  DateTimeColumn get sentAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {outletId, trialDay},
  ];
}

class GstConfigurations extends Table {
  TextColumn get id => text()();
  IntColumn get rateBasisPoints => integer().nullable()();
  TextColumn get classification => text().nullable()();
  TextColumn get confirmationStatus => text().customConstraint(
    "NOT NULL CHECK (confirmation_status IN ('PENDING_CA', 'CONFIRMED'))",
  )();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class PaymentOrders extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get planId => text().references(SubscriptionPlans, #id)();
  IntColumn get amountPaise => integer()();
  TextColumn get currency => text().withDefault(const Constant('INR'))();
  TextColumn get status => text().customConstraint(
    "NOT NULL CHECK (status IN ('CREATED', 'PAID', 'FAILED', 'RECONCILED'))",
  )();
  TextColumn get razorpayOrderId => text().nullable()();
  TextColumn get idempotencyKey => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {idempotencyKey},
  ];
}

class PaymentTransactions extends Table {
  TextColumn get id => text()();
  TextColumn get orderId => text().references(PaymentOrders, #id)();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get razorpayPaymentId => text()();
  TextColumn get razorpaySignature => text()();
  TextColumn get status => text().customConstraint(
    "NOT NULL CHECK (status IN ('VERIFIED', 'FAILED', 'REPLAY_REJECTED'))",
  )();
  DateTimeColumn get verifiedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {razorpayPaymentId},
  ];
}

class Invoices extends Table {
  TextColumn get id => text()();
  TextColumn get invoiceNumber => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get paymentOrderId => text().references(PaymentOrders, #id)();
  TextColumn get planId => text().references(SubscriptionPlans, #id)();
  IntColumn get taxablePaise => integer()();
  IntColumn get gstPaise => integer()();
  IntColumn get totalPaise => integer()();
  TextColumn get gstStatus => text()();
  TextColumn get paymentReference => text()();
  TextColumn get pdfContents => text()();
  DateTimeColumn get issuedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {invoiceNumber},
    {paymentOrderId},
  ];
}

class AdminAccounts extends Table {
  TextColumn get id => text()();
  TextColumn get displayName => text()();
  TextColumn get email => text()();
  TextColumn get credentialHash => text()();
  TextColumn get credentialSalt => text()();
  TextColumn get role => text().customConstraint(
    "NOT NULL CHECK (role IN ('SUPER_ADMIN', 'ADMIN'))",
  )();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {email},
  ];
}

class AdminAuditEvents extends Table {
  TextColumn get id => text()();
  TextColumn get adminId => text().references(AdminAccounts, #id)();
  TextColumn get targetOutletId => text().nullable()();
  TextColumn get action => text()();
  TextColumn get reason =>
      text().customConstraint('NOT NULL CHECK (length(trim(reason)) > 0)')();
  TextColumn get previousState => text().nullable()();
  TextColumn get newState => text().nullable()();
  DateTimeColumn get occurredAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class OutletControls extends Table {
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get operationalStatus => text().customConstraint(
    "NOT NULL CHECK (operational_status IN ('ACTIVE', 'SUSPENDED', 'FROZEN'))",
  )();
  TextColumn get reason => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {outletId};
}

class BackupLogs extends Table {
  TextColumn get id => text()();
  TextColumn get backupType => text()();
  TextColumn get status => text()();
  TextColumn get checksum => text().nullable()();
  TextColumn get details => text().nullable()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get finishedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class CalibrationEditAuditEvents extends Table {
  TextColumn get id => text()();
  TextColumn get tankId => text()();
  TextColumn get calibrationVersionId => text()();
  TextColumn get fieldName => text()();
  IntColumn get wholeMillimetre => integer().nullable()();
  IntColumn get previousValue => integer()();
  IntColumn get correctedValue => integer()();
  TextColumn get actorAccountId => text().references(Accounts, #id)();
  TextColumn get actorRole => text().customConstraint(
    "NOT NULL CHECK (actor_role IN ('OWNER', 'MANAGER'))",
  )();
  DateTimeColumn get occurredAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    "CHECK (field_name IN ('MINIMUM_WHOLE_MM', 'MAXIMUM_WHOLE_MM', 'PER_MM_MILLI_LITRES', 'CHART_VALUE_MILLI_LITRES'))",
    'FOREIGN KEY (calibration_version_id, tank_id) REFERENCES calibration_versions (id, tank_id)',
  ];
}

// --------------------------------------------------
// DATABASE
// --------------------------------------------------

@DriftDatabase(
  tables: [
    Outlets,
    Products,
    Pumps,
    PumpFaces,
    Nozzles,
    Shifts,
    ShiftNozzleAssignments,
    NozzleReadings,
    Accounts,
    AccountAuditEvents,
    ProductPrices,
    Tanks,
    CalibrationVersions,
    CalibrationPoints,
    CurrentTankCalibrations,
    DipReadings,
    DipReadingCorrections,
    TankAuditEvents,
    NozzleProductMappingEvents,
    CalibrationEditAuditEvents,
    ShiftOperatorMappingEvents,
    Employees,
    ShiftEmployees,
    EmployeeAuditEvents,
    PaymentHandovers,
    PaymentHandoverAuditEvents,
    PaymentHandoverCorrections,
    DutyLessEntries,
    DutyLessAuditEvents,
    EmployeeSalaryEntries,
    EmployeeSalaryDeductions,
    TankReceipts,
    StockAdjustments,
    StockReconciliations,
    SubscriptionPlans,
    OutletSubscriptions,
    SubscriptionReminderEvents,
    GstConfigurations,
    PaymentOrders,
    PaymentTransactions,
    Invoices,
    AdminAccounts,
    AdminAuditEvents,
    OutletControls,
    BackupLogs,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'schedulify_ultra_pro',
              web: DriftWebOptions(
                sqlite3Wasm: Uri.parse('sqlite3.wasm'),
                driftWorker: Uri.parse('drift_worker.js'),
              ),
            ),
      );

  @override
  int get schemaVersion => 9;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _seedProducts(m.database);
      await _installImmutableAuditTriggers(m.database);
      await _installImmutableShiftMappingTriggers(m.database);
      await _installOperatorIdentityTriggers(m.database);
      await _installPhase3Triggers(m.database);
      await _installPhase4Triggers(m.database);
      await _installPhase5Triggers(m.database);
      await _seedSaasCatalog(m.database);
    },
    onUpgrade: (m, from, to) async => m.database.transaction(() async {
      if (from < 2) {
        await m.createTable(pumpFaces);

        await m.addColumn(pumps, pumps.installationLabel);

        await m.addColumn(nozzles, nozzles.faceId);

        await m.addColumn(nozzles, nozzles.positionNumber);

        await m.addColumn(nozzles, nozzles.physicallyVerifiedFuelType);

        await m.addColumn(nozzles, nozzles.isVerified);
      }

      if (from < 3) {
        await m.createTable(shifts);
        await m.createTable(shiftNozzleAssignments);

        await m.addColumn(nozzleReadings, nozzleReadings.shiftId);
      }

      if (from < 4) {
        await m.createTable(accounts);
        await m.createTable(accountAuditEvents);
      }

      if (from < 5) {
        await m.database.customStatement(
          'CREATE UNIQUE INDEX accounts_id_outlet_id_uq ON accounts (id, outlet_id)',
        );
        await m.createTable(products);
        await m.createTable(productPrices);
        await m.createTable(tanks);
        await m.createTable(calibrationVersions);
        await m.createTable(calibrationPoints);
        await m.createTable(currentTankCalibrations);
        await m.createTable(dipReadings);
        await m.createTable(dipReadingCorrections);
        await m.createTable(tankAuditEvents);
        await m.createTable(nozzleProductMappingEvents);
        await m.createTable(calibrationEditAuditEvents);
        await _installImmutableAuditTriggers(m.database);
        await m.addColumn(nozzles, nozzles.productId);
        await m.addColumn(nozzles, nozzles.physicallyVerifiedProductId);
        await m.addColumn(nozzleReadings, nozzleReadings.productId);
        await _seedProducts(m.database);

        await m.database.customStatement(
          "UPDATE nozzles SET product_id = 'product_diesel' "
          "WHERE fuel_type = 'HSD'",
        );
        await m.database.customStatement(
          "UPDATE nozzles SET physically_verified_product_id = 'product_diesel' "
          "WHERE fuel_type = 'HSD' AND physically_verified_fuel_type = 'HSD' "
          'AND is_verified = 1',
        );
        await m.database.customStatement(
          'INSERT INTO nozzle_product_mapping_events '
          '(id, nozzle_id, previous_product_id, product_id, actor_account_id, '
          'event_source, occurred_at) '
          "SELECT 'migration_hsd_' || id, id, NULL, 'product_diesel', NULL, "
          "'SCHEMA_MIGRATION', CAST(strftime('%s', 'now') AS INTEGER) "
          "FROM nozzles WHERE fuel_type = 'HSD'",
        );
        // Legacy MS is deliberately left unclassified. Enforce category
        // compatibility on upgraded databases where ALTER TABLE cannot add
        // the schema's composite foreign keys directly.
        await m.database.customStatement('''
          CREATE TRIGGER nozzles_verified_product_category_insert
          BEFORE INSERT ON nozzles
          WHEN NEW.physically_verified_product_id IS NOT NULL AND NOT EXISTS (
            SELECT 1 FROM products WHERE id = NEW.physically_verified_product_id
              AND fuel_category = NEW.physically_verified_fuel_type
          )
          BEGIN SELECT RAISE(ABORT, 'Verified nozzle product category mismatch'); END
        ''');
        await m.database.customStatement('''
          CREATE TRIGGER nozzles_product_category_insert
          BEFORE INSERT ON nozzles
          WHEN NEW.product_id IS NOT NULL AND NOT EXISTS (
            SELECT 1 FROM products WHERE id = NEW.product_id AND fuel_category = NEW.fuel_type
          )
          BEGIN SELECT RAISE(ABORT, 'Nozzle product category mismatch'); END
        ''');
        await m.database.customStatement('''
          CREATE TRIGGER nozzles_product_category_update
          BEFORE UPDATE OF product_id, fuel_type ON nozzles
          WHEN NEW.product_id IS NOT NULL AND NOT EXISTS (
            SELECT 1 FROM products WHERE id = NEW.product_id AND fuel_category = NEW.fuel_type
          )
          BEGIN SELECT RAISE(ABORT, 'Nozzle product category mismatch'); END
        ''');
        await m.database.customStatement('''
          CREATE TRIGGER nozzles_verified_product_category_update
          BEFORE UPDATE OF physically_verified_product_id, physically_verified_fuel_type ON nozzles
          WHEN NEW.physically_verified_product_id IS NOT NULL AND NOT EXISTS (
            SELECT 1 FROM products WHERE id = NEW.physically_verified_product_id
              AND fuel_category = NEW.physically_verified_fuel_type
          )
          BEGIN SELECT RAISE(ABORT, 'Verified nozzle product category mismatch'); END
        ''');
      }

      if (from < 6) {
        // Rebuild shifts so upgraded databases gain the same composite
        // account/outlet foreign key as newly-created databases. Existing
        // shifts are deliberately copied with a null operator account.
        await m.database.customStatement('PRAGMA defer_foreign_keys = ON');
        await m.database.customStatement('''
          CREATE TABLE shifts_v6 (
            id TEXT NOT NULL PRIMARY KEY,
            outlet_id TEXT NOT NULL REFERENCES outlets(id),
            operator_account_id TEXT,
            employee_name TEXT NOT NULL,
            started_at INTEGER NOT NULL,
            ended_at INTEGER,
            status TEXT NOT NULL DEFAULT 'OPEN',
            created_at INTEGER NOT NULL,
            FOREIGN KEY (operator_account_id, outlet_id)
              REFERENCES accounts (id, outlet_id)
          )
        ''');
        await m.database.customStatement('''
          INSERT INTO shifts_v6 (
            id, outlet_id, operator_account_id, employee_name,
            started_at, ended_at, status, created_at
          )
          SELECT id, outlet_id, NULL, employee_name,
                 started_at, ended_at, status, created_at
          FROM shifts
        ''');
        await m.database.customStatement('DROP TABLE shifts');
        await m.database.customStatement(
          'ALTER TABLE shifts_v6 RENAME TO shifts',
        );
        await m.addColumn(nozzleReadings, nozzleReadings.recordedByAccountId);
        await m.createTable(shiftOperatorMappingEvents);
        await m.database.customStatement('''
          CREATE TRIGGER shift_operator_mapping_events_immutable_update
          BEFORE UPDATE ON shift_operator_mapping_events
          BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
        ''');
        await m.database.customStatement('''
          CREATE TRIGGER shift_operator_mapping_events_immutable_delete
          BEFORE DELETE ON shift_operator_mapping_events
          BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
        ''');
        await _installOperatorIdentityTriggers(m.database);
        final violations = await m.database
            .customSelect('PRAGMA foreign_key_check')
            .get();
        if (violations.isNotEmpty) {
          throw StateError(
            'Foreign key check failed after schema v6 migration.',
          );
        }
      }

      if (from < 7) {
        await m.createTable(employees);
        await m.createTable(shiftEmployees);
        await m.createTable(employeeAuditEvents);
        await m.createTable(paymentHandovers);
        await m.createTable(paymentHandoverAuditEvents);
        await m.addColumn(
          shiftNozzleAssignments,
          shiftNozzleAssignments.employeeId,
        );
        await m.addColumn(
          nozzleReadings,
          nozzleReadings.responsibleEmployeeId,
        );
        await m.database.customStatement('''
          INSERT INTO employees (
            id, outlet_id, display_name, mobile_number, account_id,
            is_active, created_at, deactivated_at
          )
          SELECT 'employee_' || id, outlet_id, display_name, mobile_number, id,
                 is_active, created_at, deactivated_at
          FROM accounts
          WHERE role = 'pumpOperator' AND outlet_id IS NOT NULL
        ''');
        await m.database.customStatement('''
          INSERT INTO shift_employees (
            id, shift_id, employee_id, outlet_id, slot, assigned_at
          )
          SELECT 'shift_employee_' || s.id, s.id, 'employee_' || s.operator_account_id,
                 s.outlet_id, 1, s.started_at
          FROM shifts s
          WHERE s.operator_account_id IS NOT NULL
            AND EXISTS (
              SELECT 1 FROM employees e
              WHERE e.id = 'employee_' || s.operator_account_id
            )
        ''');
        await m.database.customStatement(
          'DROP TRIGGER IF EXISTS shifts_require_operator_insert',
        );
        await m.database.customStatement(
          'DROP TRIGGER IF EXISTS nozzle_reading_requires_shift_operator',
        );
        await m.database.customStatement('''
          CREATE TRIGGER shifts_require_operator_insert
          BEFORE INSERT ON shifts
          WHEN NEW.operator_account_id IS NOT NULL AND NOT EXISTS (
            SELECT 1 FROM accounts a WHERE a.id = NEW.operator_account_id
              AND a.outlet_id = NEW.outlet_id AND a.is_active = 1
              AND a.role = 'pumpOperator'
          )
          BEGIN SELECT RAISE(ABORT, 'Shift operator must be an active same-outlet Pump Operator'); END
        ''');
        await m.database.customStatement('''
          CREATE TRIGGER nozzle_reading_requires_shift_operator
          BEFORE INSERT ON nozzle_readings
          WHEN NEW.shift_id IS NOT NULL AND (
            NEW.recorded_by_account_id IS NULL OR NOT EXISTS (
              SELECT 1 FROM shifts s
              JOIN accounts a ON a.id = NEW.recorded_by_account_id
              WHERE s.id = NEW.shift_id AND s.outlet_id = NEW.outlet_id
                AND s.status = 'OPEN' AND s.ended_at IS NULL
                AND a.outlet_id = s.outlet_id AND a.is_active = 1
                AND (
                  (a.role = 'pumpOperator' AND (
                    s.operator_account_id = a.id OR EXISTS (
                      SELECT 1 FROM shift_employees se
                      JOIN employees e ON e.id = se.employee_id
                      WHERE se.shift_id = s.id AND e.account_id = a.id
                        AND e.outlet_id = s.outlet_id AND e.is_active = 1
                    )
                  ))
                  OR a.role = 'accountant'
                )
            )
          )
          BEGIN SELECT RAISE(ABORT, 'Reading actor must be an assigned Pump Operator or Accountant for this open shift'); END
        ''');
        await _installPhase3Triggers(m.database);
        final violations = await m.database
            .customSelect('PRAGMA foreign_key_check')
            .get();
        if (violations.isNotEmpty) {
          throw StateError(
            'Foreign key check failed after schema v7 migration.',
          );
        }
      }

      if (from < 8) {
        await m.addColumn(outlets, outlets.businessDayStartMinutes);
        final calibrationColumns = await m.database
            .customSelect('PRAGMA table_info(calibration_versions)')
            .get();
        final hasChartReference = calibrationColumns.any(
          (row) => row.read<String>('name') == 'chart_reference',
        );
        if (!hasChartReference) {
          await m.addColumn(
            calibrationVersions,
            calibrationVersions.chartReference,
          );
        }
        await m.createTable(paymentHandoverCorrections);
        await m.createTable(dutyLessEntries);
        await m.createTable(dutyLessAuditEvents);
        await m.createTable(employeeSalaryEntries);
        await m.createTable(employeeSalaryDeductions);
        await m.createTable(tankReceipts);
        await m.createTable(stockAdjustments);
        await m.createTable(stockReconciliations);
        await _installPhase4Triggers(m.database);
        final violations = await m.database
            .customSelect('PRAGMA foreign_key_check')
            .get();
        if (violations.isNotEmpty) {
          throw StateError(
            'Foreign key check failed after schema v8 migration.',
          );
        }
      }

      if (from < 9) {
        await m.createTable(subscriptionPlans);
        await m.createTable(outletSubscriptions);
        await m.createTable(subscriptionReminderEvents);
        await m.createTable(gstConfigurations);
        await m.createTable(paymentOrders);
        await m.createTable(paymentTransactions);
        await m.createTable(invoices);
        await m.createTable(adminAccounts);
        await m.createTable(adminAuditEvents);
        await m.createTable(outletControls);
        await m.createTable(backupLogs);
        await _installPhase5Triggers(m.database);
        await _seedSaasCatalog(m.database);
        final violations = await m.database
            .customSelect('PRAGMA foreign_key_check')
            .get();
        if (violations.isNotEmpty) {
          throw StateError(
            'Foreign key check failed after schema v9 migration.',
          );
        }
      }
    }),
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Future<void> _seedProducts(GeneratedDatabase database) async {
    await database.customStatement(
      "INSERT OR IGNORE INTO products (id, code, display_name, fuel_category) VALUES ('product_regular_petrol', 'REGULAR_PETROL', 'Regular Petrol', 'MS')",
    );
    await database.customStatement(
      "INSERT OR IGNORE INTO products (id, code, display_name, fuel_category) VALUES ('product_power_petrol', 'POWER_PETROL', 'Power/Speed Petrol', 'MS')",
    );
    await database.customStatement(
      "INSERT OR IGNORE INTO products (id, code, display_name, fuel_category) VALUES ('product_diesel', 'DIESEL', 'Diesel', 'HSD')",
    );
  }

  Future<void> _installImmutableAuditTriggers(
    GeneratedDatabase database,
  ) async {
    for (final table in [
      'nozzle_readings',
      'product_prices',
      'dip_readings',
      'calibration_edit_audit_events',
      'nozzle_product_mapping_events',
      'dip_reading_corrections',
    ]) {
      await database.customStatement('''
        CREATE TRIGGER ${table}_immutable_update
        BEFORE UPDATE ON $table
        BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
      ''');
      await database.customStatement('''
        CREATE TRIGGER ${table}_immutable_delete
        BEFORE DELETE ON $table
        BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
      ''');
    }
    await database.customStatement('''
      CREATE TRIGGER calibration_edit_actor_scope
      BEFORE INSERT ON calibration_edit_audit_events
      WHEN NOT EXISTS (
        SELECT 1 FROM accounts a
        JOIN tanks t ON t.id = NEW.tank_id
        WHERE a.id = NEW.actor_account_id AND a.outlet_id = t.outlet_id
          AND a.is_active = 1 AND upper(a.role) = NEW.actor_role
      )
      BEGIN SELECT RAISE(ABORT, 'Calibration editor is not authorized for this tank'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER dip_reading_actor_scope
      BEFORE INSERT ON dip_readings
      WHEN NOT EXISTS (
        SELECT 1 FROM accounts a
        JOIN tanks t ON t.id = NEW.tank_id
        WHERE a.id = NEW.actor_account_id AND a.outlet_id = t.outlet_id
          AND a.is_active = 1 AND a.role = 'accountant'
      )
      BEGIN SELECT RAISE(ABORT, 'Dip actor is not an active Accountant for this tank'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER dip_correction_actor_scope
      BEFORE INSERT ON dip_reading_corrections
      WHEN NOT EXISTS (
        SELECT 1 FROM accounts a
        JOIN tanks t ON t.id = NEW.tank_id
        WHERE a.id = NEW.actor_account_id AND a.outlet_id = t.outlet_id
          AND a.is_active = 1 AND a.role IN ('owner', 'manager')
      )
      BEGIN SELECT RAISE(ABORT, 'Dip correction actor is not an active Owner or Manager for this tank'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER nozzle_mapping_actor_scope
      BEFORE INSERT ON nozzle_product_mapping_events
      WHEN NEW.actor_account_id IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM accounts a
        JOIN nozzles n ON n.id = NEW.nozzle_id
        WHERE a.id = NEW.actor_account_id AND a.outlet_id = n.outlet_id
          AND a.is_active = 1 AND upper(a.role) = NEW.actor_role
      )
      BEGIN SELECT RAISE(ABORT, 'Mapping actor is not an active Owner for this nozzle'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER tank_creator_actor_scope
      BEFORE INSERT ON tanks
      WHEN NOT EXISTS (
        SELECT 1 FROM accounts a
        WHERE a.id = NEW.created_by_account_id AND a.outlet_id = NEW.outlet_id
          AND a.is_active = 1 AND a.role IN ('owner', 'manager')
      )
      BEGIN SELECT RAISE(ABORT, 'Tank creator is not authorized for this outlet'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER product_price_actor_scope
      BEFORE INSERT ON product_prices
      WHEN NOT EXISTS (
        SELECT 1 FROM accounts a
        WHERE a.id = NEW.actor_account_id AND a.outlet_id = NEW.outlet_id
          AND a.is_active = 1 AND a.role IN ('owner', 'manager')
      )
      BEGIN SELECT RAISE(ABORT, 'Price actor is not authorized for this outlet'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER calibration_creator_actor_scope
      BEFORE INSERT ON calibration_versions
      WHEN NOT EXISTS (
        SELECT 1 FROM accounts a JOIN tanks t ON t.id = NEW.tank_id
        WHERE a.id = NEW.created_by_account_id AND a.outlet_id = t.outlet_id
          AND a.is_active = 1 AND a.role IN ('owner', 'manager')
      )
      BEGIN SELECT RAISE(ABORT, 'Calibration creator is not authorized for this tank'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER calibration_publish_actor_scope
      BEFORE INSERT ON current_tank_calibrations
      WHEN NOT EXISTS (
        SELECT 1 FROM accounts a JOIN tanks t ON t.id = NEW.tank_id
        WHERE a.id = NEW.published_by_account_id AND a.outlet_id = t.outlet_id
          AND a.is_active = 1 AND a.role IN ('owner', 'manager')
      )
      BEGIN SELECT RAISE(ABORT, 'Calibration publisher is not authorized for this tank'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER tank_audit_actor_scope
      BEFORE INSERT ON tank_audit_events
      WHEN NOT EXISTS (
        SELECT 1 FROM accounts a JOIN tanks t ON t.id = NEW.tank_id
        WHERE a.id = NEW.actor_account_id AND a.outlet_id = t.outlet_id
          AND a.is_active = 1 AND a.role IN ('owner', 'manager')
      )
      BEGIN SELECT RAISE(ABORT, 'Tank audit actor is not authorized for this tank'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER calibration_scalar_audit_required
      BEFORE UPDATE OF minimum_whole_millimetre, maximum_whole_millimetre,
        per_millimetre_milli_litres ON calibration_versions
      WHEN (NEW.minimum_whole_millimetre != OLD.minimum_whole_millimetre AND NOT EXISTS (
          SELECT 1 FROM calibration_edit_audit_events e
          WHERE e.calibration_version_id = OLD.id AND e.field_name = 'MINIMUM_WHOLE_MM'
            AND e.previous_value = OLD.minimum_whole_millimetre
            AND e.corrected_value = NEW.minimum_whole_millimetre
        )) OR (NEW.maximum_whole_millimetre != OLD.maximum_whole_millimetre AND NOT EXISTS (
          SELECT 1 FROM calibration_edit_audit_events e
          WHERE e.calibration_version_id = OLD.id AND e.field_name = 'MAXIMUM_WHOLE_MM'
            AND e.previous_value = OLD.maximum_whole_millimetre
            AND e.corrected_value = NEW.maximum_whole_millimetre
        )) OR (NEW.per_millimetre_milli_litres != OLD.per_millimetre_milli_litres AND NOT EXISTS (
          SELECT 1 FROM calibration_edit_audit_events e
          WHERE e.calibration_version_id = OLD.id AND e.field_name = 'PER_MM_MILLI_LITRES'
            AND e.previous_value = OLD.per_millimetre_milli_litres
            AND e.corrected_value = NEW.per_millimetre_milli_litres
        ))
      BEGIN SELECT RAISE(ABORT, 'Calibration edit requires immutable audit'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER calibration_point_audit_required
      BEFORE UPDATE OF chart_value_milli_litres ON calibration_points
      WHEN NEW.chart_value_milli_litres != OLD.chart_value_milli_litres
        AND NOT EXISTS (
          SELECT 1 FROM calibration_edit_audit_events e
          WHERE e.calibration_version_id = OLD.calibration_version_id
            AND e.tank_id = (SELECT tank_id FROM calibration_versions WHERE id = OLD.calibration_version_id)
            AND e.field_name = 'CHART_VALUE_MILLI_LITRES'
            AND e.whole_millimetre = OLD.whole_millimetre
            AND e.previous_value = OLD.chart_value_milli_litres
            AND e.corrected_value = NEW.chart_value_milli_litres
        )
      BEGIN SELECT RAISE(ABORT, 'Calibration point edit requires immutable audit'); END
    ''');
  }

  Future<void> _installOperatorIdentityTriggers(
    GeneratedDatabase database,
  ) async {
    await database.customStatement('''
      CREATE TRIGGER shift_operator_mapping_actor_scope
      BEFORE INSERT ON shift_operator_mapping_events
      WHEN NEW.previous_operator_account_id IS NOT NULL OR NOT EXISTS (
        SELECT 1 FROM accounts actor
        JOIN accounts target ON target.id = NEW.operator_account_id
        JOIN shifts s ON s.id = NEW.shift_id
        WHERE actor.id = NEW.actor_account_id AND actor.outlet_id = NEW.outlet_id
          AND actor.is_active = 1 AND actor.role = NEW.actor_role
          AND actor.role IN ('owner', 'manager')
          AND target.outlet_id = NEW.outlet_id AND target.is_active = 1
          AND target.role = 'pumpOperator' AND s.outlet_id = NEW.outlet_id
          AND s.operator_account_id IS NULL
      )
      BEGIN SELECT RAISE(ABORT, 'Shift operator link is not authorized or shift is already linked'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER shifts_require_operator_insert
      BEFORE INSERT ON shifts
      WHEN NEW.operator_account_id IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM accounts a WHERE a.id = NEW.operator_account_id
          AND a.outlet_id = NEW.outlet_id AND a.is_active = 1
          AND a.role = 'pumpOperator'
      )
      BEGIN SELECT RAISE(ABORT, 'Shift operator must be an active same-outlet Pump Operator'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER shifts_operator_update_audited
      BEFORE UPDATE OF operator_account_id ON shifts
      WHEN NEW.operator_account_id IS NOT OLD.operator_account_id AND NOT EXISTS (
        SELECT 1 FROM shift_operator_mapping_events e
        WHERE e.shift_id = OLD.id AND e.outlet_id = OLD.outlet_id
          AND e.previous_operator_account_id IS OLD.operator_account_id
          AND e.operator_account_id = NEW.operator_account_id
      )
      BEGIN SELECT RAISE(ABORT, 'Shift operator change requires an authorized audit event'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER nozzle_reading_requires_shift_operator
      BEFORE INSERT ON nozzle_readings
      WHEN NEW.shift_id IS NOT NULL AND (
        NEW.recorded_by_account_id IS NULL OR NOT EXISTS (
          SELECT 1 FROM shifts s
          JOIN accounts a ON a.id = NEW.recorded_by_account_id
          WHERE s.id = NEW.shift_id AND s.outlet_id = NEW.outlet_id
            AND s.status = 'OPEN' AND s.ended_at IS NULL
            AND a.outlet_id = s.outlet_id AND a.is_active = 1
            AND (
              (a.role = 'pumpOperator' AND (
                s.operator_account_id = a.id OR EXISTS (
                  SELECT 1 FROM shift_employees se
                  JOIN employees e ON e.id = se.employee_id
                  WHERE se.shift_id = s.id AND e.account_id = a.id
                    AND e.outlet_id = s.outlet_id AND e.is_active = 1
                )
              ))
              OR a.role = 'accountant'
            )
        )
      )
      BEGIN SELECT RAISE(ABORT, 'Reading actor must be an assigned Pump Operator or Accountant for this open shift'); END
    ''');
  }

  Future<void> _installPhase3Triggers(GeneratedDatabase database) async {
    await database.customStatement('''
      CREATE TRIGGER IF NOT EXISTS employee_audit_events_immutable_update
      BEFORE UPDATE ON employee_audit_events
      BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER IF NOT EXISTS employee_audit_events_immutable_delete
      BEFORE DELETE ON employee_audit_events
      BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER IF NOT EXISTS payment_handovers_immutable_update
      BEFORE UPDATE ON payment_handovers
      BEGIN SELECT RAISE(ABORT, 'Payment handover records are immutable'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER IF NOT EXISTS payment_handovers_immutable_delete
      BEFORE DELETE ON payment_handovers
      BEGIN SELECT RAISE(ABORT, 'Payment handover records are immutable'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER IF NOT EXISTS payment_handover_audit_events_immutable_update
      BEFORE UPDATE ON payment_handover_audit_events
      BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER IF NOT EXISTS payment_handover_audit_events_immutable_delete
      BEFORE DELETE ON payment_handover_audit_events
      BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER IF NOT EXISTS shift_employees_limit_two
      BEFORE INSERT ON shift_employees
      WHEN (SELECT COUNT(*) FROM shift_employees WHERE shift_id = NEW.shift_id) >= 2
      BEGIN SELECT RAISE(ABORT, 'A shift can have at most two employees'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER IF NOT EXISTS payment_handover_actor_scope
      BEFORE INSERT ON payment_handovers
      WHEN NOT EXISTS (
        SELECT 1 FROM accounts a
        JOIN shifts s ON s.id = NEW.shift_id
        WHERE a.id = NEW.recorded_by_account_id AND a.outlet_id = NEW.outlet_id
          AND a.is_active = 1 AND a.role IN ('owner', 'manager', 'accountant')
          AND s.outlet_id = NEW.outlet_id
      )
      BEGIN SELECT RAISE(ABORT, 'Payment handover actor is not authorized for this shift'); END
    ''');
  }

  Future<void> _seedSaasCatalog(GeneratedDatabase database) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
    await database.customStatement(
      "INSERT OR IGNORE INTO subscription_plans (id, code, display_name, duration_days, price_paise, is_active, updated_at) VALUES ('plan_monthly', 'MONTHLY', 'Monthly', 30, 50000, 1, $now)",
    );
    await database.customStatement(
      "INSERT OR IGNORE INTO subscription_plans (id, code, display_name, duration_days, price_paise, is_active, updated_at) VALUES ('plan_quarterly', 'QUARTERLY', 'Quarterly', 90, 142500, 1, $now)",
    );
    await database.customStatement(
      "INSERT OR IGNORE INTO subscription_plans (id, code, display_name, duration_days, price_paise, is_active, updated_at) VALUES ('plan_half_yearly', 'HALF_YEARLY', 'Half-yearly', 182, 270000, 1, $now)",
    );
    await database.customStatement(
      "INSERT OR IGNORE INTO subscription_plans (id, code, display_name, duration_days, price_paise, is_active, updated_at) VALUES ('plan_yearly', 'YEARLY', 'Yearly', 365, 500000, 1, $now)",
    );
    await database.customStatement(
      "INSERT OR IGNORE INTO gst_configurations (id, rate_basis_points, classification, confirmation_status, updated_at) VALUES ('gst_default', NULL, NULL, 'PENDING_CA', $now)",
    );
  }

  Future<void> _installPhase5Triggers(GeneratedDatabase database) async {
    for (final table in [
      'subscription_reminder_events',
      'payment_transactions',
      'invoices',
      'admin_audit_events',
      'backup_logs',
    ]) {
      await database.customStatement('''
        CREATE TRIGGER IF NOT EXISTS ${table}_immutable_update
        BEFORE UPDATE ON $table
        BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
      ''');
      await database.customStatement('''
        CREATE TRIGGER IF NOT EXISTS ${table}_immutable_delete
        BEFORE DELETE ON $table
        BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
      ''');
    }
  }

  Future<void> _installPhase4Triggers(GeneratedDatabase database) async {
    for (final table in [
      'payment_handover_corrections',
      'duty_less_audit_events',
      'employee_salary_deductions',
      'tank_receipts',
      'stock_adjustments',
      'stock_reconciliations',
    ]) {
      await database.customStatement('''
        CREATE TRIGGER IF NOT EXISTS ${table}_immutable_update
        BEFORE UPDATE ON $table
        BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
      ''');
      await database.customStatement('''
        CREATE TRIGGER IF NOT EXISTS ${table}_immutable_delete
        BEFORE DELETE ON $table
        BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
      ''');
    }
    for (final table in ['duty_less_entries', 'employee_salary_entries']) {
      await database.customStatement('''
        CREATE TRIGGER IF NOT EXISTS ${table}_immutable_delete
        BEFORE DELETE ON $table
        BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
      ''');
    }
  }

  Future<void> _installImmutableShiftMappingTriggers(
    GeneratedDatabase database,
  ) async {
    await database.customStatement('''
      CREATE TRIGGER shift_operator_mapping_events_immutable_update
      BEFORE UPDATE ON shift_operator_mapping_events
      BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
    ''');
    await database.customStatement('''
      CREATE TRIGGER shift_operator_mapping_events_immutable_delete
      BEFORE DELETE ON shift_operator_mapping_events
      BEGIN SELECT RAISE(ABORT, 'Audit history is immutable'); END
    ''');
  }
}
