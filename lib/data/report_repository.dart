import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import '../domain/business_day.dart';
import 'analytics_repository.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'dashboard_sales_repository.dart';
import 'repository_authorization.dart';
import 'stock_repository.dart';

class ReportRepository {
  ReportRepository(
    this.database,
    this.authentication, {
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final AppDatabase database;
  final AuthenticationRepository authentication;
  final DateTime Function() _clock;

  Future<String> buildReport({
    required AuthenticatedSession? actor,
    required String reportType,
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
    switch (reportType) {
      case 'daily':
        return _daily(reader);
      case 'shift':
        return _shift(reader);
      case 'employee':
        return _employee(reader);
      case 'nozzle':
        return _nozzle(reader);
      case 'product':
        return _product(reader);
      case 'handover':
        return _handover(reader);
      case 'stock':
        return _stock(reader);
      case 'testing':
        return _testing(reader);
      case 'audit':
        return _audit(reader);
      default:
        throw ArgumentError('Unknown report type.');
    }
  }

  Future<String> _daily(AuthenticatedSession actor) async {
    final rows = await AnalyticsRepository(
      database,
      authentication,
      clock: _clock,
    ).load(actor: actor, period: 'daily');
    final buffer = StringBuffer('Daily outlet performance\n');
    for (final row in rows) {
      buffer.writeln('${row.label},${row.value}');
    }
    return buffer.toString();
  }

  Future<String> _shift(AuthenticatedSession actor) async {
    final shifts = await (database.select(database.shifts)
          ..where((s) => s.outletId.equals(actor.outletId))
          ..orderBy([(s) => OrderingTerm.desc(s.startedAt)]))
        .get();
    final buffer = StringBuffer('Shift performance\nshift,employee,status,sales\n');
    for (final shift in shifts) {
      final readings = await (database.select(
        database.nozzleReadings,
      )..where((r) => r.shiftId.equals(shift.id))).get();
      if (readings.isEmpty) {
        buffer.writeln('${shift.id},${shift.employeeName},${shift.status},missing');
        continue;
      }
      final sales = readings.fold<int>(0, (s, r) => s + r.salesAmountPaise);
      buffer.writeln(
        '${shift.id},${shift.employeeName},${shift.status},${formatRupees(sales)}',
      );
    }
    return buffer.toString();
  }

  Future<String> _employee(AuthenticatedSession actor) async {
    final employees = await (database.select(
      database.employees,
    )..where((e) => e.outletId.equals(actor.outletId))).get();
    final buffer = StringBuffer('Employee performance\nemployee,sales,duty_less_pending\n');
    for (final employee in employees) {
      final assignments = await (database.select(
        database.shiftEmployees,
      )..where((s) => s.employeeId.equals(employee.id))).get();
      var sales = 0;
      for (final assignment in assignments) {
        final readings = await (database.select(
          database.nozzleReadings,
        )..where((r) => r.shiftId.equals(assignment.shiftId))).get();
        sales += readings.fold<int>(0, (s, r) => s + r.salesAmountPaise);
      }
      final pending =
          await (database.select(database.dutyLessEntries)..where(
                (d) =>
                    d.employeeId.equals(employee.id) & d.status.equals('PENDING'),
              ))
              .get();
      final dutyLess = pending.fold<int>(0, (s, e) => s + e.amountPaise);
      buffer.writeln(
        '${employee.id},${employee.displayName},${formatRupees(sales)},${formatRupees(dutyLess)}',
      );
    }
    return buffer.toString();
  }

  Future<String> _nozzle(AuthenticatedSession actor) async {
    final nozzles = await (database.select(
      database.nozzles,
    )..where((n) => n.outletId.equals(actor.outletId))).get();
    final buffer = StringBuffer('Nozzle sales\nnozzle,product,litres,revenue\n');
    for (final nozzle in nozzles) {
      final readings = await (database.select(
        database.nozzleReadings,
      )..where((r) => r.nozzleId.equals(nozzle.id))).get();
      if (readings.isEmpty) {
        buffer.writeln(
          '${nozzle.nozzleNumber},${productDisplayName(nozzle.productId)},missing,missing',
        );
        continue;
      }
      buffer.writeln(
        '${nozzle.nozzleNumber},${productDisplayName(nozzle.productId)},${formatLitres(readings.fold<int>(0, (s, r) => s + r.netSalesMilliLitres))},${formatRupees(readings.fold<int>(0, (s, r) => s + r.salesAmountPaise))}',
      );
    }
    return buffer.toString();
  }

  Future<String> _product(AuthenticatedSession actor) async {
    final buffer = StringBuffer('Product sales\nproduct,litres,revenue\n');
    for (final productId in catalogProductIds) {
      final readings =
          await (database.select(database.nozzleReadings)..where(
                (r) =>
                    r.outletId.equals(actor.outletId) &
                    r.productId.equals(productId),
              ))
              .get();
      buffer.writeln(
        '${productDisplayName(productId)},${formatLitres(readings.fold<int>(0, (s, r) => s + r.netSalesMilliLitres))},${formatRupees(readings.fold<int>(0, (s, r) => s + r.salesAmountPaise))}',
      );
    }
    return buffer.toString();
  }

  Future<String> _handover(AuthenticatedSession actor) async {
    final handovers = await (database.select(database.paymentHandovers)
          ..where((h) => h.outletId.equals(actor.outletId)))
        .get();
    final buffer = StringBuffer(
      'Payment handovers\nid,original_cash,original_difference,corrections\n',
    );
    for (final handover in handovers) {
      final corrections = await (database.select(
        database.paymentHandoverCorrections,
      )..where((c) => c.handoverId.equals(handover.id))).get();
      buffer.writeln(
        '${handover.id},${formatRupees(handover.actualCashHandedOverPaise)},${formatRupees(handover.cashDifferencePaise)},${corrections.length}',
      );
    }
    return buffer.toString();
  }

  Future<String> _stock(AuthenticatedSession actor) async {
    final stock = StockRepository(database, authentication, clock: _clock);
    final current = await stock.currentStock(actor.outletId);
    final variance = await stock.previewVariance(outletId: actor.outletId);
    final buffer = StringBuffer('Tank stock and reconciliation\n');
    for (final product in current) {
      buffer.writeln(
        '${productDisplayName(product.productId)},${product.actualMilliLitres == null ? 'missing' : formatLitres(product.actualMilliLitres!)}',
      );
      for (final tank in product.tanks) {
        buffer.writeln(
          'tank ${tank.tank.tankNumber},${tank.actualMilliLitres == null ? 'missing' : formatLitres(tank.actualMilliLitres!)},${tank.lastDipAt ?? 'no dip'}',
        );
      }
    }
    for (final row in variance) {
      buffer.writeln(
        'variance ${productDisplayName(row.productId)},expected ${row.expectedMilliLitres ?? 'missing'},actual ${row.actualMilliLitres ?? 'missing'},difference ${row.differenceMilliLitres ?? 'missing'}',
      );
    }
    return buffer.toString();
  }

  Future<String> _testing(AuthenticatedSession actor) async {
    final readings = await (database.select(
      database.nozzleReadings,
    )..where((r) => r.outletId.equals(actor.outletId))).get();
    final buffer = StringBuffer(
      'Testing records\nreading,ordinary_dispensed,ordinary_returned,density_dispensed,density_returned\n',
    );
    for (final reading in readings) {
      buffer.writeln(
        '${reading.id},${reading.ordinaryTestingDispensedMilliLitres},${reading.ordinaryTestingReturnedMilliLitres},${reading.densityTestingDispensedMilliLitres},${reading.densityTestingReturnedMilliLitres}',
      );
    }
    return buffer.toString();
  }

  Future<String> _audit(AuthenticatedSession actor) async {
    final buffer = StringBuffer('Audit history\n');
    final dips = await (database.select(database.dipReadingCorrections)).get();
    for (final correction in dips) {
      buffer.writeln(
        'dip_correction,${correction.id},${correction.actorAccountId},${correction.reason},${correction.correctedAt}',
      );
    }
    final handovers = await (database.select(database.paymentHandoverAuditEvents)
          ..where((e) => e.outletId.equals(actor.outletId)))
        .get();
    for (final event in handovers) {
      buffer.writeln(
        'handover,${event.eventType},${event.actorAccountId},${event.details ?? ''},${event.occurredAt}',
      );
    }
    final duty = await (database.select(database.dutyLessAuditEvents)
          ..where((e) => e.outletId.equals(actor.outletId)))
        .get();
    for (final event in duty) {
      buffer.writeln(
        'duty_less,${event.newStatus},${event.actorAccountId},${event.reason},${event.occurredAt}',
      );
    }
    return buffer.toString();
  }
}
