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
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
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

class Nozzles extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().references(Outlets, #id)();
  TextColumn get pumpId => text().references(Pumps, #id)();
  TextColumn get nozzleNumber => text()();
  TextColumn get fuelType => text()();
  TextColumn get faceId => text().nullable().references(PumpFaces, #id)();
  IntColumn get positionNumber => integer().withDefault(const Constant(1))();
  TextColumn get physicallyVerifiedFuelType => text().nullable()();
  BoolColumn get isVerified => boolean().withDefault(const Constant(false))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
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
  TextColumn get employeeName => text()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();

  // OPEN, CLOSED
  TextColumn get status => text().withDefault(const Constant('OPEN'))();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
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
  DateTimeColumn get assignedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {shiftId, nozzleId},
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

// --------------------------------------------------
// DATABASE
// --------------------------------------------------

@DriftDatabase(
  tables: [
    Outlets,
    Pumps,
    PumpFaces,
    Nozzles,
    Shifts,
    ShiftNozzleAssignments,
    NozzleReadings,
    Accounts,
    AccountAuditEvents,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'schedulify_ultra_pro'));

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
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
    },
  );
}
