import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import '../domain/business_day.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'repository_authorization.dart';

class TankRepository {
  TankRepository(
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

  Future<Tank> createTank({
    required AuthenticatedSession? actor,
    required String id,
    required int tankNumber,
    required String productId,
    required int capacityMilliLitres,
  }) async {
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageTanks,
    );
    if (tankNumber < 1) throw ArgumentError('Tank number must be positive.');
    if (capacityMilliLitres <= 0) {
      throw ArgumentError('Tank capacity must be greater than zero.');
    }
    if (!catalogProductIds.contains(productId)) {
      throw ArgumentError('Select Regular Petrol, Power/Speed Petrol or Diesel.');
    }
    final editor = actor!;
    return database.transaction(() async {
      await verifyActorInTransaction(database, editor, {
        AppRole.owner,
        AppRole.manager,
      });
      final existing = await getActiveTanks(editor.outletId);
      if (existing.length >= 5) {
        throw StateError('An outlet can have at most five active tanks.');
      }
      final product = await (database.select(
        database.products,
      )..where((p) => p.id.equals(productId))).getSingle();
      final now = _clock();
      await database
          .into(database.tanks)
          .insert(
            TanksCompanion.insert(
              id: id,
              outletId: editor.outletId,
              tankNumber: tankNumber,
              productId: product.id,
              productCategory: product.fuelCategory,
              capacityMilliLitres: capacityMilliLitres,
              createdByAccountId: editor.accountId,
              createdAt: now,
            ),
          );
      await database
          .into(database.tankAuditEvents)
          .insert(
            TankAuditEventsCompanion.insert(
              id: _createId(),
              tankId: id,
              actorAccountId: editor.accountId,
              eventType: 'TANK_CREATED',
              details: Value(
                'Tank $tankNumber assigned to ${product.displayName}.',
              ),
              occurredAt: now,
            ),
          );
      return (database.select(
        database.tanks,
      )..where((t) => t.id.equals(id))).getSingle();
    });
  }

  Future<List<Tank>> getActiveTanks(String outletId) {
    return (database.select(database.tanks)
          ..where((t) => t.outletId.equals(outletId) & t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.tankNumber)]))
        .get();
  }

  static String _defaultId() =>
      'tank_event_${DateTime.now().microsecondsSinceEpoch}';
}
