
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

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

class Pumps extends Table {
  TextColumn get id => text()();
  TextColumn get outletId =>
      text().references(Outlets, #id)();
  IntColumn get pumpNumber => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class Nozzles extends Table {
  TextColumn get id => text()();
  TextColumn get outletId =>
      text().references(Outlets, #id)();
  TextColumn get pumpId =>
      text().references(Pumps, #id)();
  TextColumn get nozzleNumber => text()();
  TextColumn get fuelType => text()();
  BoolColumn get isActive =>
      boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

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

@DriftDatabase(
  tables: [
    Outlets,
    Pumps,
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
  int get schemaVersion => 1;
}
