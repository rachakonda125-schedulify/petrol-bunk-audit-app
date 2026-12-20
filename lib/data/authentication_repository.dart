import 'dart:async';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../domain/app_role.dart';
import 'app_database.dart';
import 'credential_security.dart';

class OwnerAccountSetup {
  const OwnerAccountSetup({
    required this.accountId,
    required this.displayName,
    required this.mobileNumber,
    required this.email,
    required this.credential,
  });

  final String accountId;
  final String displayName;
  final String mobileNumber;
  final String email;
  final HashedCredential credential;
}

class AuthenticatedSession {
  AuthenticatedSession._({
    required this.accountId,
    required this.outletId,
    required this.displayName,
    required this.mobileNumber,
    required this.role,
    required this._sessionToken,
  });

  final String accountId;
  final String outletId;
  final String displayName;
  final String mobileNumber;
  final AppRole role;
  final String _sessionToken;

  bool allows(AppPermission permission) =>
      _sessionToken.isNotEmpty && AppRolePermissions.allows(role, permission);
}

class PermissionGuard {
  static void require(AuthenticatedSession? session, AppPermission permission) {
    if (session == null || !session.allows(permission)) {
      throw StateError('This account is not authorized for this operation.');
    }
  }
}

class AuthenticationRepository {
  AuthenticationRepository(
    this.database, {
    CredentialSecurity? credentialSecurity,
    Random? secureRandom,
    DateTime Function()? clock,
  }) : _credentialSecurity = credentialSecurity ?? CredentialSecurity(),
       _secureRandom = secureRandom ?? Random.secure(),
       _clock = clock ?? DateTime.now;

  final AppDatabase database;
  final CredentialSecurity _credentialSecurity;
  final Random _secureRandom;
  final DateTime Function() _clock;
  final Map<String, Future<void>> _loginQueues = {};

  static const int maxFailedLoginAttempts = 5;
  static const Duration lockoutDuration = Duration(minutes: 15);

  static bool isValidManagerPin(String value) =>
      RegExp(r'^[0-9]{8}$').hasMatch(value);

  AuthenticatedSession? _currentSession;
  AuthenticatedSession? get currentSession => _currentSession;

  Future<HashedCredential> hashCredential(String secret) =>
      _credentialSecurity.hash(secret);

  Future<AuthenticatedSession> signInOwner({
    required String mobileNumber,
    required String password,
  }) => _signIn(mobileNumber, password, AppRole.owner);

  Future<AuthenticatedSession> signInManager({
    required String mobileNumber,
    required String pin,
  }) async {
    if (!isValidManagerPin(pin)) {
      throw ArgumentError('Manager PIN must be exactly 8 digits.');
    }
    return _signIn(mobileNumber, pin, AppRole.manager);
  }

  Future<AuthenticatedSession> signInAccountant({
    required String mobileNumber,
    required String credential,
  }) => _signIn(mobileNumber, credential, AppRole.accountant);

  Future<AuthenticatedSession> signInPumpOperator({
    required String mobileNumber,
    required String credential,
  }) => _signIn(mobileNumber, credential, AppRole.pumpOperator);

  Future<AuthenticatedSession> _signIn(
    String mobileNumber,
    String secret,
    AppRole expectedRole,
  ) {
    final mobile = mobileNumber.trim();
    return _serializeLogin(
      mobile,
      () => _signInSerialized(mobile, secret, expectedRole),
    );
  }

  Future<T> _serializeLogin<T>(String key, Future<T> Function() action) async {
    final previous = _loginQueues[key] ?? Future<void>.value();
    final release = Completer<void>();
    final tail = release.future;
    _loginQueues[key] = tail;
    await previous;
    try {
      return await action();
    } finally {
      release.complete();
      if (identical(_loginQueues[key], tail)) _loginQueues.remove(key);
    }
  }

  Future<AuthenticatedSession> _signInSerialized(
    String mobile,
    String secret,
    AppRole expectedRole,
  ) async {
    final account = await (database.select(
      database.accounts,
    )..where((a) => a.mobileNumber.equals(mobile))).getSingleOrNull();
    if (account == null ||
        account.role != expectedRole.name ||
        !account.isActive) {
      throw StateError('Mobile number or credentials are invalid.');
    }

    final now = _clock();
    if (account.lockedUntil != null && account.lockedUntil!.isAfter(now)) {
      throw StateError('Sign-in is temporarily locked. Try again later.');
    }

    final valid = await _credentialSecurity.verify(
      secret,
      expectedHash: account.credentialHash,
      salt: account.credentialSalt,
    );
    if (!valid) {
      final updatedRows = await database.transaction(
        () => database.customUpdate(
          'UPDATE accounts '
          'SET failed_login_attempts = failed_login_attempts + 1, '
          'locked_until = CASE '
          'WHEN failed_login_attempts + 1 >= ? THEN ? ELSE NULL END '
          'WHERE id = ? AND role = ? AND is_active = 1 '
          'AND credential_hash = ? AND credential_salt = ? '
          'AND (locked_until IS NULL OR locked_until <= ?)',
          variables: [
            Variable.withInt(maxFailedLoginAttempts),
            Variable<DateTime>(now.add(lockoutDuration)),
            Variable<String>(account.id),
            Variable<String>(expectedRole.name),
            Variable<String>(account.credentialHash),
            Variable<String>(account.credentialSalt),
            Variable<DateTime>(now),
          ],
          updates: {database.accounts},
        ),
      );
      if (updatedRows == 0) {
        final latest = await (database.select(
          database.accounts,
        )..where((a) => a.id.equals(account.id))).getSingleOrNull();
        if (latest?.lockedUntil != null &&
            latest!.lockedUntil!.isAfter(_clock())) {
          throw StateError('Sign-in is temporarily locked. Try again later.');
        }
      }
      throw StateError('Mobile number or credentials are invalid.');
    }

    final unlockedRows = await database.transaction(
      () => database.customUpdate(
        'UPDATE accounts SET failed_login_attempts = 0, locked_until = NULL '
        'WHERE id = ? AND role = ? AND is_active = 1 '
        'AND credential_hash = ? AND credential_salt = ? '
        'AND (locked_until IS NULL OR locked_until <= ?)',
        variables: [
          Variable<String>(account.id),
          Variable<String>(expectedRole.name),
          Variable<String>(account.credentialHash),
          Variable<String>(account.credentialSalt),
          Variable<DateTime>(now),
        ],
        updates: {database.accounts},
      ),
    );
    if (unlockedRows == 0) {
      final latest = await (database.select(
        database.accounts,
      )..where((a) => a.id.equals(account.id))).getSingleOrNull();
      if (latest?.lockedUntil != null &&
          latest!.lockedUntil!.isAfter(_clock())) {
        throw StateError('Sign-in is temporarily locked. Try again later.');
      }
      throw StateError('Mobile number or credentials are invalid.');
    }

    final outletId = account.outletId;
    if (outletId == null || outletId.isEmpty) {
      throw StateError('This account is not linked to an outlet.');
    }
    final session = AuthenticatedSession._(
      accountId: account.id,
      outletId: outletId,
      displayName: account.displayName,
      mobileNumber: account.mobileNumber,
      role: expectedRole,
      sessionToken: _newId('session'),
    );
    _currentSession = session;
    return session;
  }

  Future<void> signOut() async {
    _currentSession = null;
  }

  Future<void> requirePermission(
    AuthenticatedSession? session,
    AppPermission permission,
  ) async {
    await requireActiveSession(session);
    PermissionGuard.require(session, permission);
  }

  Future<void> requireActiveSession(AuthenticatedSession? session) async {
    if (session == null) {
      throw StateError('This authenticated session is no longer active.');
    }
    final authenticatedSession = session;
    if (!identical(authenticatedSession, _currentSession)) {
      throw StateError('This authenticated session is no longer active.');
    }
    final account =
        await (database.select(database.accounts)
              ..where((a) => a.id.equals(authenticatedSession.accountId)))
            .getSingleOrNull();
    if (account == null ||
        !account.isActive ||
        account.outletId != authenticatedSession.outletId ||
        account.role != authenticatedSession.role.name) {
      _currentSession = null;
      throw StateError('This authenticated session is no longer active.');
    }
  }

  Future<bool> isSessionActive(AuthenticatedSession? session) async {
    try {
      await requireActiveSession(session);
      return true;
    } on StateError {
      return false;
    }
  }

  Future<void> createManager({
    required AuthenticatedSession? actor,
    required String id,
    required String displayName,
    required String mobileNumber,
    required String initialPin,
  }) async {
    await requirePermission(actor, AppPermission.manageManagerAccounts);
    final owner = actor!;
    final mobile = mobileNumber.trim();
    final name = displayName.trim();
    if (name.isEmpty || mobile.isEmpty || !isValidManagerPin(initialPin)) {
      throw ArgumentError(
        'Manager name, mobile number, and an 8-digit PIN are required.',
      );
    }
    final credential = await _credentialSecurity.hash(initialPin);
    final now = _clock();
    await database.transaction(() async {
      await requirePermission(actor, AppPermission.manageManagerAccounts);
      await database
          .into(database.accounts)
          .insert(
            AccountsCompanion.insert(
              id: id,
              outletId: Value(owner.outletId),
              displayName: name,
              mobileNumber: mobile,
              email: const Value.absent(),
              role: AppRole.manager.name,
              credentialHash: credential.hash,
              credentialSalt: credential.salt,
              createdByAccountId: Value(owner.accountId),
              createdAt: now,
            ),
          );
      await _writeAudit(
        accountId: id,
        actorId: owner.accountId,
        eventType: 'MANAGER_CREATED',
        at: now,
      );
    });
  }

  Future<void> createPumpOperator({
    required AuthenticatedSession? actor,
    required String id,
    required String displayName,
    required String mobileNumber,
    required String initialCredential,
  }) async {
    await requirePermission(actor, AppPermission.managePumpOperatorAccounts);
    final owner = actor!;
    final name = displayName.trim();
    final mobile = mobileNumber.trim();
    if (name.isEmpty || mobile.isEmpty || initialCredential.isEmpty) {
      throw ArgumentError(
        'Pump Operator name, mobile number, and initial credential are required.',
      );
    }
    final credential = await _credentialSecurity.hash(initialCredential);
    final now = _clock();
    await database.transaction(() async {
      await requirePermission(actor, AppPermission.managePumpOperatorAccounts);
      await database
          .into(database.accounts)
          .insert(
            AccountsCompanion.insert(
              id: id,
              outletId: Value(owner.outletId),
              displayName: name,
              mobileNumber: mobile,
              email: const Value.absent(),
              role: AppRole.pumpOperator.name,
              credentialHash: credential.hash,
              credentialSalt: credential.salt,
              createdByAccountId: Value(owner.accountId),
              createdAt: now,
            ),
          );
      await _writeAudit(
        accountId: id,
        actorId: owner.accountId,
        eventType: 'PUMP_OPERATOR_CREATED',
        at: now,
      );
    });
  }

  Future<void> deactivatePumpOperator({
    required AuthenticatedSession? actor,
    required String pumpOperatorId,
  }) async {
    await requirePermission(actor, AppPermission.managePumpOperatorAccounts);
    final owner = actor!;
    final now = _clock();
    await database.transaction(() async {
      await requirePermission(actor, AppPermission.managePumpOperatorAccounts);
      final operator = await _ownedPumpOperator(owner, pumpOperatorId);
      if (!operator.isActive) {
        throw StateError('Pump Operator account is already inactive.');
      }
      await (database.update(
        database.accounts,
      )..where((a) => a.id.equals(operator.id))).write(
        AccountsCompanion(
          isActive: const Value(false),
          deactivatedAt: Value(now),
        ),
      );
      await _writeAudit(
        accountId: operator.id,
        actorId: owner.accountId,
        eventType: 'PUMP_OPERATOR_DEACTIVATED',
        at: now,
      );
      if (_currentSession?.accountId == operator.id) _currentSession = null;
    });
  }

  Future<List<Account>> getPumpOperators({
    required AuthenticatedSession? actor,
    bool activeOnly = false,
  }) async {
    await requirePermission(actor, AppPermission.viewPumpOperatorAccounts);
    final ownerOrManager = actor!;
    return database.transaction(() async {
      await requirePermission(actor, AppPermission.viewPumpOperatorAccounts);
      return (database.select(database.accounts)
            ..where((a) {
              final outletAndRole =
                  a.outletId.equals(ownerOrManager.outletId) &
                  a.role.equals(AppRole.pumpOperator.name);
              return activeOnly
                  ? outletAndRole & a.isActive.equals(true)
                  : outletAndRole;
            })
            ..orderBy([(a) => OrderingTerm.asc(a.displayName)]))
          .get();
    });
  }

  Future<Account> _ownedPumpOperator(
    AuthenticatedSession owner,
    String id,
  ) async {
    final operator =
        await (database.select(database.accounts)..where(
              (a) =>
                  a.id.equals(id) &
                  a.outletId.equals(owner.outletId) &
                  a.role.equals(AppRole.pumpOperator.name),
            ))
            .getSingleOrNull();
    if (operator == null) throw StateError('Pump Operator account not found.');
    return operator;
  }

  Future<void> resetManagerPin({
    required AuthenticatedSession? actor,
    required String managerId,
    required String newPin,
  }) async {
    await requirePermission(actor, AppPermission.manageManagerAccounts);
    if (!isValidManagerPin(newPin)) {
      throw ArgumentError('Manager PIN must be exactly 8 digits.');
    }
    final manager = await _ownedManager(actor!, managerId);
    if (!manager.isActive) throw StateError('Manager account is inactive.');
    final credential = await _credentialSecurity.hash(newPin);
    final now = _clock();
    await database.transaction(() async {
      await requirePermission(actor, AppPermission.manageManagerAccounts);
      final currentManager = await _ownedManager(actor, managerId);
      if (!currentManager.isActive) {
        throw StateError('Manager account is inactive.');
      }
      await (database.update(
        database.accounts,
      )..where((a) => a.id.equals(manager.id))).write(
        AccountsCompanion(
          credentialHash: Value(credential.hash),
          credentialSalt: Value(credential.salt),
          failedLoginAttempts: const Value(0),
          lockedUntil: const Value(null),
        ),
      );
      await _writeAudit(
        accountId: manager.id,
        actorId: actor.accountId,
        eventType: 'MANAGER_PIN_RESET',
        at: now,
      );
    });
  }

  Future<void> deactivateManager({
    required AuthenticatedSession? actor,
    required String managerId,
  }) async {
    await requirePermission(actor, AppPermission.manageManagerAccounts);
    final now = _clock();
    await database.transaction(() async {
      await requirePermission(actor, AppPermission.manageManagerAccounts);
      final manager = await _ownedManager(actor!, managerId);
      if (!manager.isActive) {
        throw StateError('Manager account is already inactive.');
      }
      await (database.update(
        database.accounts,
      )..where((a) => a.id.equals(manager.id))).write(
        AccountsCompanion(
          isActive: const Value(false),
          deactivatedAt: Value(now),
        ),
      );
      await _writeAudit(
        accountId: manager.id,
        actorId: actor.accountId,
        eventType: 'MANAGER_DEACTIVATED',
        at: now,
      );
      if (_currentSession?.accountId == manager.id) _currentSession = null;
    });
  }

  Future<List<Account>> getManagers({
    required AuthenticatedSession? actor,
  }) async {
    await requirePermission(actor, AppPermission.manageManagerAccounts);
    return (database.select(database.accounts)
          ..where(
            (a) =>
                a.outletId.equals(actor!.outletId) &
                a.role.equals(AppRole.manager.name),
          )
          ..orderBy([(a) => OrderingTerm.asc(a.displayName)]))
        .get();
  }

  Future<List<AccountAuditEvent>> getAccountAudit({
    required AuthenticatedSession? actor,
    required String accountId,
  }) async {
    await requirePermission(actor, AppPermission.manageManagerAccounts);
    await _ownedManager(actor!, accountId);
    return (database.select(database.accountAuditEvents)
          ..where((e) => e.accountId.equals(accountId))
          ..orderBy([(e) => OrderingTerm.asc(e.occurredAt)]))
        .get();
  }

  Future<Account> _ownedManager(AuthenticatedSession actor, String id) async {
    final manager =
        await (database.select(database.accounts)..where(
              (a) =>
                  a.id.equals(id) &
                  a.outletId.equals(actor.outletId) &
                  a.role.equals(AppRole.manager.name),
            ))
            .getSingleOrNull();
    if (manager == null) throw StateError('Manager account not found.');
    return manager;
  }

  Future<void> _writeAudit({
    required String accountId,
    required String actorId,
    required String eventType,
    required DateTime at,
  }) async {
    await database
        .into(database.accountAuditEvents)
        .insert(
          AccountAuditEventsCompanion.insert(
            id: _newId('account_event'),
            accountId: accountId,
            actorAccountId: actorId,
            eventType: eventType,
            occurredAt: at,
          ),
        );
  }

  /// dart2js evaluates `1 << 32` as 0, and `Random.nextInt(0)` throws.
  /// `1 << 31` stays a positive bound on Flutter Web, Android, and the Dart VM.
  @visibleForTesting
  static const int idRandomBound = 1 << 31;

  @visibleForTesting
  String generateId(String prefix) => _newId(prefix);

  String _newId(String prefix) =>
      '${prefix}_${_clock().microsecondsSinceEpoch}_${_secureRandom.nextInt(idRandomBound)}';
}
