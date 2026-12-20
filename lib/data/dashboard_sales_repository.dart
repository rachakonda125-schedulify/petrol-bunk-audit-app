import 'package:drift/drift.dart';

import '../domain/business_day.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'payment_handover_repository.dart';
import 'stock_repository.dart';

class ProductSalesTotals {
  const ProductSalesTotals({
    required this.productId,
    required this.netMilliLitres,
    required this.salesPaise,
  });

  final String productId;
  final int netMilliLitres;
  final int salesPaise;
}

class DashboardSalesSummary {
  const DashboardSalesSummary({
    required this.totalNetMilliLitres,
    required this.totalSalesPaise,
    required this.msNetMilliLitres,
    required this.msSalesPaise,
    required this.hsdNetMilliLitres,
    required this.hsdSalesPaise,
    required this.cashHandedOverPaise,
    required this.nonCashPaise,
  });

  final int totalNetMilliLitres;
  final int totalSalesPaise;
  final int msNetMilliLitres;
  final int msSalesPaise;
  final int hsdNetMilliLitres;
  final int hsdSalesPaise;
  final int cashHandedOverPaise;
  final int nonCashPaise;

  static const empty = DashboardSalesSummary(
    totalNetMilliLitres: 0,
    totalSalesPaise: 0,
    msNetMilliLitres: 0,
    msSalesPaise: 0,
    hsdNetMilliLitres: 0,
    hsdSalesPaise: 0,
    cashHandedOverPaise: 0,
    nonCashPaise: 0,
  );
}

class OwnerDashboardSnapshot {
  const OwnerDashboardSnapshot({
    required this.todaySalesPaise,
    required this.todayProducts,
    required this.stock,
    required this.variance,
    required this.unclassifiedMsMilliLitres,
  });

  final int todaySalesPaise;
  final List<ProductSalesTotals> todayProducts;
  final List<ProductStockSnapshot> stock;
  final List<StockVarianceSnapshot> variance;
  final int unclassifiedMsMilliLitres;

  static const empty = OwnerDashboardSnapshot(
    todaySalesPaise: 0,
    todayProducts: [],
    stock: [],
    variance: [],
    unclassifiedMsMilliLitres: 0,
  );
}

class DashboardSalesRepository {
  DashboardSalesRepository(
    this.database, {
    this.authentication,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final AppDatabase database;
  final AuthenticationRepository? authentication;
  final DateTime Function() _clock;

  Future<DashboardSalesSummary> loadOutletSummary(String outletId) async {
    final readings = await (database.select(
      database.nozzleReadings,
    )..where((r) => r.outletId.equals(outletId))).get();
    var totalNet = 0;
    var totalSales = 0;
    var msNet = 0;
    var msSales = 0;
    var hsdNet = 0;
    var hsdSales = 0;
    for (final reading in readings) {
      totalNet += reading.netSalesMilliLitres;
      totalSales += reading.salesAmountPaise;
      if (reading.productId == productDiesel) {
        hsdNet += reading.netSalesMilliLitres;
        hsdSales += reading.salesAmountPaise;
      } else {
        msNet += reading.netSalesMilliLitres;
        msSales += reading.salesAmountPaise;
      }
    }
    final cash = await _effectiveCollections(outletId);
    return DashboardSalesSummary(
      totalNetMilliLitres: totalNet,
      totalSalesPaise: totalSales,
      msNetMilliLitres: msNet,
      msSalesPaise: msSales,
      hsdNetMilliLitres: hsdNet,
      hsdSalesPaise: hsdSales,
      cashHandedOverPaise: cash.cash,
      nonCashPaise: cash.nonCash,
    );
  }

  Future<OwnerDashboardSnapshot> loadOwnerDashboard(String outletId) async {
    final outlet = await (database.select(
      database.outlets,
    )..where((o) => o.id.equals(outletId))).getSingleOrNull();
    if (outlet == null) return OwnerDashboardSnapshot.empty;
    final start = BusinessDay.startOf(
      instant: _clock(),
      startMinutes: outlet.businessDayStartMinutes,
    );
    final end = start.add(const Duration(days: 1));
    final readings =
        await (database.select(database.nozzleReadings)..where(
              (r) =>
                  r.outletId.equals(outletId) &
                  r.recordedAt.isBiggerOrEqualValue(start) &
                  r.recordedAt.isSmallerThanValue(end),
            ))
            .get();
    final totals = {
      for (final id in catalogProductIds)
        id: ProductSalesTotals(productId: id, netMilliLitres: 0, salesPaise: 0),
    };
    var todaySales = 0;
    var unclassified = 0;
    for (final reading in readings) {
      todaySales += reading.salesAmountPaise;
      final productId = reading.productId;
      if (productId == null || !totals.containsKey(productId)) {
        unclassified += reading.netSalesMilliLitres;
        continue;
      }
      final current = totals[productId]!;
      totals[productId] = ProductSalesTotals(
        productId: productId,
        netMilliLitres: current.netMilliLitres + reading.netSalesMilliLitres,
        salesPaise: current.salesPaise + reading.salesAmountPaise,
      );
    }
    final auth = authentication;
    final stockRepo = auth == null
        ? null
        : StockRepository(database, auth, clock: _clock);
    final stock = stockRepo == null
        ? const <ProductStockSnapshot>[]
        : await stockRepo.currentStock(outletId);
    final variance = stockRepo == null
        ? const <StockVarianceSnapshot>[]
        : await stockRepo.previewVariance(outletId: outletId, asOf: _clock());
    return OwnerDashboardSnapshot(
      todaySalesPaise: todaySales,
      todayProducts: [for (final id in catalogProductIds) totals[id]!],
      stock: stock,
      variance: variance,
      unclassifiedMsMilliLitres: unclassified,
    );
  }

  Future<({int cash, int nonCash})> _effectiveCollections(
    String outletId,
  ) async {
    final handovers = await (database.select(
      database.paymentHandovers,
    )..where((h) => h.outletId.equals(outletId))).get();
    var cash = 0;
    var nonCash = 0;
    for (final handover in handovers) {
      final latest =
          await (database.select(database.paymentHandoverCorrections)
                ..where((c) => c.handoverId.equals(handover.id))
                ..orderBy([(c) => OrderingTerm.desc(c.revisionNumber)])
                ..limit(1))
              .getSingleOrNull();
      final effective = EffectivePaymentHandover.from(handover, latest);
      cash += effective.actualCashHandedOverPaise;
      nonCash +=
          effective.upiPaise + effective.cardPaise + effective.otherNonCashPaise;
    }
    return (cash: cash, nonCash: nonCash);
  }
}

String formatLitres(int milliLitres) {
  final litres = milliLitres / 1000;
  return '${litres.toStringAsFixed(milliLitres % 1000 == 0 ? 0 : 3)} L';
}

String formatRupees(int paise) => '₹${(paise / 100).toStringAsFixed(2)}';
