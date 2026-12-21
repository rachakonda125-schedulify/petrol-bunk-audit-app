import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import '../saas/commercial_catalog.dart';
import '../saas/invoice_pdf.dart';
import '../saas/razorpay_security.dart';
import 'app_database.dart';
import 'authentication_repository.dart';

const _writePermissions = {
  AppPermission.manageTanks,
  AppPermission.manageCalibration,
  AppPermission.manageDipReadings,
  AppPermission.manageManagerAccounts,
  AppPermission.manageProductPrices,
  AppPermission.manageNozzleProductMapping,
  AppPermission.recordNozzleReadings,
  AppPermission.correctDipReadings,
  AppPermission.managePumpOperatorAccounts,
  AppPermission.manageShifts,
  AppPermission.linkLegacyShiftOperators,
  AppPermission.manageEmployees,
  AppPermission.recordPaymentHandover,
  AppPermission.correctPaymentHandover,
  AppPermission.manageDutyLess,
  AppPermission.manageSalary,
  AppPermission.manageStock,
};

class SubscriptionSnapshot {
  const SubscriptionSnapshot({
    required this.status,
    required this.writable,
    required this.trialDay,
    required this.trialEndsAt,
    required this.reminderDue,
    required this.message,
  });

  final String status;
  final bool writable;
  final int trialDay;
  final DateTime trialEndsAt;
  final int? reminderDue;
  final String message;
}

class SubscriptionRepository {
  SubscriptionRepository(
    this.database, {
    DateTime Function()? clock,
    String Function()? createId,
    RazorpayConfig? razorpay,
  }) : _clock = clock ?? DateTime.now,
       _createId = createId ?? _defaultId,
       razorpay = razorpay ?? RazorpayConfig.fromEnvironment();

  final AppDatabase database;
  final DateTime Function() _clock;
  final String Function() _createId;
  final RazorpayConfig razorpay;

  Future<OutletSubscription> ensureTrial(String outletId) async {
    final existing = await (database.select(
      database.outletSubscriptions,
    )..where((s) => s.outletId.equals(outletId))).getSingleOrNull();
    if (existing != null) return existing;
    final now = _clock();
    await database
        .into(database.outletSubscriptions)
        .insert(
          OutletSubscriptionsCompanion.insert(
            outletId: outletId,
            status: 'TRIAL',
            trialStartedAt: now,
            trialEndsAt: now.add(trialDuration),
            updatedAt: now,
          ),
        );
    await database
        .into(database.outletControls)
        .insert(
          OutletControlsCompanion.insert(
            outletId: outletId,
            operationalStatus: 'ACTIVE',
            updatedAt: now,
          ),
          mode: InsertMode.insertOrIgnore,
        );
    return (database.select(
      database.outletSubscriptions,
    )..where((s) => s.outletId.equals(outletId))).getSingle();
  }

  Future<SubscriptionSnapshot> snapshot(String outletId) async {
    final subscription = await ensureTrial(outletId);
    final now = _clock();
    final control = await (database.select(
      database.outletControls,
    )..where((c) => c.outletId.equals(outletId))).getSingleOrNull();
    var status = subscription.status;
    if (subscription.status == 'TRIAL' && !now.isBefore(subscription.trialEndsAt)) {
      status = 'READ_ONLY';
      await (database.update(
        database.outletSubscriptions,
      )..where((s) => s.outletId.equals(outletId))).write(
        OutletSubscriptionsCompanion(
          status: const Value('READ_ONLY'),
          updatedAt: Value(now),
        ),
      );
    }
    if (subscription.status == 'ACTIVE' &&
        subscription.currentPeriodEndsAt != null &&
        !now.isBefore(subscription.currentPeriodEndsAt!)) {
      status = 'READ_ONLY';
      await (database.update(
        database.outletSubscriptions,
      )..where((s) => s.outletId.equals(outletId))).write(
        OutletSubscriptionsCompanion(
          status: const Value('READ_ONLY'),
          updatedAt: Value(now),
        ),
      );
    }
    final trialDay = now.difference(subscription.trialStartedAt).inDays + 1;
    int? reminder;
    if (status == 'TRIAL' && trialReminderDays.contains(trialDay)) {
      reminder = trialDay;
      await database
          .into(database.subscriptionReminderEvents)
          .insert(
            SubscriptionReminderEventsCompanion.insert(
              id: _createId(),
              outletId: outletId,
              trialDay: trialDay,
              sentAt: now,
            ),
            mode: InsertMode.insertOrIgnore,
          );
    }
    final frozen =
        control?.operationalStatus == 'FROZEN' ||
        control?.operationalStatus == 'SUSPENDED';
    final writable = !frozen && (status == 'TRIAL' || status == 'ACTIVE');
    final message = frozen
        ? 'This outlet is ${control!.operationalStatus.toLowerCase()}.'
        : status == 'READ_ONLY'
        ? 'The trial or subscription has expired. Historical data is preserved in read-only mode.'
        : status == 'TRIAL'
        ? 'Free trial day $trialDay of 7.'
        : 'Subscription is active.';
    return SubscriptionSnapshot(
      status: status,
      writable: writable,
      trialDay: trialDay,
      trialEndsAt: subscription.trialEndsAt,
      reminderDue: reminder,
      message: message,
    );
  }

  Future<void> requireWritable(String outletId) async {
    final current = await snapshot(outletId);
    if (!current.writable) {
      throw StateError(current.message);
    }
  }

  Future<void> requireWritablePermission(
    AuthenticatedSession actor,
    AppPermission permission,
  ) async {
    if (_writePermissions.contains(permission)) {
      await requireWritable(actor.outletId);
    }
  }

  Future<List<SubscriptionPlan>> listPlans() {
    return (database.select(database.subscriptionPlans)
          ..where((p) => p.isActive.equals(true)))
        .get();
  }

  Future<PaymentOrder> createOrder({
    required AuthenticatedSession actor,
    required String planId,
    required String idempotencyKey,
  }) async {
    if (actor.role != AppRole.owner) {
      throw StateError('Only the Owner can purchase a subscription.');
    }
    final existing = await (database.select(
      database.paymentOrders,
    )..where((o) => o.idempotencyKey.equals(idempotencyKey))).getSingleOrNull();
    if (existing != null) return existing;
    final plan = await (database.select(
      database.subscriptionPlans,
    )..where((p) => p.id.equals(planId))).getSingle();
    final id = _createId();
    await database
        .into(database.paymentOrders)
        .insert(
          PaymentOrdersCompanion.insert(
            id: id,
            outletId: actor.outletId,
            planId: plan.id,
            amountPaise: plan.pricePaise,
            status: 'CREATED',
            razorpayOrderId: Value('order_sandbox_$id'),
            idempotencyKey: idempotencyKey,
            createdAt: _clock(),
          ),
        );
    return (database.select(
      database.paymentOrders,
    )..where((o) => o.id.equals(id))).getSingle();
  }

  Future<PaymentOrder> recordServerOrder({
    required AuthenticatedSession actor,
    required String planId,
    required String serverOrderId,
    required String idempotencyKey,
  }) async {
    if (actor.role != AppRole.owner) {
      throw StateError('Only the Owner can purchase a subscription.');
    }
    final existing = await (database.select(
      database.paymentOrders,
    )..where((o) => o.idempotencyKey.equals(idempotencyKey))).getSingleOrNull();
    if (existing != null) {
      if (existing.outletId != actor.outletId) {
        throw StateError('Payment order does not belong to this outlet.');
      }
      return existing;
    }
    final plan = await (database.select(
      database.subscriptionPlans,
    )..where((p) => p.id.equals(planId))).getSingle();
    await database
        .into(database.paymentOrders)
        .insert(
          PaymentOrdersCompanion.insert(
            id: serverOrderId,
            outletId: actor.outletId,
            planId: plan.id,
            amountPaise: plan.pricePaise,
            status: 'CREATED',
            razorpayOrderId: Value(serverOrderId),
            idempotencyKey: idempotencyKey,
            createdAt: _clock(),
          ),
        );
    return (database.select(
      database.paymentOrders,
    )..where((o) => o.id.equals(serverOrderId))).getSingle();
  }

  Future<Invoice> applyServerActivation({
    required AuthenticatedSession actor,
    required String orderId,
    required String paymentId,
  }) async {
    if (actor.role != AppRole.owner) {
      throw StateError('Only the Owner can activate a subscription.');
    }
    return database.transaction(() async {
      final order = await (database.select(
        database.paymentOrders,
      )..where((o) => o.id.equals(orderId))).getSingle();
      if (order.outletId != actor.outletId) {
        throw StateError('Payment order does not belong to this outlet.');
      }
      if (order.status == 'PAID') {
        final existing = await (database.select(
          database.invoices,
        )..where((i) => i.paymentOrderId.equals(order.id))).getSingleOrNull();
        if (existing != null) return existing;
      }
      if (order.status != 'CREATED' && order.status != 'PAID') {
        throw StateError('This order cannot be activated from its current status.');
      }
      final replay = await (database.select(
        database.paymentTransactions,
      )..where((t) => t.razorpayPaymentId.equals(paymentId))).getSingleOrNull();
      if (replay != null && replay.orderId != order.id) {
        throw StateError('This payment has already been processed.');
      }
      if (replay == null) {
        await database
            .into(database.paymentTransactions)
            .insert(
              PaymentTransactionsCompanion.insert(
                id: _createId(),
                orderId: order.id,
                outletId: order.outletId,
                razorpayPaymentId: paymentId,
                razorpaySignature: 'server-verified',
                status: 'VERIFIED',
                verifiedAt: _clock(),
              ),
            );
      }
      await (database.update(
        database.paymentOrders,
      )..where((o) => o.id.equals(order.id))).write(
        const PaymentOrdersCompanion(status: Value('PAID')),
      );
      final plan = await (database.select(
        database.subscriptionPlans,
      )..where((p) => p.id.equals(order.planId))).getSingle();
      final now = _clock();
      await (database.update(
        database.outletSubscriptions,
      )..where((s) => s.outletId.equals(actor.outletId))).write(
        OutletSubscriptionsCompanion(
          status: const Value('ACTIVE'),
          planId: Value(plan.id),
          currentPeriodEndsAt: Value(now.add(Duration(days: plan.durationDays))),
          updatedAt: Value(now),
        ),
      );
      return _issueInvoice(order: order, plan: plan, paymentId: paymentId);
    });
  }

  Future<Invoice> verifyAndActivate({
    required AuthenticatedSession actor,
    required String orderId,
    required String paymentId,
    required String signature,
  }) async {
    if (actor.role != AppRole.owner) {
      throw StateError('Only the Owner can activate a subscription.');
    }
    if (!razorpay.isConfigured) {
      throw StateError(
        'Razorpay sandbox credentials are not configured on the server.',
      );
    }
    return database.transaction(() async {
      final order = await (database.select(
        database.paymentOrders,
      )..where((o) => o.id.equals(orderId))).getSingle();
      if (order.outletId != actor.outletId) {
        throw StateError('Payment order does not belong to this outlet.');
      }
      final replay = await (database.select(
        database.paymentTransactions,
      )..where((t) => t.razorpayPaymentId.equals(paymentId))).getSingleOrNull();
      if (replay != null) {
        throw StateError('This payment has already been processed.');
      }
      final valid = await RazorpaySecurity.verifyPaymentSignature(
        secret: razorpay.keySecret,
        orderId: order.razorpayOrderId ?? order.id,
        paymentId: paymentId,
        signature: signature,
      );
      if (!valid) {
        await database
            .into(database.paymentTransactions)
            .insert(
              PaymentTransactionsCompanion.insert(
                id: _createId(),
                orderId: order.id,
                outletId: order.outletId,
                razorpayPaymentId: paymentId,
                razorpaySignature: signature,
                status: 'FAILED',
                verifiedAt: _clock(),
              ),
            );
        await (database.update(
          database.paymentOrders,
        )..where((o) => o.id.equals(order.id))).write(
          const PaymentOrdersCompanion(status: Value('FAILED')),
        );
        throw StateError('Payment signature verification failed.');
      }
      await database
          .into(database.paymentTransactions)
          .insert(
            PaymentTransactionsCompanion.insert(
              id: _createId(),
              orderId: order.id,
              outletId: order.outletId,
              razorpayPaymentId: paymentId,
              razorpaySignature: signature,
              status: 'VERIFIED',
              verifiedAt: _clock(),
            ),
          );
      await (database.update(
        database.paymentOrders,
      )..where((o) => o.id.equals(order.id))).write(
        const PaymentOrdersCompanion(status: Value('PAID')),
      );
      final plan = await (database.select(
        database.subscriptionPlans,
      )..where((p) => p.id.equals(order.planId))).getSingle();
      final now = _clock();
      await (database.update(
        database.outletSubscriptions,
      )..where((s) => s.outletId.equals(actor.outletId))).write(
        OutletSubscriptionsCompanion(
          status: const Value('ACTIVE'),
          planId: Value(plan.id),
          currentPeriodEndsAt: Value(now.add(Duration(days: plan.durationDays))),
          updatedAt: Value(now),
        ),
      );
      return _issueInvoice(order: order, plan: plan, paymentId: paymentId);
    });
  }

  Future<Invoice> _issueInvoice({
    required PaymentOrder order,
    required SubscriptionPlan plan,
    required String paymentId,
  }) async {
    final existing = await (database.select(
      database.invoices,
    )..where((i) => i.paymentOrderId.equals(order.id))).getSingleOrNull();
    if (existing != null) return existing;
    final gst = await (database.select(
      database.gstConfigurations,
    )..where((g) => g.id.equals('gst_default'))).getSingle();
    final breakdown = calculateGstInclusive(
      totalPaise: order.amountPaise,
      rateBasisPoints: gst.rateBasisPoints,
      confirmationStatus: gst.confirmationStatus,
    );
    final outlet = await (database.select(
      database.outlets,
    )..where((o) => o.id.equals(order.outletId))).getSingle();
    final count = (await database.select(database.invoices).get()).length + 1;
    final number = 'SCH-${_clock().year}-${count.toString().padLeft(6, '0')}';
    final issuedAt = _clock();
    final pdf = buildInvoicePdf(
      invoiceNumber: number,
      outletName: outlet.name,
      planName: plan.displayName,
      taxablePaise: breakdown.taxablePaise,
      gstPaise: breakdown.gstPaise,
      totalPaise: breakdown.totalPaise,
      gstStatus: breakdown.status,
      paymentReference: paymentId,
      issuedAt: issuedAt,
    );
    final id = _createId();
    await database
        .into(database.invoices)
        .insert(
          InvoicesCompanion.insert(
            id: id,
            invoiceNumber: number,
            outletId: order.outletId,
            paymentOrderId: order.id,
            planId: plan.id,
            taxablePaise: breakdown.taxablePaise,
            gstPaise: breakdown.gstPaise,
            totalPaise: breakdown.totalPaise,
            gstStatus: breakdown.status,
            paymentReference: paymentId,
            pdfContents: pdf,
            issuedAt: issuedAt,
          ),
        );
    return (database.select(
      database.invoices,
    )..where((i) => i.id.equals(id))).getSingle();
  }

  Future<List<Invoice>> invoiceHistory(String outletId) {
    return (database.select(database.invoices)
          ..where((i) => i.outletId.equals(outletId))
          ..orderBy([(i) => OrderingTerm.desc(i.issuedAt)]))
        .get();
  }

  Future<String> trialPerformanceReport(String outletId) async {
    final readings = await (database.select(
      database.nozzleReadings,
    )..where((r) => r.outletId.equals(outletId))).get();
    final sales = readings.fold<int>(0, (s, r) => s + r.salesAmountPaise);
    return 'Seven-day performance report\nOutlet,$outletId\nSales paise,$sales\nReadings,${readings.length}\n';
  }

  static String _defaultId() =>
      'saas_${DateTime.now().microsecondsSinceEpoch}';
}
