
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
// One Pump record = one physical dispensing machine
// --------------------------------------------------

class Pumps extends Table {
  TextColumn get id => text()();

  TextColumn get outletId =>
      text().references(Outlets, #id)();

  IntColumn get pumpNumber => integer()();

  // Optional physical installation label.
  // Example: Left Machine, Right Machine.
  TextColumn get installationLabel =>
      text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// --------------------------------------------------
// PUMP FACES
// Examples: Front, Back, Left, Right, Side A, Side B
// Each machine can have its own faces.
// --------------------------------------------------

class PumpFaces extends Table {
  TextColumn get id => text()();

  TextColumn get pumpId =>
      text().references(Pumps, #id)();

  TextColumn get faceName => text()();

  IntColumn get faceOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

// --------------------------------------------------
// NOZZLES
// Each nozzle belongs to one machine and one face.
// fuelType stores the official MS/HSD assignment.
// --------------------------------------------------

class Nozzles extends Table {
  TextColumn get id => text()();

  TextColumn get outletId =>
      text().references(Outlets, #id)();

  TextColumn get pumpId =>
      text().references(Pumps, #id)();

  // Existing display number is preserved.
  TextColumn get nozzleNumber => text()();

  // Official fuel type from the bunk's records.
  TextColumn get fuelType => text()();

  // New: face to which this nozzle belongs.
  // Nullable to preserve older nozzle records.
  TextColumn get faceId =>
      text().nullable().references(PumpFaces, #id)();

  // New: position on that face.
  IntColumn get positionNumber =>
      integer().withDefault(const Constant(1))();

  // New: fuel type physically checked by manager.
  TextColumn get physicallyVerifiedFuelType =>
      text().nullable()();

  // New: manager must verify the nozzle.
  BoolColumn get isVerified =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get isActive =>
      boolean().withDefault(const Constant(true))();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// --------------------------------------------------
// NOZZLE READINGS
// --------------------------------------------------

class NozzleReadings extends Table {
  TextColumn get id => text()();

  TextColumn get outletId =>
      text().references(Outlets, #id)();

  TextColumn get nozzleId =>
      text().references(Nozzles, #id)();

  IntColumn get openingMilliLitres => integer()();
  IntColumn get closingMilliLitres => integer()();

  IntColumn get ordinaryTestingDispensedMilliLitres =>
      integer()();

  IntColumn get ordinaryTestingReturnedMilliLitres =>
      integer()();

  IntColumn get densityTestingDispensedMilliLitres =>
      integer()();

  IntColumn get densityTestingReturnedMilliLitres =>
      integer()();

  IntColumn get fuelPricePaisePerLitre => integer()();
  IntColumn get netSalesMilliLitres => integer()();
  IntColumn get salesAmountPaise => integer()();

  DateTimeColumn get recordedAt => dateTime()();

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
    NozzleReadings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(
          executor ??
              driftDatabase(
                name: 'schedulify_ultra_pro',
              ),
        );

  @override
  int get schemaVersion => 2;

  // Upgrade existing databases without deleting records.
  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(pumpFaces);

            await m.addColumn(
              pumps,
              pumps.installationLabel,
            );

            await m.addColumn(
              nozzles,
              nozzles.faceId,
            );

            await m.addColumn(
              nozzles,
              nozzles.positionNumber,
            );

            await m.addColumn(
              nozzles,
              nozzles.physicallyVerifiedFuelType,
            );

            await m.addColumn(
              nozzles,
              nozzles.isVerified,
            );
          }
        },
      );
}
