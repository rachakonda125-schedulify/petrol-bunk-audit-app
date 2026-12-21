import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/dashboard_sales_repository.dart';
import '../data/database_provider.dart';
import '../data/subscription_repository.dart';
import '../domain/app_role.dart';
import '../saas/commercial_catalog.dart';
import '../saas/payment_api_client.dart';
import '../widgets/authenticated_session_guard.dart';
import '../widgets/report_download.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key, required this.session});

  final AuthenticatedSession session;

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  late final SubscriptionRepository _repository;
  late Future<SubscriptionSnapshot> _snapshot;
  late Future<List<SubscriptionPlan>> _plans;
  late Future<List<Invoice>> _invoices;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _repository = SubscriptionRepository(appDatabase);
    _reload();
  }

  void _reload() {
    _snapshot = _repository.snapshot(widget.session.outletId);
    _plans = _repository.listPlans();
    _invoices = _repository.invoiceHistory(widget.session.outletId);
  }

  Future<void> _ensurePaymentSession() async {
    final current = paymentApiClient.session;
    if (current != null && current.outletId == widget.session.outletId) {
      return;
    }
    final password = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Payment authentication'),
        content: TextField(
          controller: password,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Owner password',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      throw PaymentApiException('Payment authentication was cancelled.');
    }
    await paymentApiClient.ensureOwnerSession(
      mobileNumber: widget.session.mobileNumber,
      password: password.text,
      outletId: widget.session.outletId,
      accountId: widget.session.accountId,
      displayName: widget.session.displayName,
    );
    if (paymentApiClient.session?.outletId != widget.session.outletId) {
      paymentApiClient.session = null;
      throw PaymentApiException(
        'The payment session does not belong to this outlet.',
      );
    }
  }

  Future<void> _purchase(SubscriptionPlan plan) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await _ensurePaymentSession();
      final idempotencyKey = 'order_${widget.session.outletId}_${plan.id}';
      final apiOrder = await paymentApiClient.createOrder(
        planId: plan.id,
        idempotencyKey: idempotencyKey,
      );
      await _repository.recordServerOrder(
        actor: widget.session,
        planId: plan.id,
        serverOrderId: apiOrder.orderId,
        idempotencyKey: idempotencyKey,
      );
      final current = await paymentApiClient.orderStatus(apiOrder.orderId);
      if (current.status == 'PAID' && current.paymentId != null) {
        await _repository.applyServerActivation(
          actor: widget.session,
          orderId: current.orderId,
          paymentId: current.paymentId!,
        );
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Recovered a verified payment. Subscription is active.'),
          ),
        );
        setState(_reload);
        return;
      }
      if (!mounted) return;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Sandbox checkout'),
          content: Text(
            'Order ${apiOrder.orderId} for ${formatPlanPrice(plan.pricePaise)}. '
            'This is a sandbox payment. Live Razorpay checkout is not active. '
            'The subscription is activated only after the server confirms payment.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Complete sandbox payment'),
            ),
          ],
        ),
      );
      if (confirmed != true) {
        final recovered = await paymentApiClient.orderStatus(apiOrder.orderId);
        if (recovered.status == 'PAID' && recovered.paymentId != null) {
          await _repository.applyServerActivation(
            actor: widget.session,
            orderId: recovered.orderId,
            paymentId: recovered.paymentId!,
          );
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Recovered a verified payment. Subscription is active.',
                ),
              ),
            );
            setState(_reload);
          }
          return;
        }
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Checkout was interrupted. The order remains unpaid and can be retried.',
              ),
            ),
          );
        }
        return;
      }
      final result = await paymentApiClient.completeSandbox(apiOrder.orderId);
      if (result['verified'] != true || result['activateSubscription'] != true) {
        throw PaymentApiException(
          'The server did not verify this payment. The subscription was not activated.',
        );
      }
      await _repository.applyServerActivation(
        actor: widget.session,
        orderId: apiOrder.orderId,
        paymentId: '${result['paymentId']}',
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sandbox payment verified. Subscription is active.')),
      );
      setState(_reload);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$error')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.session.role != AppRole.owner) {
      return const Scaffold(
        body: Center(child: Text('Owner access is required.')),
      );
    }
    return AuthenticatedSessionGuard(
      session: widget.session,
      child: Scaffold(
        appBar: AppBar(title: const Text('Subscription')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            FutureBuilder<SubscriptionSnapshot>(
              future: _snapshot,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const LinearProgressIndicator();
                }
                final data = snapshot.data!;
                return Card(
                  child: ListTile(
                    title: Text(data.status),
                    subtitle: Text(data.message),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            const Text(
              'GST-inclusive plans',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            FutureBuilder<List<SubscriptionPlan>>(
              future: _plans,
              builder: (context, snapshot) {
                final plans = snapshot.data ?? const <SubscriptionPlan>[];
                return Column(
                  children: plans
                      .map(
                        (plan) => ListTile(
                          title: Text(plan.displayName),
                          subtitle: Text(formatPlanPrice(plan.pricePaise)),
                          trailing: Text(_busy ? 'Please wait' : 'Pay'),
                          onTap: _busy ? null : () => _purchase(plan),
                        ),
                      )
                      .toList(),
                );
              },
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () async {
                final report = await _repository.trialPerformanceReport(
                  widget.session.outletId,
                );
                downloadTextFile('trial-performance.csv', report);
              },
              child: const Text('DOWNLOAD SEVEN-DAY PERFORMANCE REPORT'),
            ),
            const SizedBox(height: 12),
            const Text(
              'Invoice history',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            FutureBuilder<List<Invoice>>(
              future: _invoices,
              builder: (context, snapshot) {
                final invoices = snapshot.data ?? const <Invoice>[];
                if (invoices.isEmpty) {
                  return const Text('No invoices yet.');
                }
                return Column(
                  children: invoices
                      .map(
                        (invoice) => ListTile(
                          title: Text(invoice.invoiceNumber),
                          subtitle: Text(
                            '${formatRupees(invoice.totalPaise)} • ${invoice.gstStatus}',
                          ),
                          onTap: () => downloadTextFile(
                            '${invoice.invoiceNumber}.pdf',
                            invoice.pdfContents,
                          ),
                        ),
                      )
                      .toList(),
                );
              },
            ),
            const SizedBox(height: 12),
            const Text(
              'Razorpay secrets stay on the payment server. Live checkout is not active.',
            ),
          ],
        ),
      ),
    );
  }
}
