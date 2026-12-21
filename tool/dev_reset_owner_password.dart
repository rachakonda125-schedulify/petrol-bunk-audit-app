import 'dart:io';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:petrol_bunk_audit_app/data/app_database.dart';
import 'package:petrol_bunk_audit_app/data/credential_security.dart';
import 'package:petrol_bunk_audit_app/domain/app_role.dart';

const String ownerPasswordResetDevEvent = 'OWNER_PASSWORD_RESET_DEV';
const String liveApplicationDatabaseName = 'schedulify_ultra_pro.sqlite';
const int expectedSchemaVersion = 9;

class OwnerPasswordResetResult {
  const OwnerPasswordResetResult({
    required this.accountId,
    required this.outletId,
    required this.temporaryPassword,
  });

  final String accountId;
  final String outletId;
  final String temporaryPassword;
}

class ResetCliArguments {
  const ResetCliArguments({
    required this.databasePath,
    required this.backupPath,
  });

  final String databasePath;
  final String backupPath;
}

class SqliteCompanionState {
  const SqliteCompanionState({
    required this.walExists,
    required this.shmExists,
    required this.walBytes,
    required this.shmBytes,
  });

  final bool walExists;
  final bool shmExists;
  final int walBytes;
  final int shmBytes;

  bool get hasCompanions => walExists || shmExists;
}

/// Development-only Owner password reset. This library is not imported by the
/// production application. The CLI path always uses the production hasher and
/// a cryptographically secure random generator.
Future<OwnerPasswordResetResult> resetExistingOwnerPassword({
  required AppDatabase database,
  DateTime Function()? clock,
}) async {
  final security = CredentialSecurity();
  final random = Random.secure();
  final now = (clock ?? DateTime.now)();
  final owner = await _requireExactlyOneLinkedActiveOwner(database);
  final temporaryPassword = generateTemporaryOwnerPassword();
  final credential = await security.hash(temporaryPassword);

  await database.transaction(() async {
    final current = await _requireExactlyOneLinkedActiveOwner(database);
    if (current.id != owner.id || current.outletId != owner.outletId) {
      throw StateError('The active Owner account changed during reset.');
    }

    final updated =
        await (database.update(database.accounts)..where(
              (account) =>
                  account.id.equals(owner.id) &
                  account.role.equals(AppRole.owner.name) &
                  account.isActive.equals(true),
            ))
            .write(
              AccountsCompanion(
                credentialHash: Value(credential.hash),
                credentialSalt: Value(credential.salt),
                failedLoginAttempts: const Value(0),
                lockedUntil: const Value(null),
              ),
            );
    if (updated != 1) {
      throw StateError('The Owner credential row could not be updated.');
    }

    await database
        .into(database.accountAuditEvents)
        .insert(
          AccountAuditEventsCompanion.insert(
            id: _newAuditId(now, random),
            accountId: owner.id,
            actorAccountId: owner.id,
            eventType: ownerPasswordResetDevEvent,
            occurredAt: now,
          ),
        );

    final verified = await security.verify(
      temporaryPassword,
      expectedHash: credential.hash,
      salt: credential.salt,
    );
    if (!verified) {
      throw StateError('The new Owner credential could not be verified.');
    }
  });

  return OwnerPasswordResetResult(
    accountId: owner.id,
    outletId: owner.outletId!,
    temporaryPassword: temporaryPassword,
  );
}

String generateTemporaryOwnerPassword() {
  final random = Random.secure();
  const upper = 'ABCDEFGHJKLMNPQRSTUVWXYZ';
  const lower = 'abcdefghijkmnopqrstuvwxyz';
  const digits = '23456789';
  const special = r'!@#$%^&*()-_=+';
  const all = '$upper$lower$digits$special';

  final chars = <String>[
    upper[random.nextInt(upper.length)],
    lower[random.nextInt(lower.length)],
    digits[random.nextInt(digits.length)],
    special[random.nextInt(special.length)],
  ];
  while (chars.length < 16) {
    chars.add(all[random.nextInt(all.length)]);
  }
  chars.shuffle(random);
  return chars.join();
}

bool isValidOwnerPassword(String password) {
  return password.length >= 8 &&
      RegExp(r'[A-Z]').hasMatch(password) &&
      RegExp(r'[a-z]').hasMatch(password) &&
      RegExp(r'[0-9]').hasMatch(password) &&
      RegExp(r'[^A-Za-z0-9]').hasMatch(password);
}

Future<Account> _requireExactlyOneLinkedActiveOwner(AppDatabase database) async {
  final owners =
      await (database.select(database.accounts)..where(
            (account) =>
                account.role.equals(AppRole.owner.name) &
                account.isActive.equals(true),
          ))
          .get();
  if (owners.length != 1) {
    throw StateError(
      'Expected exactly one active Owner account, found ${owners.length}.',
    );
  }

  final owner = owners.single;
  final outletId = owner.outletId;
  if (outletId == null || outletId.isEmpty) {
    throw StateError('The active Owner account is not linked to an outlet.');
  }

  final outlet = await (database.select(
    database.outlets,
  )..where((row) => row.id.equals(outletId))).getSingleOrNull();
  if (outlet == null) {
    throw StateError('The active Owner outlet could not be found.');
  }
  return owner;
}

String _newAuditId(DateTime now, Random random) =>
    'account_event_owner_password_reset_dev_'
    '${now.microsecondsSinceEpoch}_${random.nextInt(1 << 32)}';

ResetCliArguments? parseResetArguments(List<String> args) {
  String? databasePath;
  String? backupPath;
  for (var i = 0; i < args.length; i++) {
    final arg = args[i];
    if (arg == '--database' && i + 1 < args.length) {
      databasePath = args[++i];
    } else if (arg.startsWith('--database=')) {
      databasePath = arg.substring('--database='.length);
    } else if (arg == '--backup' && i + 1 < args.length) {
      backupPath = args[++i];
    } else if (arg.startsWith('--backup=')) {
      backupPath = arg.substring('--backup='.length);
    }
  }
  if (databasePath == null ||
      databasePath.trim().isEmpty ||
      backupPath == null ||
      backupPath.trim().isEmpty) {
    return null;
  }
  return ResetCliArguments(
    databasePath: databasePath,
    backupPath: backupPath,
  );
}

String canonicalizePath(String path) => File(path).absolute.path;

bool pathsReferToSameFile(String left, String right) {
  final leftPath = canonicalizePath(left);
  final rightPath = canonicalizePath(right);
  if (Platform.isWindows) {
    return leftPath.toLowerCase() == rightPath.toLowerCase();
  }
  return leftPath == rightPath;
}

bool isLiveApplicationDatabasePath(String path) {
  final normalized = canonicalizePath(path).replaceAll('\\', '/').toLowerCase();
  final fileName = normalized.split('/').last;
  return fileName == liveApplicationDatabaseName ||
      normalized.contains('/com.example.petrol_bunk_audit_app/') ||
      normalized.contains('/data/data/') ||
      normalized.contains('/data/user/') ||
      normalized.contains('/app_flutter/');
}

SqliteCompanionState inspectSqliteCompanions(String databasePath) {
  final wal = File('$databasePath-wal');
  final shm = File('$databasePath-shm');
  return SqliteCompanionState(
    walExists: wal.existsSync(),
    shmExists: shm.existsSync(),
    walBytes: wal.existsSync() ? wal.lengthSync() : 0,
    shmBytes: shm.existsSync() ? shm.lengthSync() : 0,
  );
}

void validateResetPaths({
  required String databasePath,
  required String backupPath,
}) {
  if (databasePath.trim().isEmpty || backupPath.trim().isEmpty) {
    throw StateError('Both a reset-candidate path and a backup path are required.');
  }
  if (pathsReferToSameFile(databasePath, backupPath)) {
    throw StateError(
      'The reset-candidate path must be separate from the original backup.',
    );
  }
  if (isLiveApplicationDatabasePath(databasePath) ||
      isLiveApplicationDatabasePath(backupPath)) {
    throw StateError(
      'The live application database path cannot be used for reset.',
    );
  }

  final backup = File(backupPath);
  if (!backup.existsSync()) {
    throw StateError('Original backup file was not found.');
  }
  if (backup.lengthSync() <= 0) {
    throw StateError('Original backup file is empty.');
  }

  final candidate = File(databasePath);
  if (!candidate.existsSync()) {
    throw StateError('Reset-candidate database file was not found.');
  }
  if (candidate.lengthSync() <= 0) {
    throw StateError('Reset-candidate database file is empty.');
  }
}

class _NoMigrationUser extends QueryExecutorUser {
  @override
  int get schemaVersion => expectedSchemaVersion;

  @override
  Future<void> beforeOpen(
    QueryExecutor executor,
    OpeningDetails details,
  ) async {}
}

Future<T> _withRawSqlite<T>(
  String databasePath,
  Future<T> Function(QueryExecutor executor) action,
) async {
  final executor = NativeDatabase(
    File(databasePath),
    enableMigrations: false,
  );
  try {
    await executor.ensureOpen(_NoMigrationUser());
    return await action(executor);
  } finally {
    await executor.close();
  }
}

Future<void> validateSqliteSchemaBeforeDrift(String databasePath) async {
  final databaseFile = File(databasePath);
  if (!databaseFile.existsSync()) {
    throw StateError('Reset-candidate database file was not found.');
  }
  if (databaseFile.lengthSync() < 16) {
    throw StateError('Reset-candidate file is not a SQLite database.');
  }

  final header = databaseFile.openSync();
  try {
    final magic = header.readSync(16);
    final magicText = String.fromCharCodes(magic);
    if (magicText != 'SQLite format 3\u0000') {
      throw StateError('Reset-candidate file is not a SQLite database.');
    }
  } finally {
    header.closeSync();
  }

  await _withRawSqlite(databasePath, (executor) async {
    final versionRows = await executor.runSelect('PRAGMA user_version', []);
    final userVersion = versionRows.first.values.first;
    if (userVersion != expectedSchemaVersion) {
      throw StateError(
        'Database schema version $userVersion is not supported. '
        'Expected $expectedSchemaVersion.',
      );
    }

    final tables = await executor.runSelect(
      "SELECT name FROM sqlite_master WHERE type = 'table'",
      [],
    );
    final names = tables.map((row) => row['name']).toSet();
    for (final required in [
      'accounts',
      'account_audit_events',
      'outlets',
      'pumps',
      'tanks',
      'nozzles',
      'nozzle_readings',
      'shifts',
    ]) {
      if (!names.contains(required)) {
        throw StateError('Reset-candidate database is missing required tables.');
      }
    }
  });
}

Future<String> prepareResetCandidate({
  required String databasePath,
  required String backupPath,
}) async {
  validateResetPaths(databasePath: databasePath, backupPath: backupPath);

  final companions = inspectSqliteCompanions(databasePath);
  var workingPath = databasePath;

  if (companions.hasCompanions) {
    final tempDir = await Directory.systemTemp.createTemp(
      'owner-reset-candidate-',
    );
    workingPath = '${tempDir.path}${Platform.pathSeparator}reset-candidate.sqlite';
    await File(databasePath).copy(workingPath);
    if (companions.walExists) {
      await File('$databasePath-wal').copy('$workingPath-wal');
    }
    if (companions.shmExists) {
      await File('$databasePath-shm').copy('$workingPath-shm');
    }

    await _withRawSqlite(workingPath, (executor) async {
      await executor.runCustom('PRAGMA wal_checkpoint(TRUNCATE)');
    });
  }

  await validateSqliteSchemaBeforeDrift(workingPath);
  return workingPath;
}

Future<AppDatabase> openValidatedResetDatabase(String databasePath) async {
  if (isLiveApplicationDatabasePath(databasePath)) {
    throw StateError(
      'The live application database path cannot be used for reset.',
    );
  }
  await validateSqliteSchemaBeforeDrift(databasePath);
  final companions = inspectSqliteCompanions(databasePath);
  if (companions.walBytes > 0) {
    throw StateError(
      'Reset-candidate still has an uncheckpointed WAL file.',
    );
  }
  return AppDatabase(NativeDatabase(File(databasePath)));
}

Future<void> main(List<String> args) async {
  final parsed = parseResetArguments(args);
  if (parsed == null) {
    stderr.writeln(
      'Usage: dart run tool/dev_reset_owner_password.dart '
      '--database <reset-candidate-file> --backup <original-backup-file>',
    );
    exitCode = 64;
    return;
  }

  AppDatabase? database;
  String? workingPath;
  try {
    workingPath = await prepareResetCandidate(
      databasePath: parsed.databasePath,
      backupPath: parsed.backupPath,
    );
    database = await openValidatedResetDatabase(workingPath);
    final result = await resetExistingOwnerPassword(database: database);
    await database.close();
    database = null;
    if (!pathsReferToSameFile(workingPath, parsed.databasePath)) {
      await File(workingPath).copy(parsed.databasePath);
      for (final companion in [
        File('${parsed.databasePath}-wal'),
        File('${parsed.databasePath}-shm'),
      ]) {
        if (companion.existsSync()) {
          companion.deleteSync();
        }
      }
    }
    stdout.writeln('Owner password reset completed.');
    stdout.writeln('Account ID: ${result.accountId}');
    stdout.writeln('Outlet ID: ${result.outletId}');
    stdout.writeln(
      'Temporary password (shown once): ${result.temporaryPassword}',
    );
    stdout.writeln(
      'Store this password securely. It is not written to any file.',
    );
  } catch (error) {
    stderr.writeln('Owner password reset aborted: $error');
    exitCode = 1;
  } finally {
    await database?.close();
    if (workingPath != null &&
        !pathsReferToSameFile(workingPath, parsed.databasePath)) {
      final tempDir = File(workingPath).parent;
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    }
  }
}
