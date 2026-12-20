import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petrol_bunk_audit_app/data/app_database.dart';

void main() {
  test('v4 to v5 preserves history and maps only legacy HSD nozzles', () async {
    final executor = NativeDatabase.memory(
      setup: (db) {
        db.execute('PRAGMA user_version = 4');
        db.execute('''CREATE TABLE outlets (
          id TEXT NOT NULL PRIMARY KEY, owner_name TEXT NOT NULL, name TEXT NOT NULL,
          dealer_code TEXT NOT NULL, oil_company TEXT NOT NULL, address TEXT NOT NULL,
          city TEXT NOT NULL, state TEXT NOT NULL, pin_code TEXT NOT NULL, created_at INTEGER NOT NULL
        )''');
        db.execute('''CREATE TABLE pumps (
          id TEXT NOT NULL PRIMARY KEY, outlet_id TEXT NOT NULL REFERENCES outlets(id),
          pump_number INTEGER NOT NULL, installation_label TEXT
        )''');
        db.execute('''CREATE TABLE pump_faces (
          id TEXT NOT NULL PRIMARY KEY, pump_id TEXT NOT NULL REFERENCES pumps(id),
          face_name TEXT NOT NULL, face_order INTEGER NOT NULL
        )''');
        db.execute('''CREATE TABLE nozzles (
          id TEXT NOT NULL PRIMARY KEY, outlet_id TEXT NOT NULL REFERENCES outlets(id),
          pump_id TEXT NOT NULL REFERENCES pumps(id), nozzle_number TEXT NOT NULL,
          fuel_type TEXT NOT NULL, face_id TEXT REFERENCES pump_faces(id),
          position_number INTEGER NOT NULL DEFAULT 1, physically_verified_fuel_type TEXT,
          is_verified INTEGER NOT NULL DEFAULT 0, is_active INTEGER NOT NULL DEFAULT 1,
          created_at INTEGER NOT NULL
        )''');
        db.execute('''CREATE TABLE shifts (
          id TEXT NOT NULL PRIMARY KEY, outlet_id TEXT NOT NULL REFERENCES outlets(id),
          employee_name TEXT NOT NULL, started_at INTEGER NOT NULL, ended_at INTEGER,
          status TEXT NOT NULL DEFAULT 'OPEN', created_at INTEGER NOT NULL
        )''');
        db.execute('''CREATE TABLE shift_nozzle_assignments (
          id TEXT NOT NULL PRIMARY KEY, shift_id TEXT NOT NULL REFERENCES shifts(id),
          nozzle_id TEXT NOT NULL REFERENCES nozzles(id), assigned_at INTEGER NOT NULL,
          UNIQUE(shift_id, nozzle_id)
        )''');
        db.execute('''CREATE TABLE nozzle_readings (
          id TEXT NOT NULL PRIMARY KEY, outlet_id TEXT NOT NULL REFERENCES outlets(id),
          nozzle_id TEXT NOT NULL REFERENCES nozzles(id), shift_id TEXT REFERENCES shifts(id),
          opening_milli_litres INTEGER NOT NULL, closing_milli_litres INTEGER NOT NULL,
          ordinary_testing_dispensed_milli_litres INTEGER NOT NULL,
          ordinary_testing_returned_milli_litres INTEGER NOT NULL,
          density_testing_dispensed_milli_litres INTEGER NOT NULL,
          density_testing_returned_milli_litres INTEGER NOT NULL,
          fuel_price_paise_per_litre INTEGER NOT NULL, net_sales_milli_litres INTEGER NOT NULL,
          sales_amount_paise INTEGER NOT NULL, recorded_at INTEGER NOT NULL,
          UNIQUE(shift_id, nozzle_id)
        )''');
        db.execute('''CREATE TABLE accounts (
          id TEXT NOT NULL PRIMARY KEY, outlet_id TEXT REFERENCES outlets(id),
          display_name TEXT NOT NULL, mobile_number TEXT NOT NULL UNIQUE, email TEXT,
          role TEXT NOT NULL, credential_hash TEXT NOT NULL, credential_salt TEXT NOT NULL,
          is_active INTEGER NOT NULL DEFAULT 1, failed_login_attempts INTEGER NOT NULL DEFAULT 0,
          locked_until INTEGER, created_by_account_id TEXT, created_at INTEGER NOT NULL,
          deactivated_at INTEGER
        )''');
        db.execute('''CREATE TABLE account_audit_events (
          id TEXT NOT NULL PRIMARY KEY, account_id TEXT NOT NULL REFERENCES accounts(id),
          actor_account_id TEXT NOT NULL REFERENCES accounts(id), event_type TEXT NOT NULL,
          occurred_at INTEGER NOT NULL, details TEXT
        )''');
        db.execute(
          "INSERT INTO outlets VALUES ('o1','Owner','Station','D','Oil','Addr','City','State','1',100)",
        );
        db.execute("INSERT INTO pumps VALUES ('p1','o1',1,'Forecourt')");
        db.execute("INSERT INTO pump_faces VALUES ('f1','p1','North',1)");
        db.execute(
          "INSERT INTO nozzles VALUES ('n_hsd','o1','p1','1','HSD','f1',1,'HSD',1,1,101)",
        );
        db.execute(
          "INSERT INTO nozzles VALUES ('n_ms','o1','p1','2','MS','f1',2,'MS',1,1,102)",
        );
        db.execute(
          "INSERT INTO shifts VALUES ('s1','o1','Worker',200,NULL,'OPEN',200)",
        );
        db.execute(
          "INSERT INTO shift_nozzle_assignments VALUES ('a1','s1','n_hsd',201)",
        );
        db.execute(
          "INSERT INTO nozzle_readings VALUES ('r1','o1','n_hsd','s1',1000,2500,10,2,3,1,20500,1487,3058,202)",
        );
        db.execute(
          "INSERT INTO accounts VALUES ('owner1','o1','Owner','9000000001',NULL,'owner','hash','salt',1,0,NULL,NULL,100,NULL)",
        );
        db.execute(
          "INSERT INTO accounts VALUES ('owner2','o1','Owner Two','9000000002',NULL,'owner','hash','salt',1,0,NULL,NULL,100,NULL)",
        );
      },
    );
    final db = AppDatabase(executor);
    addTearDown(db.close);

    final products = await db.select(db.products).get();
    expect(products.map((p) => p.code).toSet(), {
      'REGULAR_PETROL',
      'POWER_PETROL',
      'DIESEL',
    });
    expect(await db.select(db.productPrices).get(), isEmpty);
    expect(await db.select(db.outlets).getSingle().then((o) => o.id), 'o1');
    expect(
      await db.select(db.pumps).getSingle().then((p) => p.installationLabel),
      'Forecourt',
    );
    expect(
      await db.select(db.pumpFaces).getSingle().then((f) => f.faceName),
      'North',
    );
    final hsd = await (db.select(
      db.nozzles,
    )..where((n) => n.id.equals('n_hsd'))).getSingle();
    final ms = await (db.select(
      db.nozzles,
    )..where((n) => n.id.equals('n_ms'))).getSingle();
    expect(hsd.productId, 'product_diesel');
    expect(hsd.physicallyVerifiedProductId, 'product_diesel');
    expect(ms.productId, isNull);
    expect(ms.physicallyVerifiedProductId, isNull);
    final reading = await db.select(db.nozzleReadings).getSingle();
    expect(reading.id, 'r1');
    expect(reading.openingMilliLitres, 1000);
    expect(reading.closingMilliLitres, 2500);
    expect(reading.fuelPricePaisePerLitre, 20500);
    expect(reading.recordedAt, DateTime.fromMillisecondsSinceEpoch(202000));
    expect(reading.productId, isNull);
    expect(reading.recordedByAccountId, isNull);
    final migratedShift = await db.select(db.shifts).getSingle();
    expect(migratedShift.id, 's1');
    expect(migratedShift.employeeName, 'Worker');
    expect(migratedShift.operatorAccountId, isNull);
    expect(
      await db.select(db.shiftNozzleAssignments).getSingle().then((a) => a.id),
      'a1',
    );
    expect((await db.select(db.accounts).get()).length, 2);
    final mappingEvents = await db.select(db.nozzleProductMappingEvents).get();
    expect(mappingEvents, hasLength(1));
    expect(mappingEvents.single.eventSource, 'SCHEMA_MIGRATION');
    expect(mappingEvents.single.actorAccountId, isNull);
    await expectLater(
      db.customStatement(
        "UPDATE nozzle_product_mapping_events SET event_source = 'OWNER_CORRECTION' WHERE id = '${mappingEvents.single.id}'",
      ),
      throwsA(anything),
    );
  });

  test('v5 database enforces prices, product categories and outlet actor scope', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await db.customStatement(
      "INSERT INTO outlets VALUES ('o1','Owner','One','D','Oil','A','C','S','1',0,100)",
    );
    await db.customStatement(
      "INSERT INTO outlets VALUES ('o2','Owner','Two','D','Oil','A','C','S','1',0,100)",
    );
    await db.customStatement(
      "INSERT INTO accounts (id,outlet_id,display_name,mobile_number,role,credential_hash,credential_salt,created_at) VALUES ('a1','o1','A','9000000001','owner','h','s',100)",
    );
    await db.customStatement(
      "INSERT INTO accounts (id,outlet_id,display_name,mobile_number,role,credential_hash,credential_salt,created_at) VALUES ('a2','o2','B','9000000002','owner','h','s',100)",
    );
    await db.customStatement(
      "INSERT INTO accounts (id,outlet_id,display_name,mobile_number,role,credential_hash,credential_salt,created_at) VALUES ('a3','o1','Accountant','9000000003','accountant','h','s',100)",
    );
    await db.customStatement(
      "INSERT INTO product_prices VALUES ('price1','o1','product_diesel',20000,100,'a1')",
    );
    await expectLater(
      db.customStatement(
        "INSERT INTO product_prices VALUES ('bad-price','o1','product_diesel',0,101,'a1')",
      ),
      throwsA(anything),
    );
    await expectLater(
      db.customStatement(
        "INSERT INTO product_prices VALUES ('bad-actor','o1','product_diesel',20000,102,'a2')",
      ),
      throwsA(anything),
    );
    await expectLater(
      db.customStatement(
        "INSERT INTO tanks VALUES ('bad-tank','o1',1,'product_diesel','MS',1000000,1,'a1',100)",
      ),
      throwsA(anything),
    );
    await expectLater(
      db.customStatement(
        "INSERT INTO tanks VALUES ('bad-capacity','o1',1,'product_diesel','HSD',0,1,'a1',100)",
      ),
      throwsA(anything),
    );
    await db.customStatement(
      "INSERT INTO tanks VALUES ('tank1','o1',1,'product_diesel','HSD',6000000,1,'a1',100)",
    );
    await db.customStatement(
      "INSERT INTO calibration_versions VALUES ('cal1','tank1',1,0,200,6729,NULL,'a1',100)",
    );
    await db.customStatement(
      "INSERT INTO calibration_points VALUES ('cal1',105,5627101)",
    );
    await db.customStatement(
      "INSERT INTO current_tank_calibrations VALUES ('tank1','cal1','a1',100)",
    );
    await db.customStatement(
      "INSERT INTO dip_readings VALUES ('dip1','tank1',1056,5667475,6000000,'cal1',5627101,6729,6,'a3',100)",
    );
    await db.customStatement(
      "INSERT INTO calibration_edit_audit_events VALUES ('edit1','tank1','cal1','CHART_VALUE_MILLI_LITRES',105,5627101,5627200,'a1','OWNER',101)",
    );
    await expectLater(
      db.customStatement(
        "UPDATE calibration_edit_audit_events SET corrected_value = 1 WHERE id = 'edit1'",
      ),
      throwsA(anything),
    );
    await expectLater(
      db.customStatement(
        "UPDATE product_prices SET price_paise_per_litre = 21000 WHERE id = 'price1'",
      ),
      throwsA(anything),
    );
    await expectLater(
      db.customStatement(
        "INSERT INTO calibration_versions VALUES ('bad-cal','tank1',2,200,0,-1,NULL,'a1',101)",
      ),
      throwsA(anything),
    );
    await expectLater(
      db.customStatement(
        "INSERT INTO calibration_points VALUES ('cal1',106,-1)",
      ),
      throwsA(anything),
    );
    await expectLater(
      db.customStatement(
        "INSERT INTO dip_readings VALUES ('bad-dip','tank1',-1,0,6000000,'cal1',0,0,0,'a1',101)",
      ),
      throwsA(anything),
    );
    await expectLater(
      db.customStatement(
        "INSERT INTO dip_reading_corrections VALUES ('bad-rev','dip1','tank1',0,1056,5667475,1057,5667475,6000000,5627101,6729,7,'cal1','a1',101,'Correction')",
      ),
      throwsA(anything),
    );
  });

  test('failed v4 mapping migration rolls back schema and version', () async {
    late dynamic raw;
    final executor = NativeDatabase.memory(
      setup: (db) {
        raw = db;
        db.execute('PRAGMA user_version = 4');
        db.execute('CREATE TABLE outlets (id TEXT NOT NULL PRIMARY KEY)');
        db.execute('CREATE TABLE pumps (id TEXT NOT NULL PRIMARY KEY)');
        db.execute('CREATE TABLE pump_faces (id TEXT NOT NULL PRIMARY KEY)');
        db.execute('CREATE TABLE shifts (id TEXT NOT NULL PRIMARY KEY)');
        db.execute(
          'CREATE TABLE accounts (id TEXT NOT NULL PRIMARY KEY, outlet_id TEXT, UNIQUE(id, outlet_id))',
        );
        db.execute('''CREATE TABLE nozzles (
          id TEXT NOT NULL PRIMARY KEY, outlet_id TEXT NOT NULL, pump_id TEXT NOT NULL,
          nozzle_number TEXT NOT NULL, fuel_type TEXT NOT NULL, face_id TEXT,
          position_number INTEGER NOT NULL DEFAULT 1, physically_verified_fuel_type TEXT,
          is_verified INTEGER NOT NULL DEFAULT 0, is_active INTEGER NOT NULL DEFAULT 1,
          created_at INTEGER NOT NULL
        )''');
        db.execute(
          'CREATE TABLE nozzle_readings (id TEXT NOT NULL PRIMARY KEY)',
        );
        db.execute(
          "INSERT INTO nozzles VALUES ('n1','o1','p1','1','HSD',NULL,1,'HSD',1,1,100)",
        );
        db.execute('''CREATE TRIGGER force_phase2_migration_failure
          BEFORE UPDATE OF product_id ON nozzles
          WHEN NEW.product_id = 'product_diesel'
          BEGIN SELECT RAISE(ABORT, 'forced migration failure'); END''');
      },
    );
    final db = AppDatabase(executor);
    await expectLater(db.select(db.products).get(), throwsA(anything));
    expect(raw.select('PRAGMA user_version').first.values.first, 4);
    expect(
      raw.select(
        "SELECT name FROM sqlite_master WHERE type='table' AND name='products'",
      ),
      isEmpty,
    );
    await db.close();
  });

  test('failed v5 to v6 rebuild rolls back shift and reading data', () async {
    late dynamic raw;
    final executor = NativeDatabase.memory(
      setup: (db) {
        raw = db;
        db.execute('PRAGMA user_version = 5');
        db.execute('CREATE TABLE outlets (id TEXT NOT NULL PRIMARY KEY)');
        db.execute('''CREATE TABLE accounts (
          id TEXT NOT NULL PRIMARY KEY, outlet_id TEXT,
          UNIQUE(id, outlet_id)
        )''');
        db.execute('''CREATE TABLE shifts (
          id TEXT NOT NULL PRIMARY KEY, outlet_id TEXT NOT NULL REFERENCES outlets(id),
          employee_name TEXT NOT NULL, started_at INTEGER NOT NULL, ended_at INTEGER,
          status TEXT NOT NULL DEFAULT 'OPEN', created_at INTEGER NOT NULL
        )''');
        db.execute('''CREATE TABLE shift_nozzle_assignments (
          id TEXT NOT NULL PRIMARY KEY, shift_id TEXT NOT NULL REFERENCES shifts(id),
          nozzle_id TEXT NOT NULL, assigned_at INTEGER NOT NULL,
          UNIQUE(shift_id, nozzle_id)
        )''');
        db.execute(
          'CREATE TABLE nozzle_readings (id TEXT NOT NULL PRIMARY KEY)',
        );
        db.execute("INSERT INTO outlets VALUES ('o1')");
        db.execute(
          "INSERT INTO shifts VALUES ('s1','o1','Historical Name',100,NULL,'OPEN',90)",
        );
        db.execute(
          "INSERT INTO shift_nozzle_assignments VALUES ('a1','s1','n1',101)",
        );
        // The legacy database contains an orphan assignment. The v6
        // foreign_key_check must reject the upgrade and roll back the rebuild.
        db.execute(
          "INSERT INTO shift_nozzle_assignments VALUES ('a-orphan','missing-shift','n2',102)",
        );
        db.execute("INSERT INTO nozzle_readings VALUES ('r1')");
      },
    );
    final db = AppDatabase(executor);
    await expectLater(db.select(db.shifts).get(), throwsA(anything));
    expect(raw.select('PRAGMA user_version').first.values.first, 5);
    final columns = raw
        .select('PRAGMA table_info(shifts)')
        .map((r) => r['name'])
        .toSet();
    expect(columns, contains('employee_name'));
    expect(columns, isNot(contains('operator_account_id')));
    expect(raw.select("SELECT id,employee_name FROM shifts").first.values, [
      's1',
      'Historical Name',
    ]);
    expect(
      raw
          .select("SELECT id FROM shift_nozzle_assignments")
          .map((row) => row.values.first)
          .toSet(),
      {'a1', 'a-orphan'},
    );
    expect(raw.select("SELECT id FROM nozzle_readings").first.values, ['r1']);
    await db.close();
  });
}
