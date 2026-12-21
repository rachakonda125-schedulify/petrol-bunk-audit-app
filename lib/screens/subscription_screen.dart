import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/dashboard_sales_repository.dart';
import '../data/database_provider.dart';
import '../data/subscription_repository.dart';
import '../domain/app_role.dart';
import '../saas/commercial_catalog.dart';
import '../saas/razorpay_security.dart';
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

  Future<void> _purchase(SubscriptionPlan plan) async {
    try {
      final order = await _repository.createOrder(
        actor: widget.session,
        planId: plan.id,
        idempotencyKey: 'order_${widget.session.outletId}_${plan.id}',
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Sandbox order ${order.razorpayOrderId} created for ${formatPlanPrice(plan.pricePaise)}. Complete payment on the server; client success is not trusted.',
          ),
        ),
      );
      setState(_reload);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$error')));
      }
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
                          trailing: const Text('Pay'),
                          onTap: () => _purchase(plan),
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
            Text(
              RazorpayConfig.fromEnvironment().isConfigured
                  ? 'Razorpay sandbox credentials are loaded from the environment.'
                  : 'Razorpay sandbox credentials are not configured. Live keys are never stored in the app.',
            ),
          ],
        ),
      ),
    );
  }
}
