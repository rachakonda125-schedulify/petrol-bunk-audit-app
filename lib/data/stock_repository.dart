import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import '../domain/business_day.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'dip_reading_repository.dart';
import 'repository_authorization.dart';

class TankStockSnapshot {
  const TankStockSnapshot({
    required this.tank,
    required this.actualMilliLitres,
    required this.lastDipAt,
    required this.missingDip,
  });

  final Tank tank;
  final int? actualMilliLitres;
  final DateTime? lastDipAt;
  final bool missingDip;
}

class ProductStockSnapshot {
  const ProductStockSnapshot({
    required this.productId,
    required this.actualMilliLitres,
    required this.missingDip,
    required this.tanks,
  });

  final String productId;
  final int? actualMilliLitres;
  final bool missingDip;
  final List<TankStockSnapshot> tanks;
}

class StockVarianceSnapshot {
  const StockVarianceSnapshot({
    required this.productId,
    required this.expectedMilliLitres,
    required this.actualMilliLitres,
    required this.differenceMilliLitres,
    required this.differencePercent,
    required this.incomplete,
  });

  final String productId;
  final int? expectedMilliLitres;
  final int? actualMilliLitres;
  final int? differenceMilliLitres;
  final double? differencePercent;
  final bool incomplete;
}

class StockRepository {
  StockRepository(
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

  Future<void> recordReceipt({
    required AuthenticatedSession? actor,
    required String tankId,
    required int quantityMilliLitres,
    String? notes,
  }) async {
    if (quantityMilliLitres <= 0) {
      throw ArgumentError('Receipt quantity must be greater than zero.');
    }
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageStock,
    );
    final editor = actor!;
    await database.transaction(() async {
      await verifyActorInTransaction(database, editor, {
        AppRole.owner,
        AppRole.manager,
      });
      final tank = await _requireTank(editor, tankId);
      await database
          .into(database.tankReceipts)
          .insert(
            TankReceiptsCompanion.insert(
              id: _createId(),
              outletId: editor.outletId,
              tankId: tank.id,
              productId: tank.productId,
              quantityMilliLitres: quantityMilliLitres,
              actorAccountId: editor.accountId,
              receivedAt: _clock(),
              notes: Value(notes?.trim()),
            ),
          );
    });
  }

  Future<void> recordAdjustment({
    required AuthenticatedSession? actor,
    required String tankId,
    required int quantityMilliLitres,
    required String reason,
  }) async {
    final normalizedReason = reason.trim();
    if (normalizedReason.isEmpty) {
      throw ArgumentError('An adjustment reason is required.');
    }
    if (quantityMilliLitres == 0) {
      throw ArgumentError('Adjustment quantity cannot be zero.');
    }
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageStock,
    );
    final editor = actor!;
    await database.transaction(() async {
      await verifyActorInTransaction(database, editor, {
        AppRole.owner,
        AppRole.manager,
      });
      final tank = await _requireTank(editor, tankId);
      await database
          .into(database.stockAdjustments)
          .insert(
            StockAdjustmentsCompanion.insert(
              id: _createId(),
              outletId: editor.outletId,
              tankId: tank.id,
              productId: tank.productId,
              quantityMilliLitres: quantityMilliLitres,
              reason: normalizedReason,
              actorAccountId: editor.accountId,
              adjustedAt: _clock(),
            ),
          );
    });
  }

  Future<List<ProductStockSnapshot>> currentStock(String outletId) async {
    final tanks = await (database.select(database.tanks)
          ..where((t) => t.outletId.equals(outletId) & t.isActive.equals(true)))
        .get();
    final dips = DipReadingRepository(database, authentication);
    final byProduct = <String, List<TankStockSnapshot>>{
      for (final id in catalogProductIds) id: [],
    };
    for (final tank in tanks) {
      final latest = await _latestEffectiveDip(dips, tank.id);
      byProduct
          .putIfAbsent(tank.productId, () => [])
          .add(
            TankStockSnapshot(
              tank: tank,
              actualMilliLitres: latest?.milliLitres,
              lastDipAt: latest?.recordedAt,
              missingDip: latest == null,
            ),
          );
    }
    return [
      for (final productId in catalogProductIds)
        ProductStockSnapshot(
          productId: productId,
          tanks: byProduct[productId] ?? const [],
          missingDip:
              (byProduct[productId] ?? const []).isEmpty ||
              (byProduct[productId] ?? const []).any((tank) => tank.missingDip),
          actualMilliLitres: _aggregate(byProduct[productId] ?? const []),
        ),
    ];
  }

  Future<List<StockVarianceSnapshot>> previewVariance({
    required String outletId,
    DateTime? asOf,
  }) {
    return _buildVariance(outletId: outletId, asOf: asOf, persist: false);
  }

  Future<List<StockVarianceSnapshot>> reconcile({
    required AuthenticatedSession? actor,
    DateTime? asOf,
  }) async {
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageStock,
    );
    final reader = actor!;
    await verifyActorInTransaction(database, reader, {
      AppRole.owner,
      AppRole.manager,
    });
    return _buildVariance(
      outletId: reader.outletId,
      asOf: asOf,
      persist: true,
      actorAccountId: reader.accountId,
    );
  }

  Future<List<StockVarianceSnapshot>> _buildVariance({
    required String outletId,
    DateTime? asOf,
    required bool persist,
    String? actorAccountId,
  }) async {
    final outlet = await (database.select(
      database.outlets,
    )..where((o) => o.id.equals(outletId))).getSingle();
    final instant = asOf ?? _clock();
    final dayStart = BusinessDay.startOf(
      instant: instant,
      startMinutes: outlet.businessDayStartMinutes,
    );
    final dayEnd = dayStart.add(const Duration(days: 1));
    final stock = await currentStock(outletId);
    final results = <StockVarianceSnapshot>[];
    for (final product in stock) {
      final opening = await _openingStock(
        outletId,
        product.productId,
        dayStart,
      );
      final receipts = await _sumReceipts(
        outletId,
        product.productId,
        dayStart,
        dayEnd,
      );
      final sales = await _sumTankSales(
        outletId,
        product.productId,
        dayStart,
        dayEnd,
      );
      final adjustments = await _sumAdjustments(
        outletId,
        product.productId,
        dayStart,
        dayEnd,
      );
      final incomplete = opening == null || product.missingDip;
      final expected = incomplete
          ? null
          : opening + receipts - sales + adjustments;
      final actual = product.actualMilliLitres;
      final difference = expected == null || actual == null
          ? null
          : actual - expected;
      final percent = expected == null || expected == 0 || difference == null
          ? null
          : (difference / expected) * 100;
      results.add(
        StockVarianceSnapshot(
          productId: product.productId,
          expectedMilliLitres: expected,
          actualMilliLitres: actual,
          differenceMilliLitres: difference,
          differencePercent: percent,
          incomplete: incomplete,
        ),
      );
      if (persist &&
          opening != null &&
          expected != null &&
          actorAccountId != null) {
        await database
            .into(database.stockReconciliations)
            .insert(
              StockReconciliationsCompanion.insert(
                id: _createId(),
                outletId: outletId,
                productId: product.productId,
                businessDate: dayStart,
                openingMilliLitres: opening,
                receiptsMilliLitres: receipts,
                salesMilliLitres: sales,
                adjustmentsMilliLitres: adjustments,
                expectedClosingMilliLitres: expected,
                actualClosingMilliLitres: Value(actual),
                differenceMilliLitres: Value(difference),
                actorAccountId: actorAccountId,
                recordedAt: _clock(),
              ),
            );
      }
    }
    return results;
  }

  Future<List<StockReconciliation>> history(String outletId) {
    return (database.select(database.stockReconciliations)
          ..where((r) => r.outletId.equals(outletId))
          ..orderBy([(r) => OrderingTerm.desc(r.recordedAt)]))
        .get();
  }

  Future<Tank> _requireTank(AuthenticatedSession actor, String tankId) async {
    final tank =
        await (database.select(database.tanks)..where(
              (t) =>
                  t.id.equals(tankId) &
                  t.outletId.equals(actor.outletId) &
                  t.isActive.equals(true),
            ))
            .getSingleOrNull();
    if (tank == null) throw StateError('Tank is unavailable for this outlet.');
    return tank;
  }

  Future<_DipPoint?> _latestEffectiveDip(
    DipReadingRepository dips,
    String tankId, {
    DateTime? before,
  }) async {
    final query = database.select(database.dipReadings)
      ..where((d) => d.tankId.equals(tankId))
      ..orderBy([(d) => OrderingTerm.desc(d.recordedAt)])
      ..limit(1);
    if (before != null) {
      query.where((d) => d.recordedAt.isSmallerThanValue(before));
    }
    final reading = await query.getSingleOrNull();
    if (reading == null) return null;
    final correction =
        await (database.select(database.dipReadingCorrections)
              ..where((c) => c.dipReadingId.equals(reading.id))
              ..orderBy([(c) => OrderingTerm.desc(c.revisionNumber)])
              ..limit(1))
            .getSingleOrNull();
    return _DipPoint(
      milliLitres:
          correction?.replacementCalculatedMilliLitres ??
          reading.calculatedMilliLitres,
      recordedAt: reading.recordedAt,
    );
  }

  Future<int?> _openingStock(
    String outletId,
    String productId,
    DateTime dayStart,
  ) async {
    final tanks =
        await (database.select(database.tanks)..where(
              (t) =>
                  t.outletId.equals(outletId) &
                  t.productId.equals(productId) &
                  t.isActive.equals(true),
            ))
            .get();
    if (tanks.isEmpty) return null;
    var total = 0;
    final dips = DipReadingRepository(database, authentication);
    for (final tank in tanks) {
      final dip = await _latestEffectiveDip(dips, tank.id, before: dayStart);
      if (dip == null) return null;
      total += dip.milliLitres;
    }
    return total;
  }

  Future<int> _sumReceipts(
    String outletId,
    String productId,
    DateTime start,
    DateTime end,
  ) async {
    final rows =
        await (database.select(database.tankReceipts)..where(
              (r) =>
                  r.outletId.equals(outletId) &
                  r.productId.equals(productId) &
                  r.receivedAt.isBiggerOrEqualValue(start) &
                  r.receivedAt.isSmallerThanValue(end),
            ))
            .get();
    return rows.fold<int>(0, (sum, row) => sum + row.quantityMilliLitres);
  }

  Future<int> _sumAdjustments(
    String outletId,
    String productId,
    DateTime start,
    DateTime end,
  ) async {
    final rows =
        await (database.select(database.stockAdjustments)..where(
              (a) =>
                  a.outletId.equals(outletId) &
                  a.productId.equals(productId) &
                  a.adjustedAt.isBiggerOrEqualValue(start) &
                  a.adjustedAt.isSmallerThanValue(end),
            ))
            .get();
    return rows.fold<int>(0, (sum, row) => sum + row.quantityMilliLitres);
  }

  Future<int> _sumTankSales(
    String outletId,
    String productId,
    DateTime start,
    DateTime end,
  ) async {
    final readings =
        await (database.select(database.nozzleReadings)..where(
              (r) =>
                  r.outletId.equals(outletId) &
                  r.productId.equals(productId) &
                  r.recordedAt.isBiggerOrEqualValue(start) &
                  r.recordedAt.isSmallerThanValue(end),
            ))
            .get();
    return readings.fold<int>(
      0,
      (sum, reading) =>
          sum +
          (reading.closingMilliLitres - reading.openingMilliLitres) -
          reading.ordinaryTestingReturnedMilliLitres -
          reading.densityTestingReturnedMilliLitres,
    );
  }

  int? _aggregate(List<TankStockSnapshot> tanks) {
    if (tanks.isEmpty || tanks.any((tank) => tank.missingDip)) return null;
    return tanks.fold<int>(0, (sum, tank) => sum + tank.actualMilliLitres!);
  }

  static String _defaultId() =>
      'stock_${DateTime.now().microsecondsSinceEpoch}';
}

class _DipPoint {
  const _DipPoint({required this.milliLitres, required this.recordedAt});
  final int milliLitres;
  final DateTime recordedAt;
}
