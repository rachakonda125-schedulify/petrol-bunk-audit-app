import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'repository_authorization.dart';

class ProductPriceRepository {
  ProductPriceRepository(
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

  Future<ProductPrice> createPrice({
    required AuthenticatedSession? actor,
    required String productId,
    required int pricePaisePerLitre,
    DateTime? effectiveAt,
  }) async {
    if (pricePaisePerLitre <= 0) {
      throw ArgumentError('Product price must be greater than zero.');
    }
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageProductPrices,
    );
    final editor = actor!;
    final at = effectiveAt ?? _clock();
    return database.transaction(() async {
      await verifyActorInTransaction(database, editor, {
        AppRole.owner,
        AppRole.manager,
      });
      final product = await (database.select(
        database.products,
      )..where((p) => p.id.equals(productId))).getSingleOrNull();
      if (product == null) throw StateError('Product was not found.');
      final price = ProductPricesCompanion.insert(
        id: _createId(),
        outletId: editor.outletId,
        productId: productId,
        pricePaisePerLitre: pricePaisePerLitre,
        effectiveAt: at,
        actorAccountId: editor.accountId,
      );
      await database.into(database.productPrices).insert(price);
      return (database.select(
        database.productPrices,
      )..where((p) => p.id.equals(price.id.value))).getSingle();
    });
  }

  Future<ProductPrice?> resolvePrice({
    required AuthenticatedSession? actor,
    required String outletId,
    required String productId,
    required DateTime at,
  }) async {
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.viewProductPrices,
    );
    final reader = actor!;
    if (reader.outletId != outletId) {
      throw StateError('Prices cannot be read across outlets.');
    }
    await database.transaction(() async {
      await verifyActorInTransaction(database, reader, AppRole.values.toSet());
    });
    return (database.select(database.productPrices)
          ..where(
            (p) =>
                p.outletId.equals(outletId) &
                p.productId.equals(productId) &
                p.effectiveAt.isSmallerOrEqualValue(at),
          )
          ..orderBy([
            (p) => OrderingTerm.desc(p.effectiveAt),
            (p) => OrderingTerm.desc(p.id),
          ])
          ..limit(1))
        .getSingleOrNull();
  }

  static String _defaultId() =>
      'price-${DateTime.now().microsecondsSinceEpoch}';
}
