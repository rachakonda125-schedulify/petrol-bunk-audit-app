import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'repository_authorization.dart';

class DutyLessRepository {
  DutyLessRepository(
    this.database,
    this.authentication, {
    DateTime Function()? clock,
    String Function()? createId,
  }) : _clock = clock ?? DateTime.now,
       _createId = createId ?? _defaultId;

  final AppDatabase database;
  final AuthenticationRepository authentication;
  final DateTime Function() _clock;
  final String Function() _createId;

  Future<List<DutyLessEntry>> listOutletEntries(String outletId) {
    return (database.select(database.dutyLessEntries)
          ..where((e) => e.outletId.equals(outletId))
          ..orderBy([(e) => OrderingTerm.desc(e.recordedAt)]))
        .get();
  }

  Future<List<DutyLessAuditEvent>> history(String entryId) {
    return (database.select(database.dutyLessAuditEvents)
          ..where((e) => e.dutyLessEntryId.equals(entryId))
          ..orderBy([(e) => OrderingTerm.asc(e.occurredAt)]))
        .get();
  }

  Future<int> pendingBalancePaise(String employeeId) async {
    final entries =
        await (database.select(database.dutyLessEntries)..where(
              (e) =>
                  e.employeeId.equals(employeeId) & e.status.equals('PENDING'),
            ))
            .get();
    return entries.fold<int>(0, (sum, entry) => sum + entry.amountPaise);
  }

  Future<DutyLessEntry> updateStatus({
    required AuthenticatedSession? actor,
    required String entryId,
    required String status,
    required String reason,
  }) async {
    const allowed = {'PENDING', 'RECOVERED', 'WAIVED', 'ADJUSTED'};
    if (!allowed.contains(status)) {
      throw ArgumentError('Duty Less status is invalid.');
    }
    final normalizedReason = reason.trim();
    if (normalizedReason.isEmpty) {
      throw ArgumentError('A reason is required to change Duty Less status.');
    }
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageDutyLess,
    );
    final editor = actor!;
    return database.transaction(() async {
      await verifyActorInTransaction(database, editor, {
        AppRole.owner,
        AppRole.manager,
        AppRole.accountant,
      });
      final entry = await (database.select(
        database.dutyLessEntries,
      )..where((e) => e.id.equals(entryId))).getSingleOrNull();
      if (entry == null || entry.outletId != editor.outletId) {
        throw StateError('Duty Less entry was not found for this outlet.');
      }
      if (entry.status == status) {
        throw StateError('Duty Less status is unchanged.');
      }
      await (database.update(
        database.dutyLessEntries,
      )..where((e) => e.id.equals(entryId))).write(
        DutyLessEntriesCompanion(
          status: Value(status),
          reason: Value(normalizedReason),
        ),
      );
      await database
          .into(database.dutyLessAuditEvents)
          .insert(
            DutyLessAuditEventsCompanion.insert(
              id: _createId(),
              dutyLessEntryId: entryId,
              outletId: entry.outletId,
              previousStatus: Value(entry.status),
              newStatus: status,
              amountPaise: entry.amountPaise,
              reason: normalizedReason,
              actorAccountId: editor.accountId,
              actorRole: editor.role.name,
              occurredAt: _clock(),
            ),
          );
      return (database.select(
        database.dutyLessEntries,
      )..where((e) => e.id.equals(entryId))).getSingle();
    });
  }

  static String _defaultId() =>
      'duty_less_${DateTime.now().microsecondsSinceEpoch}';
}
