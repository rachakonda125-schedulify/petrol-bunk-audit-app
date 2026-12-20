import 'app_database.dart';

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

class DashboardSalesRepository {
  DashboardSalesRepository(this.database);

  final AppDatabase database;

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
      final nozzle = await (database.select(
        database.nozzles,
      )..where((n) => n.id.equals(reading.nozzleId))).getSingleOrNull();
      if (nozzle?.fuelType == 'HSD') {
        hsdNet += reading.netSalesMilliLitres;
        hsdSales += reading.salesAmountPaise;
      } else {
        msNet += reading.netSalesMilliLitres;
        msSales += reading.salesAmountPaise;
      }
    }
    final handovers = await (database.select(
      database.paymentHandovers,
    )..where((h) => h.outletId.equals(outletId))).get();
    var cash = 0;
    var nonCash = 0;
    for (final handover in handovers) {
      cash += handover.actualCashHandedOverPaise;
      nonCash +=
          handover.upiPaise + handover.cardPaise + handover.otherNonCashPaise;
    }
    return DashboardSalesSummary(
      totalNetMilliLitres: totalNet,
      totalSalesPaise: totalSales,
      msNetMilliLitres: msNet,
      msSalesPaise: msSales,
      hsdNetMilliLitres: hsdNet,
      hsdSalesPaise: hsdSales,
      cashHandedOverPaise: cash,
      nonCashPaise: nonCash,
    );
  }
}

String formatLitres(int milliLitres) {
  final litres = milliLitres / 1000;
  return '${litres.toStringAsFixed(milliLitres % 1000 == 0 ? 0 : 3)} L';
}

String formatRupees(int paise) => '₹${(paise / 100).toStringAsFixed(2)}';
