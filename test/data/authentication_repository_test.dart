import 'dart:math';

import 'package:drift/native.dart';
import 'package:drift/drift.dart' show OrderingTerm, Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:petrol_bunk_audit_app/data/app_database.dart';
import 'package:petrol_bunk_audit_app/data/authentication_repository.dart';
import 'package:petrol_bunk_audit_app/data/credential_security.dart';
import 'package:petrol_bunk_audit_app/data/outlet_repository.dart';
import 'package:petrol_bunk_audit_app/domain/app_role.dart';

void main() {
  late AppDatabase database;
  late AuthenticationRepository auth;
  late AuthenticationRepository secondAuth;
  late CredentialSecurity security;
  var now = DateTime(2026, 12, 19, 9);

  Future<void> seedOwner() async {
    final credential = await security.hash('CorrectHorse1!');
    await OutletRepository(database).saveOutlet(
      id: 'outlet-01',
      ownerName: 'Owner One',
      name: 'Station One',
      dealerCode: 'D-1',
      oilCompany: 'Company',
      address: 'Road',
      city: 'Town',
      state: 'Andhra Pradesh',
      pinCode: '533002',
      numberOfPumps: 1,
      ownerAccount: OwnerAccountSetup(
        accountId: 'owner-01',
        displayName: 'Owner One',
        mobileNumber: '9876543210',
        email: 'owner@example.test',
        credential: credential,
      ),
    );
  }

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    security = CredentialSecurity(workFactor: 1000);
    auth = AuthenticationRepository(
      database,
      credentialSecurity: security,
      clock: () => now,
    );
    secondAuth = AuthenticationRepository(
      database,
      credentialSecurity: security,
      clock: () => now,
    );
    now = DateTime(2026, 12, 19, 9);
    await seedOwner();
  });

  tearDown(() async => database.close());

  test('owner credential is salted, hashed, linked to outlet, and verified before session', () async {
    final owner = await (database.select(
      database.accounts,
    )..where((a) => a.id.equals('owner-01'))).getSingle();
    expect(owner.outletId, 'outlet-01');
    expect(owner.credentialHash, isNot('CorrectHorse1!'));
    expect(owner.credentialSalt, isNotEmpty);
    expect(auth.currentSession, isNull);

    final session = await auth.signInOwner(
      mobileNumber: '9876543210',
      password: 'CorrectHorse1!',
    );
    expect(session.outletId, 'outlet-01');
    expect(auth.currentSession, same(session));
    await expectLater(
      auth.signInOwner(mobileNumber: '9876543210', password: 'wrong'),
      throwsStateError,
    );
  });

  test('Owner provisions Pump Operators; sign-in checks credentials, role, activity and outlet', () async {
    final owner = await auth.signInOwner(
      mobileNumber: '9876543210',
      password: 'CorrectHorse1!',
    );
    await auth.createPumpOperator(
      actor: owner,
      id: 'operator-01',
      displayName: 'Operator One',
      mobileNumber: '9876543290',
      initialCredential: 'OperatorSecret1!',
    );
    final operator = await secondAuth.signInPumpOperator(
      mobileNumber: '9876543290',
      credential: 'OperatorSecret1!',
    );
    expect(operator.role, AppRole.pumpOperator);
    expect(operator.outletId, owner.outletId);
    await expectLater(
      secondAuth.signInPumpOperator(
        mobileNumber: '9876543290',
        credential: 'wrong-password',
      ),
      throwsStateError,
    );
    await expectLater(
      secondAuth.signInOwner(
        mobileNumber: '9876543290',
        password: 'OperatorSecret1!',
      ),
      throwsStateError,
    );

    await auth.deactivatePumpOperator(
      actor: owner,
      pumpOperatorId: 'operator-01',
    );
    await auth.createPumpOperator(
      actor: owner,
      id: 'operator-01-replacement',
      displayName: 'Operator One',
      mobileNumber: '9876543291',
      initialCredential: 'ReplacementSecret1!',
    );
    final replacement = await secondAuth.signInPumpOperator(
      mobileNumber: '9876543291',
      credential: 'ReplacementSecret1!',
    );
    expect(replacement.accountId, 'operator-01-replacement');
    await expectLater(
      secondAuth.signInPumpOperator(
        mobileNumber: '9876543290',
        credential: 'OperatorSecret1!',
      ),
      throwsStateError,
    );
    await expectLater(
      secondAuth.requirePermission(
        operator,
        AppPermission.recordNozzleReadings,
      ),
      throwsStateError,
    );
    final audit =
        await (database.select(database.accountAuditEvents)
              ..where((event) => event.accountId.equals('operator-01'))
              ..orderBy([(event) => OrderingTerm.asc(event.occurredAt)]))
            .get();
    expect(audit.map((event) => event.eventType), [
      'PUMP_OPERATOR_CREATED',
      'PUMP_OPERATOR_DEACTIVATED',
    ]);
    expect(
      audit.every((event) => event.actorAccountId == owner.accountId),
      isTrue,
    );
  });

  test('Manager and Accountant cannot create Pump Operator accounts', () async {
    final owner = await auth.signInOwner(
      mobileNumber: '9876543210',
      password: 'CorrectHorse1!',
    );
    await auth.createManager(
      actor: owner,
      id: 'operator-denial-manager',
      displayName: 'Manager',
      mobileNumber: '9876543281',
      initialPin: '12345678',
    );
    final manager = await secondAuth.signInManager(
      mobileNumber: '9876543281',
      pin: '12345678',
    );
    await expectLater(
      secondAuth.createPumpOperator(
        actor: manager,
        id: 'manager-created-operator',
        displayName: 'No',
        mobileNumber: '9876543282',
        initialCredential: 'secret',
      ),
      throwsStateError,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.accountant,
        AppPermission.managePumpOperatorAccounts,
      ),
      isFalse,
    );
  });

  test('salts are unique for repeated credentials', () async {
    final first = await security.hash('1234');
    final second = await security.hash('1234');
    expect(first.salt, isNot(second.salt));
    expect(first.hash, isNot(second.hash));
    expect(CredentialSecurity.iterations, 600000);
  });

  test(
    'Manager lifecycle is Owner-only, PINs are hashed and audit is retained',
    () async {
      final owner = await auth.signInOwner(
        mobileNumber: '9876543210',
        password: 'CorrectHorse1!',
      );
      await auth.createManager(
        actor: owner,
        id: 'manager-01',
        displayName: 'Manager One',
        mobileNumber: '9876543211',
        initialPin: '24682468',
      );

      final record = await (database.select(
        database.accounts,
      )..where((a) => a.id.equals('manager-01'))).getSingle();
      expect(record.credentialHash, isNot('24682468'));
      expect(record.credentialSalt, isNotEmpty);

      final manager = await auth.signInManager(
        mobileNumber: '9876543211',
        pin: '24682468',
      );
      await expectLater(
        auth.createManager(
          actor: manager,
          id: 'manager-02',
          displayName: 'Manager Two',
          mobileNumber: '9876543212',
          initialPin: '13571357',
        ),
        throwsStateError,
      );
      await expectLater(
        auth.resetManagerPin(
          actor: manager,
          managerId: 'manager-01',
          newPin: '86428642',
        ),
        throwsStateError,
      );
      await expectLater(
        auth.deactivateManager(actor: manager, managerId: 'manager-01'),
        throwsStateError,
      );

      final ownerAgain = await auth.signInOwner(
        mobileNumber: '9876543210',
        password: 'CorrectHorse1!',
      );
      await auth.resetManagerPin(
        actor: ownerAgain,
        managerId: 'manager-01',
        newPin: '97539753',
      );
      await expectLater(
        auth.signInManager(mobileNumber: '9876543211', pin: '24682468'),
        throwsStateError,
      );
      await auth.signInManager(mobileNumber: '9876543211', pin: '97539753');

      final ownerForDeactivate = await auth.signInOwner(
        mobileNumber: '9876543210',
        password: 'CorrectHorse1!',
      );
      await auth.deactivateManager(
        actor: ownerForDeactivate,
        managerId: 'manager-01',
      );
      await expectLater(
        auth.signInManager(mobileNumber: '9876543211', pin: '97539753'),
        throwsStateError,
      );

      final ownerForAudit = await auth.signInOwner(
        mobileNumber: '9876543210',
        password: 'CorrectHorse1!',
      );
      final events = await auth.getAccountAudit(
        actor: ownerForAudit,
        accountId: 'manager-01',
      );
      expect(events.map((event) => event.eventType), [
        'MANAGER_CREATED',
        'MANAGER_PIN_RESET',
        'MANAGER_DEACTIVATED',
      ]);
    },
  );

  test('failed logins lock an account and lockout expires', () async {
    for (
      var attempt = 0;
      attempt < AuthenticationRepository.maxFailedLoginAttempts;
      attempt++
    ) {
      await expectLater(
        auth.signInOwner(mobileNumber: '9876543210', password: 'incorrect'),
        throwsStateError,
      );
    }
    await expectLater(
      auth.signInOwner(mobileNumber: '9876543210', password: 'CorrectHorse1!'),
      throwsStateError,
    );
    now = now.add(
      AuthenticationRepository.lockoutDuration + const Duration(seconds: 1),
    );
    expect(
      (await auth.signInOwner(
        mobileNumber: '9876543210',
        password: 'CorrectHorse1!',
      )).role,
      AppRole.owner,
    );
  });

  test(
    'concurrent failures across repositories cannot bypass lockout',
    () async {
      final attempts = List<Future<void>>.generate(20, (index) async {
        final repository = index.isEven ? auth : secondAuth;
        try {
          await repository.signInOwner(
            mobileNumber: '9876543210',
            password: 'wrong-$index',
          );
        } on StateError {
          // Failed credentials and locked responses are expected here.
        }
      });
      await Future.wait(attempts);

      final owner = await (database.select(
        database.accounts,
      )..where((account) => account.id.equals('owner-01'))).getSingle();
      expect(
        owner.failedLoginAttempts,
        AuthenticationRepository.maxFailedLoginAttempts,
      );
      expect(owner.lockedUntil, isNotNull);
      await expectLater(
        secondAuth.signInOwner(
          mobileNumber: '9876543210',
          password: 'CorrectHorse1!',
        ),
        throwsStateError,
      );
    },
  );

  test(
    'Manager PIN must be exactly eight digits for create and reset',
    () async {
      final owner = await auth.signInOwner(
        mobileNumber: '9876543210',
        password: 'CorrectHorse1!',
      );
      for (final invalidPin in ['1234567', '123456789', '1234abcd']) {
        await expectLater(
          auth.createManager(
            actor: owner,
            id: 'invalid-${invalidPin.hashCode}',
            displayName: 'Invalid PIN Manager',
            mobileNumber: '9876543212',
            initialPin: invalidPin,
          ),
          throwsArgumentError,
        );
      }

      await auth.createManager(
        actor: owner,
        id: 'manager-pin-policy',
        displayName: 'Manager PIN Policy',
        mobileNumber: '9876543213',
        initialPin: '12345678',
      );
      for (final invalidPin in ['7654321', '765432109', '7654abcd']) {
        await expectLater(
          auth.resetManagerPin(
            actor: owner,
            managerId: 'manager-pin-policy',
            newPin: invalidPin,
          ),
          throwsArgumentError,
        );
      }
      final manager = await auth.signInManager(
        mobileNumber: '9876543213',
        pin: '12345678',
      );
      expect(manager.role, AppRole.manager);
      await expectLater(
        auth.signInManager(mobileNumber: '9876543213', pin: '1234abcd'),
        throwsArgumentError,
      );
    },
  );

  test(
    'deactivation invalidates a Manager session held by another repository',
    () async {
      final owner = await auth.signInOwner(
        mobileNumber: '9876543210',
        password: 'CorrectHorse1!',
      );
      await auth.createManager(
        actor: owner,
        id: 'manager-revocation',
        displayName: 'Manager Revocation',
        mobileNumber: '9876543214',
        initialPin: '24682468',
      );
      final managerSession = await secondAuth.signInManager(
        mobileNumber: '9876543214',
        pin: '24682468',
      );
      final ownerRepository = AuthenticationRepository(
        database,
        credentialSecurity: security,
        clock: () => now,
      );
      // Authenticate using the same repository that performs the deactivation.
      final activeOwner = await ownerRepository.signInOwner(
        mobileNumber: '9876543210',
        password: 'CorrectHorse1!',
      );
      await ownerRepository.deactivateManager(
        actor: activeOwner,
        managerId: 'manager-revocation',
      );
      expect(await secondAuth.isSessionActive(managerSession), isFalse);
      await expectLater(
        secondAuth.requirePermission(
          managerSession,
          AppPermission.manageDipReadings,
        ),
        throwsStateError,
      );
    },
  );

  test('Pump Operator role cannot receive tank or calibration permissions', () {
    for (final permission in [
      AppPermission.manageTanks,
      AppPermission.manageCalibration,
      AppPermission.manageDipReadings,
      AppPermission.manageManagerAccounts,
      AppPermission.manageProductPrices,
      AppPermission.manageNozzleProductMapping,
      AppPermission.correctDipReadings,
      AppPermission.managePumpOperatorAccounts,
    ]) {
      expect(
        AppRolePermissions.allows(AppRole.pumpOperator, permission),
        isFalse,
      );
    }
    expect(
      AppRolePermissions.allows(AppRole.manager, AppPermission.manageTanks),
      isTrue,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.manager,
        AppPermission.manageProductPrices,
      ),
      isTrue,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.owner,
        AppPermission.manageNozzleProductMapping,
      ),
      isTrue,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.manager,
        AppPermission.manageCalibration,
      ),
      isTrue,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.manager,
        AppPermission.manageDipReadings,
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
    expect(
      AppRolePermissions.allows(
        AppRole.accountant,
        AppPermission.recordNozzleReadings,
      ),
      isTrue,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.pumpOperator,
        AppPermission.recordNozzleReadings,
      ),
      isTrue,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.owner,
        AppPermission.managePumpOperatorAccounts,
      ),
      isTrue,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.manager,
        AppPermission.managePumpOperatorAccounts,
      ),
      isFalse,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.manager,
        AppPermission.viewPumpOperatorAccounts,
      ),
      isTrue,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.pumpOperator,
        AppPermission.viewPumpOperatorAccounts,
      ),
      isFalse,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.accountant,
        AppPermission.manageCalibration,
      ),
      isFalse,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.manager,
        AppPermission.correctDipReadings,
      ),
      isTrue,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.manager,
        AppPermission.manageNozzleProductMapping,
      ),
      isFalse,
    );
    expect(
      AppRolePermissions.allows(AppRole.owner, AppPermission.manageCalibration),
      isTrue,
    );
    expect(
      AppRolePermissions.allows(
        AppRole.manager,
        AppPermission.manageManagerAccounts,
      ),
      isFalse,
    );
  });

  test('schema v3 migration preserves outlet, shift and reading history', () async {
    await database.close();
    final recordedAt = DateTime.utc(2026, 1, 2, 3, 4);
    final recordedAtSqlValue = recordedAt.millisecondsSinceEpoch ~/ 1000;
    final executor = NativeDatabase.memory(
      setup: (db) {
        db.execute('PRAGMA user_version = 3');
        db.execute('''CREATE TABLE outlets (
          id TEXT NOT NULL PRIMARY KEY,
          owner_name TEXT NOT NULL,
          name TEXT NOT NULL,
          dealer_code TEXT NOT NULL,
          oil_company TEXT NOT NULL,
          address TEXT NOT NULL,
          city TEXT NOT NULL,
          state TEXT NOT NULL,
          pin_code TEXT NOT NULL,
          created_at INTEGER NOT NULL
        )''');
        db.execute('''CREATE TABLE pumps (
          id TEXT NOT NULL PRIMARY KEY,
          outlet_id TEXT NOT NULL REFERENCES outlets(id),
          pump_number INTEGER NOT NULL,
          installation_label TEXT
        )''');
        db.execute('''CREATE TABLE pump_faces (
          id TEXT NOT NULL PRIMARY KEY,
          pump_id TEXT NOT NULL REFERENCES pumps(id),
          face_name TEXT NOT NULL,
          face_order INTEGER NOT NULL
        )''');
        db.execute('''CREATE TABLE nozzles (
          id TEXT NOT NULL PRIMARY KEY,
          outlet_id TEXT NOT NULL REFERENCES outlets(id),
          pump_id TEXT NOT NULL REFERENCES pumps(id),
          nozzle_number TEXT NOT NULL,
          fuel_type TEXT NOT NULL,
          face_id TEXT REFERENCES pump_faces(id),
          position_number INTEGER NOT NULL DEFAULT 1,
          physically_verified_fuel_type TEXT,
          is_verified INTEGER NOT NULL DEFAULT 0,
          is_active INTEGER NOT NULL DEFAULT 1,
          created_at INTEGER NOT NULL
        )''');
        db.execute('''CREATE TABLE shifts (
          id TEXT NOT NULL PRIMARY KEY,
          outlet_id TEXT NOT NULL REFERENCES outlets(id),
          employee_name TEXT NOT NULL,
          started_at INTEGER NOT NULL,
          ended_at INTEGER,
          status TEXT NOT NULL DEFAULT 'OPEN',
          created_at INTEGER NOT NULL
        )''');
        db.execute('''CREATE TABLE shift_nozzle_assignments (
          id TEXT NOT NULL PRIMARY KEY,
          shift_id TEXT NOT NULL REFERENCES shifts(id),
          nozzle_id TEXT NOT NULL REFERENCES nozzles(id),
          assigned_at INTEGER NOT NULL,
          UNIQUE(shift_id, nozzle_id)
        )''');
        db.execute('''CREATE TABLE nozzle_readings (
          id TEXT NOT NULL PRIMARY KEY,
          outlet_id TEXT NOT NULL REFERENCES outlets(id),
          nozzle_id TEXT NOT NULL REFERENCES nozzles(id),
          shift_id TEXT REFERENCES shifts(id),
          opening_milli_litres INTEGER NOT NULL,
          closing_milli_litres INTEGER NOT NULL,
          ordinary_testing_dispensed_milli_litres INTEGER NOT NULL,
          ordinary_testing_returned_milli_litres INTEGER NOT NULL,
          density_testing_dispensed_milli_litres INTEGER NOT NULL,
          density_testing_returned_milli_litres INTEGER NOT NULL,
          fuel_price_paise_per_litre INTEGER NOT NULL,
          net_sales_milli_litres INTEGER NOT NULL,
          sales_amount_paise INTEGER NOT NULL,
          recorded_at INTEGER NOT NULL,
          UNIQUE(shift_id, nozzle_id)
        )''');
        db.execute(
          "INSERT INTO outlets VALUES ('legacy', 'Legacy Owner', 'Legacy Station', 'D', 'C', 'A', 'T', 'S', '1', 0)",
        );
        db.execute(
          "INSERT INTO pumps VALUES ('legacy-pump', 'legacy', 1, 'Forecourt A')",
        );
        db.execute(
          "INSERT INTO pump_faces VALUES ('legacy-face', 'legacy-pump', 'North', 1)",
        );
        db.execute(
          "INSERT INTO nozzles VALUES ('legacy-nozzle', 'legacy', 'legacy-pump', 'N-1', 'MS', 'legacy-face', 1, 'MS', 1, 1, 0)",
        );
        db.execute(
          "INSERT INTO shifts VALUES ('legacy-shift', 'legacy', 'Employee One', $recordedAtSqlValue, NULL, 'OPEN', $recordedAtSqlValue)",
        );
        db.execute(
          "INSERT INTO shift_nozzle_assignments VALUES ('legacy-assignment', 'legacy-shift', 'legacy-nozzle', $recordedAtSqlValue)",
        );
        db.execute('''INSERT INTO nozzle_readings VALUES (
            'legacy-reading', 'legacy', 'legacy-nozzle', 'legacy-shift',
            1000000, 1100000, 1000, 500, 2000, 1000,
            20000, 98000, 1960, $recordedAtSqlValue
          )''');
      },
    );
    database = AppDatabase(executor);
    final legacy = await database.select(database.outlets).getSingle();
    expect(legacy.id, 'legacy');
    expect(legacy.ownerName, 'Legacy Owner');
    final legacyPump = await database.select(database.pumps).getSingle();
    expect(legacyPump.outletId, legacy.id);
    expect(legacyPump.installationLabel, 'Forecourt A');
    final legacyFace = await database.select(database.pumpFaces).getSingle();
    expect(legacyFace.pumpId, legacyPump.id);
    final legacyNozzle = await database.select(database.nozzles).getSingle();
    expect(legacyNozzle.faceId, legacyFace.id);
    final legacyShift = await database.select(database.shifts).getSingle();
    expect(legacyShift.outletId, legacy.id);
    expect(legacyShift.employeeName, 'Employee One');
    final assignment = await database
        .select(database.shiftNozzleAssignments)
        .getSingle();
    expect(assignment.shiftId, legacyShift.id);
    expect(assignment.nozzleId, legacyNozzle.id);
    final reading = await database.select(database.nozzleReadings).getSingle();
    expect(reading.shiftId, legacyShift.id);
    expect(reading.nozzleId, legacyNozzle.id);
    expect(reading.outletId, legacy.id);
    expect(reading.openingMilliLitres, 1000000);
    expect(reading.closingMilliLitres, 1100000);
    expect(reading.recordedAt.toUtc(), recordedAt);

    expect(await database.select(database.accounts).get(), isEmpty);
    expect(await database.select(database.accountAuditEvents).get(), isEmpty);
    await database
        .into(database.accounts)
        .insert(
          AccountsCompanion.insert(
            id: 'migrated-owner',
            outletId: Value(legacy.id),
            displayName: 'Migrated Owner',
            mobileNumber: '9876543000',
            email: const Value.absent(),
            role: 'owner',
            credentialHash: 'not-a-plaintext-secret',
            credentialSalt: 'salt-value',
            createdAt: recordedAt,
          ),
        );
    await database
        .into(database.accountAuditEvents)
        .insert(
          AccountAuditEventsCompanion.insert(
            id: 'migration-audit',
            accountId: 'migrated-owner',
            actorAccountId: 'migrated-owner',
            eventType: 'OWNER_ACCOUNT_CREATED',
            occurredAt: recordedAt,
          ),
        );
    expect(
      (await database.select(database.accounts).getSingle()).outletId,
      legacy.id,
    );
    expect(
      (await database.select(database.accountAuditEvents).getSingle())
          .accountId,
      'migrated-owner',
    );
  });

  test('session token generation uses a web-safe positive random bound', () {
    expect(AuthenticationRepository.idRandomBound, 1 << 31);
    expect(AuthenticationRepository.idRandomBound, greaterThan(0));
    expect(
      () => Random().nextInt(AuthenticationRepository.idRandomBound),
      returnsNormally,
    );

    final first = auth.generateId('session');
    final second = auth.generateId('session');
    expect(first, matches(RegExp(r'^session_\d+_\d+$')));
    expect(second, matches(RegExp(r'^session_\d+_\d+$')));
    expect(first, isNot(second));
  });

  test('valid Owner credentials create a session after token generation', () async {
    final session = await auth.signInOwner(
      mobileNumber: '9876543210',
      password: 'CorrectHorse1!',
    );
    expect(session.role, AppRole.owner);
    expect(session.outletId, 'outlet-01');
    expect(session.allows(AppPermission.manageTanks), isTrue);
    expect(auth.currentSession, same(session));
    expect(await auth.isSessionActive(session), isTrue);
  });

  test('invalid Owner credentials are still rejected', () async {
    await expectLater(
      auth.signInOwner(mobileNumber: '9876543210', password: 'WrongPassword1!'),
      throwsStateError,
    );
    expect(auth.currentSession, isNull);
  });

  test('Manager and Pump Operator authentication still succeed', () async {
    final owner = await auth.signInOwner(
      mobileNumber: '9876543210',
      password: 'CorrectHorse1!',
    );
    await auth.createManager(
      actor: owner,
      id: 'session-manager',
      displayName: 'Manager',
      mobileNumber: '9876543211',
      initialPin: '24682468',
    );
    await auth.createPumpOperator(
      actor: owner,
      id: 'session-operator',
      displayName: 'Operator',
      mobileNumber: '9876543212',
      initialCredential: 'OperatorSecret1!',
    );

    final manager = await secondAuth.signInManager(
      mobileNumber: '9876543211',
      pin: '24682468',
    );
    expect(manager.role, AppRole.manager);
    expect(manager.allows(AppPermission.manageTanks), isTrue);

    final operator = await secondAuth.signInPumpOperator(
      mobileNumber: '9876543212',
      credential: 'OperatorSecret1!',
    );
    expect(operator.role, AppRole.pumpOperator);
    expect(operator.allows(AppPermission.recordNozzleReadings), isTrue);

    await expectLater(
      secondAuth.signInManager(mobileNumber: '9876543211', pin: '00000000'),
      throwsStateError,
    );
    await expectLater(
      secondAuth.signInPumpOperator(
        mobileNumber: '9876543212',
        credential: 'wrong-password',
      ),
      throwsStateError,
    );
  });
}
