import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petrol_bunk_audit_app/data/app_database.dart';
import 'package:petrol_bunk_audit_app/data/authentication_repository.dart';
import 'package:petrol_bunk_audit_app/data/credential_security.dart';
import 'package:petrol_bunk_audit_app/data/outlet_repository.dart';

import '../../tool/dev_reset_owner_password.dart';

void main() {
  late AppDatabase database;
  late CredentialSecurity security;
  late AuthenticationRepository authentication;

  const oldPassword = 'OldOwnerPass1!';
  final startedAt = DateTime.utc(2026, 12, 20, 8);

  Future<void> seedOwner({
    String accountId = 'owner-01',
    String outletId = 'outlet-01',
    String mobileNumber = '9876543210',
    int pumps = 2,
  }) async {
    final credential = await security.hash(oldPassword);
    await OutletRepository(database).saveOutlet(
      id: outletId,
      ownerName: 'Owner One',
      name: 'Station One',
      dealerCode: 'D-1',
      oilCompany: 'Company',
      address: 'Road',
      city: 'Town',
      state: 'Andhra Pradesh',
      pinCode: '533002',
      numberOfPumps: pumps,
      ownerAccount: OwnerAccountSetup(
        accountId: accountId,
        displayName: 'Owner One',
        mobileNumber: mobileNumber,
        email: 'owner@example.test',
        credential: credential,
      ),
    );
  }

  Future<void> seedRelatedRecords() async {
    await database
        .into(database.tanks)
        .insert(
          TanksCompanion.insert(
            id: 'tank-01',
            outletId: 'outlet-01',
            tankNumber: 1,
            productId: 'product_diesel',
            productCategory: 'HSD',
            capacityMilliLitres: 6000000,
            createdByAccountId: 'owner-01',
            createdAt: startedAt,
          ),
        );
    await database
        .into(database.nozzles)
        .insert(
          NozzlesCompanion.insert(
            id: 'nozzle-01',
            outletId: 'outlet-01',
            pumpId: 'outlet-01_pump_1',
            nozzleNumber: 'N-1',
            fuelType: 'MS',
            createdAt: startedAt,
          ),
        );
    final operatorCredential = await security.hash('OperatorPass1!');
    await database
        .into(database.accounts)
        .insert(
          AccountsCompanion.insert(
            id: 'operator-01',
            outletId: const Value('outlet-01'),
            displayName: 'Operator One',
            mobileNumber: '9876543299',
            role: 'pumpOperator',
            credentialHash: operatorCredential.hash,
            credentialSalt: operatorCredential.salt,
            createdAt: startedAt,
          ),
        );
    await database
        .into(database.shifts)
        .insert(
          ShiftsCompanion.insert(
            id: 'shift-01',
            outletId: 'outlet-01',
            operatorAccountId: const Value('operator-01'),
            employeeName: 'Operator One',
            startedAt: startedAt,
            createdAt: startedAt,
          ),
        );
    await database
        .into(database.nozzleReadings)
        .insert(
          NozzleReadingsCompanion.insert(
            id: 'reading-01',
            outletId: 'outlet-01',
            nozzleId: 'nozzle-01',
            openingMilliLitres: 1000,
            closingMilliLitres: 1500,
            ordinaryTestingDispensedMilliLitres: 0,
            ordinaryTestingReturnedMilliLitres: 0,
            densityTestingDispensedMilliLitres: 0,
            densityTestingReturnedMilliLitres: 0,
            fuelPricePaisePerLitre: 10000,
            netSalesMilliLitres: 500,
            salesAmountPaise: 5000,
            recordedAt: startedAt,
          ),
        );
  }

  Future<File> writeDatabaseFile(Directory directory, String name) async {
    final file = File('${directory.path}${Platform.pathSeparator}$name');
    final fileDatabase = AppDatabase(NativeDatabase(file));
    final fileSecurity = CredentialSecurity();
    final credential = await fileSecurity.hash(oldPassword);
    await OutletRepository(fileDatabase).saveOutlet(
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
    await fileDatabase.close();
    return file;
  }

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    security = CredentialSecurity();
    authentication = AuthenticationRepository(
      database,
      credentialSecurity: security,
    );
  });

  tearDown(() async => database.close());

  test('generated temporary password satisfies Owner password rules', () {
    final password = generateTemporaryOwnerPassword();
    expect(isValidOwnerPassword(password), isTrue);
    expect(password.length, 16);
  });

  test(
    'reset accepts the new password, rejects the old password, and preserves identities',
    () async {
      await seedOwner();
      await seedRelatedRecords();
      await (database.update(database.accounts)
            ..where((account) => account.id.equals('owner-01')))
          .write(const AccountsCompanion(failedLoginAttempts: Value(3)));

      final beforeAccount = await (database.select(
        database.accounts,
      )..where((account) => account.id.equals('owner-01'))).getSingle();
      final beforeOutlet = await (database.select(
        database.outlets,
      )..where((outlet) => outlet.id.equals('outlet-01'))).getSingle();
      final beforePumpIds = (await OutletRepository(
        database,
      ).getPumps('outlet-01')).map((pump) => pump.id).toList();
      final beforeTankIds = (await database.select(database.tanks).get())
          .map((tank) => tank.id)
          .toList();
      final beforeNozzleIds = (await database.select(database.nozzles).get())
          .map((nozzle) => nozzle.id)
          .toList();
      final beforeReadingIds =
          (await database.select(database.nozzleReadings).get())
              .map((reading) => reading.id)
              .toList();
      final beforeShiftIds = (await database.select(database.shifts).get())
          .map((shift) => shift.id)
          .toList();
      final beforeAuditCount =
          (await database.select(database.accountAuditEvents).get()).length;

      final result = await resetExistingOwnerPassword(database: database);

      expect(result.accountId, 'owner-01');
      expect(result.outletId, 'outlet-01');
      expect(isValidOwnerPassword(result.temporaryPassword), isTrue);

      final afterReset = await (database.select(
        database.accounts,
      )..where((account) => account.id.equals('owner-01'))).getSingle();
      expect(afterReset.failedLoginAttempts, 0);
      expect(afterReset.lockedUntil, isNull);

      final session = await authentication.signInOwner(
        mobileNumber: '9876543210',
        password: result.temporaryPassword,
      );
      expect(session.accountId, 'owner-01');
      expect(session.outletId, 'outlet-01');

      await expectLater(
        authentication.signInOwner(
          mobileNumber: '9876543210',
          password: oldPassword,
        ),
        throwsStateError,
      );

      final afterAccount = await (database.select(
        database.accounts,
      )..where((account) => account.id.equals('owner-01'))).getSingle();
      final afterOutlet = await (database.select(
        database.outlets,
      )..where((outlet) => outlet.id.equals('outlet-01'))).getSingle();
      expect(afterAccount.id, beforeAccount.id);
      expect(afterAccount.outletId, beforeAccount.outletId);
      expect(afterAccount.displayName, beforeAccount.displayName);
      expect(afterAccount.mobileNumber, beforeAccount.mobileNumber);
      expect(afterAccount.email, beforeAccount.email);
      expect(afterAccount.role, beforeAccount.role);
      expect(afterAccount.isActive, isTrue);
      expect(afterAccount.createdAt, beforeAccount.createdAt);
      expect(afterOutlet.id, beforeOutlet.id);
      expect(afterOutlet.name, beforeOutlet.name);
      expect(
        (await OutletRepository(database).getPumps('outlet-01'))
            .map((pump) => pump.id)
            .toList(),
        beforePumpIds,
      );
      expect(
        (await database.select(database.tanks).get()).map((tank) => tank.id),
        beforeTankIds,
      );
      expect(
        (await database.select(database.nozzles).get()).map((nozzle) => nozzle.id),
        beforeNozzleIds,
      );
      expect(
        (await database.select(database.nozzleReadings).get())
            .map((reading) => reading.id),
        beforeReadingIds,
      );
      expect(
        (await database.select(database.shifts).get()).map((shift) => shift.id),
        beforeShiftIds,
      );

      final auditEvents = await database.select(database.accountAuditEvents).get();
      expect(auditEvents.length, beforeAuditCount + 1);
      expect(
        auditEvents.where(
          (event) =>
              event.eventType == ownerPasswordResetDevEvent &&
              event.accountId == 'owner-01' &&
              event.actorAccountId == 'owner-01',
        ),
        hasLength(1),
      );
    },
  );

  test('audit insert failure rolls back credentials and lockout fields', () async {
    await seedOwner();
    final lockedUntil = DateTime.utc(2026, 12, 21, 1);
    await (database.update(database.accounts)
          ..where((account) => account.id.equals('owner-01')))
        .write(
          AccountsCompanion(
            failedLoginAttempts: const Value(3),
            lockedUntil: Value(lockedUntil),
          ),
        );
    final before = await (database.select(
      database.accounts,
    )..where((account) => account.id.equals('owner-01'))).getSingle();

    await database.customStatement('''
      CREATE TRIGGER fail_owner_reset_audit
      BEFORE INSERT ON account_audit_events
      WHEN NEW.event_type = 'OWNER_PASSWORD_RESET_DEV'
      BEGIN SELECT RAISE(ABORT, 'forced audit failure'); END
    ''');

    await expectLater(
      resetExistingOwnerPassword(database: database),
      throwsA(anything),
    );

    final after = await (database.select(
      database.accounts,
    )..where((account) => account.id.equals('owner-01'))).getSingle();
    expect(after.credentialHash, before.credentialHash);
    expect(after.credentialSalt, before.credentialSalt);
    expect(after.failedLoginAttempts, 3);
    expect(after.lockedUntil, isNotNull);
    expect(before.lockedUntil, isNotNull);
    expect(
      after.lockedUntil!.millisecondsSinceEpoch,
      before.lockedUntil!.millisecondsSinceEpoch,
    );
    expect(
      (await database.select(database.accountAuditEvents).get()).where(
        (event) => event.eventType == ownerPasswordResetDevEvent,
      ),
      isEmpty,
    );
    expect(
      await security.verify(
        oldPassword,
        expectedHash: after.credentialHash,
        salt: after.credentialSalt,
      ),
      isTrue,
    );
  });

  test('reset aborts when no active Owner exists', () async {
    await expectLater(
      resetExistingOwnerPassword(database: database),
      throwsStateError,
    );
    expect(await database.select(database.accounts).get(), isEmpty);
    expect(await database.select(database.accountAuditEvents).get(), isEmpty);
  });

  test('reset aborts when more than one active Owner exists', () async {
    await seedOwner();
    await seedOwner(
      accountId: 'owner-02',
      outletId: 'outlet-02',
      mobileNumber: '9876543211',
    );

    await expectLater(
      resetExistingOwnerPassword(database: database),
      throwsStateError,
    );

    expect(await database.select(database.accounts).get(), hasLength(2));
    expect(
      await authentication.signInOwner(
        mobileNumber: '9876543210',
        password: oldPassword,
      ),
      isA<AuthenticatedSession>(),
    );
  });

  test('reset aborts when the active Owner is not linked to an outlet', () async {
    final credential = await security.hash(oldPassword);
    await database
        .into(database.accounts)
        .insert(
          AccountsCompanion.insert(
            id: 'owner-unlinked',
            displayName: 'Owner Unlinked',
            mobileNumber: '9876543212',
            role: 'owner',
            credentialHash: credential.hash,
            credentialSalt: credential.salt,
            createdAt: DateTime.now(),
          ),
        );

    await expectLater(
      resetExistingOwnerPassword(database: database),
      throwsStateError,
    );
  });

  test('CLI requires explicit candidate and backup paths', () {
    expect(parseResetArguments(const []), isNull);
    expect(parseResetArguments(const ['--database', 'candidate.sqlite']), isNull);
    expect(
      parseResetArguments(const [
        '--database',
        'candidate.sqlite',
        '--backup',
        'original-backup.sqlite',
      ])?.backupPath,
      'original-backup.sqlite',
    );
  });

  test('missing database path is rejected', () async {
    final directory = await Directory.systemTemp.createTemp('owner-reset-missing-');
    addTearDown(() => directory.delete(recursive: true));
    final backup = await writeDatabaseFile(directory, 'original-backup.sqlite');

    await expectLater(
      prepareResetCandidate(
        databasePath:
            '${directory.path}${Platform.pathSeparator}missing-candidate.sqlite',
        backupPath: backup.path,
      ),
      throwsStateError,
    );
  });

  test('original backup path is rejected as the reset candidate', () async {
    final directory = await Directory.systemTemp.createTemp('owner-reset-backup-');
    addTearDown(() => directory.delete(recursive: true));
    final backup = await writeDatabaseFile(directory, 'original-backup.sqlite');

    expect(
      () => validateResetPaths(
        databasePath: backup.path,
        backupPath: backup.path,
      ),
      throwsStateError,
    );
  });

  test('live application database path is rejected', () {
    expect(
      isLiveApplicationDatabasePath(
        r'C:\data\app_flutter\schedulify_ultra_pro.sqlite',
      ),
      isTrue,
    );
    expect(
      () => validateResetPaths(
        databasePath:
            r'C:\data\data\com.example.petrol_bunk_audit_app\app_flutter\schedulify_ultra_pro.sqlite',
        backupPath: r'C:\backup\original-backup.sqlite',
      ),
      throwsStateError,
    );
  });

  test('invalid schema is rejected before Drift can migrate', () async {
    final directory = await Directory.systemTemp.createTemp('owner-reset-schema-');
    addTearDown(() => directory.delete(recursive: true));
    final backup = await writeDatabaseFile(directory, 'original-backup.sqlite');
    final candidate = await writeDatabaseFile(
      directory,
      'reset-candidate.sqlite',
    );

    final raw = NativeDatabase(candidate, enableMigrations: false);
    await raw.ensureOpen(_TestSchemaUser());
    await raw.runCustom('PRAGMA user_version = 5');
    await raw.close();

    await expectLater(
      prepareResetCandidate(
        databasePath: candidate.path,
        backupPath: backup.path,
      ),
      throwsStateError,
    );

    final verify = NativeDatabase(candidate, enableMigrations: false);
    await verify.ensureOpen(_TestSchemaUser());
    final version = await verify.runSelect('PRAGMA user_version', []);
    await verify.close();
    expect(version.first.values.first, 5);
  });

  test('WAL companions are detected and consolidated before open', () async {
    final directory = await Directory.systemTemp.createTemp('owner-reset-wal-');
    addTearDown(() => directory.delete(recursive: true));
    final backup = await writeDatabaseFile(directory, 'original-backup.sqlite');
    final candidate = await writeDatabaseFile(
      directory,
      'reset-candidate.sqlite',
    );

    final raw = NativeDatabase(candidate, enableMigrations: false);
    await raw.ensureOpen(_TestSchemaUser());
    await raw.runCustom('PRAGMA journal_mode = WAL');
    await raw.runCustom(
      "UPDATE accounts SET failed_login_attempts = 4 WHERE id = 'owner-01'",
    );
    await raw.close();

    File('${candidate.path}-wal').writeAsBytesSync(
      File('${candidate.path}-wal').existsSync()
          ? File('${candidate.path}-wal').readAsBytesSync()
          : <int>[1, 2, 3, 4],
    );
    if (!File('${candidate.path}-shm').existsSync()) {
      File('${candidate.path}-shm').writeAsBytesSync(<int>[0, 0, 0, 0]);
    }

    final companions = inspectSqliteCompanions(candidate.path);
    expect(companions.hasCompanions, isTrue);

    final workingPath = await prepareResetCandidate(
      databasePath: candidate.path,
      backupPath: backup.path,
    );
    expect(workingPath, isNot(candidate.path));
    expect(inspectSqliteCompanions(workingPath).walBytes, 0);

    final opened = await openValidatedResetDatabase(workingPath);
    final owner = await (opened.select(
      opened.accounts,
    )..where((account) => account.id.equals('owner-01'))).getSingle();
    await opened.close();
    expect(owner.id, 'owner-01');
    expect(backup.existsSync(), isTrue);
  });
}

class _TestSchemaUser extends QueryExecutorUser {
  @override
  int get schemaVersion => expectedSchemaVersion;

  @override
  Future<void> beforeOpen(
    QueryExecutor executor,
    OpeningDetails details,
  ) async {}
}
