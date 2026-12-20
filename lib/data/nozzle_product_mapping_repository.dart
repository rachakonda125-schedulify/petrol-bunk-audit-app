import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'repository_authorization.dart';

class NozzleProductMappingRepository {
  NozzleProductMappingRepository(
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

  Future<void> classifyLegacyMsNozzle({
    required AuthenticatedSession? actor,
    required String nozzleId,
    required String productId,
  }) async {
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageNozzleProductMapping,
    );
    final owner = actor!;
    await database.transaction(() async {
      await verifyActorInTransaction(database, owner, {AppRole.owner});
      final nozzle = await _loadNozzle(nozzleId, owner.outletId);
      if (!nozzle.isActive || nozzle.fuelType != 'MS') {
        throw StateError('Only an active legacy MS nozzle can be classified.');
      }
      if (nozzle.productId != null) {
        throw StateError('This nozzle already has a product classification.');
      }
      final product = await _loadCompatibleProduct(productId, nozzle.fuelType);
      final now = _clock();
      await database
          .into(database.nozzleProductMappingEvents)
          .insert(
            NozzleProductMappingEventsCompanion.insert(
              id: _createId(),
              nozzleId: nozzle.id,
              previousProductId: const Value(null),
              productId: product.id,
              actorAccountId: Value(owner.accountId),
              reason: const Value(null),
              actorRole: Value(owner.role.name.toUpperCase()),
              eventSource: 'OWNER_INITIAL_CLASSIFICATION',
              occurredAt: now,
            ),
          );
      final changed =
          await (database.update(database.nozzles)
                ..where((n) => n.id.equals(nozzleId) & n.productId.isNull()))
              .write(NozzlesCompanion(productId: Value(product.id)));
      if (changed != 1) {
        throw StateError('Nozzle classification changed concurrently.');
      }
    });
  }

  Future<void> correctProductMapping({
    required AuthenticatedSession? actor,
    required String nozzleId,
    required String productId,
    required String reason,
  }) async {
    final normalizedReason = reason.trim();
    if (normalizedReason.isEmpty) {
      throw ArgumentError(
        'A reason is required for a product mapping correction.',
      );
    }
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageNozzleProductMapping,
    );
    final owner = actor!;
    await database.transaction(() async {
      await verifyActorInTransaction(database, owner, {AppRole.owner});
      final nozzle = await _loadNozzle(nozzleId, owner.outletId);
      if (!nozzle.isActive || nozzle.productId == null) {
        throw StateError('An active classified nozzle is required.');
      }
      final product = await _loadCompatibleProduct(productId, nozzle.fuelType);
      if (product.id == nozzle.productId) {
        throw StateError('The nozzle already uses this product.');
      }
      await database
          .into(database.nozzleProductMappingEvents)
          .insert(
            NozzleProductMappingEventsCompanion.insert(
              id: _createId(),
              nozzleId: nozzle.id,
              previousProductId: Value(nozzle.productId),
              productId: product.id,
              actorAccountId: Value(owner.accountId),
              reason: Value(normalizedReason),
              actorRole: Value(owner.role.name.toUpperCase()),
              eventSource: 'OWNER_CORRECTION',
              occurredAt: _clock(),
            ),
          );
      final changed =
          await (database.update(database.nozzles)..where(
                (n) =>
                    n.id.equals(nozzleId) &
                    n.productId.equals(nozzle.productId!),
              ))
              .write(NozzlesCompanion(productId: Value(product.id)));
      if (changed != 1) {
        throw StateError('Nozzle mapping changed concurrently.');
      }
    });
  }

  Future<Nozzle> _loadNozzle(String id, String outletId) async {
    final nozzle =
        await (database.select(database.nozzles)
              ..where((n) => n.id.equals(id) & n.outletId.equals(outletId)))
            .getSingleOrNull();
    if (nozzle == null) {
      throw StateError('Nozzle does not belong to this outlet.');
    }
    return nozzle;
  }

  Future<Product> _loadCompatibleProduct(String id, String category) async {
    final product =
        await (database.select(database.products)
              ..where((p) => p.id.equals(id) & p.fuelCategory.equals(category)))
            .getSingleOrNull();
    if (product == null) {
      throw StateError('Product category does not match the nozzle fuel type.');
    }
    return product;
  }

  static String _defaultId() =>
      'nozzle-map-${DateTime.now().microsecondsSinceEpoch}';
}
