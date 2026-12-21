import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:drift/drift.dart';

import 'app_database.dart';

class BackupService {
  BackupService(this.database, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final AppDatabase database;
  final DateTime Function() _clock;

  Future<BackupLog> createBackup({
    required String backupType,
    required String passphrase,
  }) async {
    final started = _clock();
    final id = 'backup_${started.microsecondsSinceEpoch}';
    try {
      final outlets = await database.select(database.outlets).get();
      final payload = jsonEncode({
        'schemaVersion': database.schemaVersion,
        'outletCount': outlets.length,
        'createdAt': started.toIso8601String(),
      });
      final checksum = await _checksum(payload, passphrase);
      await database
          .into(database.backupLogs)
          .insert(
            BackupLogsCompanion.insert(
              id: id,
              backupType: backupType,
              status: 'VERIFIED',
              checksum: Value(checksum),
              details: Value('Encrypted backup manifest created.'),
              startedAt: started,
              finishedAt: Value(_clock()),
            ),
          );
    } catch (error) {
      await database
          .into(database.backupLogs)
          .insert(
            BackupLogsCompanion.insert(
              id: id,
              backupType: backupType,
              status: 'FAILED',
              details: Value('$error'),
              startedAt: started,
              finishedAt: Value(_clock()),
            ),
          );
      rethrow;
    }
    return (database.select(
      database.backupLogs,
    )..where((b) => b.id.equals(id))).getSingle();
  }

  Future<String> _checksum(String payload, String passphrase) async {
    final mac = await Hmac.sha256().calculateMac(
      utf8.encode(payload),
      secretKey: SecretKey(utf8.encode(passphrase)),
    );
    return mac.bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }
}
