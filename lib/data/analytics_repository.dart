import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import '../domain/business_day.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'dashboard_sales_repository.dart';
import 'payment_handover_repository.dart';
import 'repository_authorization.dart';

class AnalyticsRow {
  const AnalyticsRow({required this.label, required this.value});
  final String label;
  final String value;
}

class AnalyticsRepository {
  AnalyticsRepository(this.database, this.authentication, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final AppDatabase database;
  final AuthenticationRepository authentication;
  final DateTime Function() _clock;

  Future<List<AnalyticsRow>> load({
    required AuthenticatedSession? actor,
    required String period,
  }) async {
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.viewReports,
    );
    final reader = actor!;
    await verifyActorInTransaction(database, reader, {
      AppRole.owner,
      AppRole.manager,
      AppRole.accountant,
    });
    final outlet = await (database.select(
      database.outlets,
    )..where((o) => o.id.equals(reader.outletId))).getSingle();
    final now = _clock();
    final startMinutes = outlet.businessDayStartMinutes;
    late DateTime start;
    late DateTime end;
    switch (period) {
      case 'weekly':
        start = BusinessDay.weekStart(instant: now, startMinutes: startMinutes);
        end = start.add(const Duration(days: 7));
      case 'monthly':
        start = BusinessDay.monthStart(instant: now, startMinutes: startMinutes);
        end = DateTime(start.year, start.month + 1, start.day, start.hour, start.minute);
      default:
        start = BusinessDay.startOf(instant: now, startMinutes: startMinutes);
        end = start.add(const Duration(days: 1));
    }
    final previousStart = period == 'monthly'
        ? DateTime(start.year, start.month - 1, start.day, start.hour, start.minute)
        : start.subtract(end.difference(start));
    final readings = await _readings(reader.outletId, start, end);
    final previous = await _readings(reader.outletId, previousStart, start);
    final rows = <AnalyticsRow>[
      AnalyticsRow(
        label: 'Period sales',
        value: formatRupees(_sumPaise(readings)),
      ),
      AnalyticsRow(
        label: 'Previous period sales',
        value: formatRupees(_sumPaise(previous)),
      ),
    ];
    for (final productId in catalogProductIds) {
      final productReadings = readings.where((r) => r.productId == productId);
      rows.add(
        AnalyticsRow(
          label: '${productDisplayName(productId)} litres',
          value: formatLitres(
            productReadings.fold<int>(0, (s, r) => s + r.netSalesMilliLitres),
          ),
        ),
      );
      rows.add(
        AnalyticsRow(
          label: '${productDisplayName(productId)} revenue',
          value: formatRupees(
            productReadings.fold<int>(0, (s, r) => s + r.salesAmountPaise),
          ),
        ),
      );
    }
    final unclassified = readings.where((r) => r.productId == null);
    rows.add(
      AnalyticsRow(
        label: 'Unclassified MS litres',
        value: formatLitres(
          unclassified.fold<int>(0, (s, r) => s + r.netSalesMilliLitres),
        ),
      ),
    );
    final byNozzle = <String, int>{};
    final byMachine = <String, int>{};
    final byShift = <String, int>{};
    var testing = 0;
    for (final reading in readings) {
      byNozzle[reading.nozzleId] =
          (byNozzle[reading.nozzleId] ?? 0) + reading.salesAmountPaise;
      final nozzle = await (database.select(
        database.nozzles,
      )..where((n) => n.id.equals(reading.nozzleId))).getSingleOrNull();
      if (nozzle != null) {
        byMachine[nozzle.pumpId] =
            (byMachine[nozzle.pumpId] ?? 0) + reading.salesAmountPaise;
      }
      if (reading.shiftId != null) {
        byShift[reading.shiftId!] =
            (byShift[reading.shiftId!] ?? 0) + reading.salesAmountPaise;
      }
      testing +=
          reading.ordinaryTestingDispensedMilliLitres +
          reading.densityTestingDispensedMilliLitres;
    }
    for (final entry in byNozzle.entries) {
      rows.add(
        AnalyticsRow(
          label: 'Nozzle ${entry.key}',
          value: formatRupees(entry.value),
        ),
      );
    }
    for (final entry in byMachine.entries) {
      rows.add(
        AnalyticsRow(
          label: 'Machine ${entry.key}',
          value: formatRupees(entry.value),
        ),
      );
    }
    for (final entry in byShift.entries) {
      final shift = await (database.select(
        database.shifts,
      )..where((s) => s.id.equals(entry.key))).getSingleOrNull();
      rows.add(
        AnalyticsRow(
          label: 'Shift ${shift?.employeeName ?? entry.key}',
          value: formatRupees(entry.value),
        ),
      );
    }
    final handovers = await (database.select(database.paymentHandovers)..where(
          (h) =>
              h.outletId.equals(reader.outletId) &
              h.recordedAt.isBiggerOrEqualValue(start) &
              h.recordedAt.isSmallerThanValue(end),
        ))
        .get();
    var cash = 0;
    var nonCash = 0;
    var discrepancy = 0;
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
      discrepancy += effective.cashDifferencePaise;
    }
    rows.addAll([
      AnalyticsRow(label: 'Cash collections', value: formatRupees(cash)),
      AnalyticsRow(label: 'Non-cash collections', value: formatRupees(nonCash)),
      AnalyticsRow(
        label: 'Payment discrepancies',
        value: formatRupees(discrepancy),
      ),
      AnalyticsRow(label: 'Testing quantity', value: formatLitres(testing)),
    ]);
    return rows;
  }

  Future<List<NozzleReading>> _readings(
    String outletId,
    DateTime start,
    DateTime end,
  ) {
    return (database.select(database.nozzleReadings)..where(
          (r) =>
              r.outletId.equals(outletId) &
              r.recordedAt.isBiggerOrEqualValue(start) &
              r.recordedAt.isSmallerThanValue(end),
        ))
        .get();
  }

  int _sumPaise(List<NozzleReading> readings) =>
      readings.fold<int>(0, (sum, reading) => sum + reading.salesAmountPaise);
}
