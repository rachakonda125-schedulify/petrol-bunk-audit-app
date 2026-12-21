import 'package:drift/drift.dart';

import 'app_database.dart';
import 'credential_security.dart';

class AdminSession {
  const AdminSession({
    required this.adminId,
    required this.displayName,
    required this.role,
  });

  final String adminId;
  final String displayName;
  final String role;
}

class AdminRepository {
  AdminRepository(
    this.database, {
    CredentialSecurity? credentialSecurity,
    DateTime Function()? clock,
    String Function()? createId,
  }) : _security = credentialSecurity ?? CredentialSecurity(),
       _clock = clock ?? DateTime.now,
       _createId = createId ?? _defaultId;

  final AppDatabase database;
  final CredentialSecurity _security;
  final DateTime Function() _clock;
  final String Function() _createId;
  AdminSession? currentSession;

  Future<AdminAccount> createAdmin({
    required AdminSession? actor,
    required String id,
    required String displayName,
    required String email,
    required String password,
    String role = 'ADMIN',
  }) async {
    if (actor == null || actor.role != 'SUPER_ADMIN') {
      throw StateError('Super Admin authorization is required.');
    }
    final hashed = await _security.hash(password);
    await database
        .into(database.adminAccounts)
        .insert(
          AdminAccountsCompanion.insert(
            id: id,
            displayName: displayName.trim(),
            email: email.trim().toLowerCase(),
            credentialHash: hashed.hash,
            credentialSalt: hashed.salt,
            role: role,
            createdAt: _clock(),
          ),
        );
    return (database.select(
      database.adminAccounts,
    )..where((a) => a.id.equals(id))).getSingle();
  }

  Future<AdminAccount> bootstrapSuperAdmin({
    required String id,
    required String displayName,
    required String email,
    required String password,
  }) async {
    final existing = await database.select(database.adminAccounts).get();
    if (existing.isNotEmpty) {
      throw StateError('An administrator already exists.');
    }
    final hashed = await _security.hash(password);
    await database
        .into(database.adminAccounts)
        .insert(
          AdminAccountsCompanion.insert(
            id: id,
            displayName: displayName,
            email: email.trim().toLowerCase(),
            credentialHash: hashed.hash,
            credentialSalt: hashed.salt,
            role: 'SUPER_ADMIN',
            createdAt: _clock(),
          ),
        );
    return (database.select(
      database.adminAccounts,
    )..where((a) => a.id.equals(id))).getSingle();
  }

  Future<AdminSession> signIn({
    required String email,
    required String password,
  }) async {
    final admin =
        await (database.select(database.adminAccounts)..where(
              (a) => a.email.equals(email.trim().toLowerCase()),
            ))
            .getSingleOrNull();
    if (admin == null || !admin.isActive) {
      throw StateError('Administrator credentials are invalid.');
    }
    final ok = await _security.verify(
      password,
      expectedHash: admin.credentialHash,
      salt: admin.credentialSalt,
    );
    if (!ok) throw StateError('Administrator credentials are invalid.');
    currentSession = AdminSession(
      adminId: admin.id,
      displayName: admin.displayName,
      role: admin.role,
    );
    return currentSession!;
  }

  Future<void> setOutletStatus({
    required AdminSession? actor,
    required String outletId,
    required String status,
    required String reason,
  }) async {
    _requireAdmin(actor);
    const allowed = {'ACTIVE', 'SUSPENDED', 'FROZEN'};
    if (!allowed.contains(status)) {
      throw ArgumentError('Outlet status is invalid.');
    }
    if (reason.trim().isEmpty) {
      throw ArgumentError('A reason is required.');
    }
    final previous = await (database.select(
      database.outletControls,
    )..where((c) => c.outletId.equals(outletId))).getSingleOrNull();
    final now = _clock();
    await database
        .into(database.outletControls)
        .insertOnConflictUpdate(
          OutletControlsCompanion.insert(
            outletId: outletId,
            operationalStatus: status,
            reason: Value(reason.trim()),
            updatedAt: now,
          ),
        );
    if (status == 'SUSPENDED') {
      await (database.update(
        database.outletSubscriptions,
      )..where((s) => s.outletId.equals(outletId))).write(
        OutletSubscriptionsCompanion(
          status: const Value('SUSPENDED'),
          updatedAt: Value(now),
        ),
      );
    }
    await _audit(
      actor: actor!,
      outletId: outletId,
      action: 'SET_OUTLET_STATUS',
      reason: reason,
      previous: previous?.operationalStatus,
      next: status,
    );
  }

  Future<List<Outlet>> listOutlets(AdminSession? actor) async {
    _requireAdmin(actor);
    return database.select(database.outlets).get();
  }

  Future<List<AdminAuditEvent>> auditLog(AdminSession? actor) async {
    _requireAdmin(actor);
    return (database.select(database.adminAuditEvents)
          ..orderBy([(e) => OrderingTerm.desc(e.occurredAt)]))
        .get();
  }

  Future<Map<String, Object?>> health(AdminSession? actor) async {
    _requireAdmin(actor);
    return {
      'outlets': (await database.select(database.outlets).get()).length,
      'subscriptions':
          (await database.select(database.outletSubscriptions).get()).length,
      'failedPayments': (await (database.select(
        database.paymentOrders,
      )..where((o) => o.status.equals('FAILED'))).get()).length,
      'schemaVersion': database.schemaVersion,
    };
  }

  void _requireAdmin(AdminSession? actor) {
    if (actor == null || currentSession?.adminId != actor.adminId) {
      throw StateError('Administrator authorization is required.');
    }
  }

  Future<void> _audit({
    required AdminSession actor,
    required String? outletId,
    required String action,
    required String reason,
    required String? previous,
    required String? next,
  }) {
    return database
        .into(database.adminAuditEvents)
        .insert(
          AdminAuditEventsCompanion.insert(
            id: _createId(),
            adminId: actor.adminId,
            targetOutletId: Value(outletId),
            action: action,
            reason: reason.trim(),
            previousState: Value(previous),
            newState: Value(next),
            occurredAt: _clock(),
          ),
        );
  }

  static String _defaultId() =>
      'admin_${DateTime.now().microsecondsSinceEpoch}';
}
