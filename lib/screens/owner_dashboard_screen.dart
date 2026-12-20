import 'package:material_ui/material_ui.dart';

import 'shift_management_screen.dart';
import '../data/authentication_repository.dart';
import '../data/app_database.dart';
import '../data/dashboard_sales_repository.dart';
import '../data/database_provider.dart';
import '../data/outlet_repository.dart';
import '../domain/app_role.dart';
import 'dispenser_configuration_screen.dart';
import 'employee_management_screen.dart';
import 'manager_accounts_screen.dart';
import 'nozzle_product_mapping_screen.dart';
import 'payment_handover_screen.dart';
import 'pump_operator_accounts_screen.dart';
import '../widgets/authenticated_session_guard.dart';

class OwnerDashboardScreen extends StatelessWidget {
  final String? outletId;
  final String ownerName;
  final String outletName;
  final int numberOfPumps;
  final int msNozzleCount;
  final int hsdNozzleCount;
  final AuthenticatedSession? session;
  final AppDatabase? database;

  const OwnerDashboardScreen({
    super.key,
    this.outletId,
    required this.ownerName,
    required this.outletName,
    required this.numberOfPumps,
    required this.msNozzleCount,
    required this.hsdNozzleCount,
    this.session,
    this.database,
  });

  int get totalNozzles => msNozzleCount + hsdNozzleCount;

  @override
  Widget build(BuildContext context) {
    if (session != null &&
        session!.role != AppRole.owner &&
        session!.role != AppRole.manager) {
      return const Scaffold(
        body: Center(child: Text('Owner or Manager access is required.')),
      );
    }
    final dashboard = Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: Text(
          session?.role == AppRole.manager
              ? 'Manager Dashboard'
              : 'Owner Dashboard',
        ),
        backgroundColor: const Color(0xFFF5F7FB),
        foregroundColor: const Color(0xFF173B78),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome, $ownerName',
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF173B78),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                outletName,
                style: const TextStyle(fontSize: 15, color: Colors.blueGrey),
              ),
              const SizedBox(height: 25),
              const Text(
                'Business Overview',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              FutureBuilder<DashboardSalesSummary>(
                future: outletId == null
                    ? Future.value(DashboardSalesSummary.empty)
                    : DashboardSalesRepository(database ?? appDatabase)
                        .loadOutletSummary(outletId!),
                builder: (context, snapshot) {
                  final summary = snapshot.data ?? DashboardSalesSummary.empty;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSummaryCard(
                        title: 'Total Fuel Sales',
                        value: formatLitres(summary.totalNetMilliLitres),
                        subtitle: formatRupees(summary.totalSalesPaise),
                        icon: Icons.local_gas_station,
                      ),
                      const SizedBox(height: 12),
                      _buildSummaryCard(
                        title: 'Cash Handed Over',
                        value: formatRupees(summary.cashHandedOverPaise),
                        subtitle:
                            'Non-cash ${formatRupees(summary.nonCashPaise)}',
                        icon: Icons.payments_outlined,
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Fuel-wise Performance',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        children: [
                          Expanded(
                            child: _buildFuelCard(
                              title: 'Petrol (MS)',
                              litres: formatLitres(summary.msNetMilliLitres),
                              amount: formatRupees(summary.msSalesPaise),
                              rate: '—',
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildFuelCard(
                              title: 'Diesel (HSD)',
                              litres: formatLitres(summary.hsdNetMilliLitres),
                              amount: formatRupees(summary.hsdSalesPaise),
                              rate: '—',
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 25),
              const Text(
                'Available Stock',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              _buildStockCard(title: 'Petrol Stock (MS)', stock: 'Not entered'),
              const SizedBox(height: 12),
              _buildStockCard(
                title: 'Diesel Stock (HSD)',
                stock: 'Not entered',
              ),
              const SizedBox(height: 25),
              const Text(
                'Outlet Configuration',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _configurationRow('Number of Pumps', numberOfPumps),
                      const Divider(),
                      _configurationRow('MS (Petrol) Nozzles', msNozzleCount),
                      const Divider(),
                      _configurationRow('HSD (Diesel) Nozzles', hsdNozzleCount),
                      const Divider(),
                      _configurationRow(
                        'Total Nozzles',
                        totalNozzles,
                        bold: true,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'Operations',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              _buildOperationTile(
                icon: Icons.settings_input_component,
                title: 'Dispenser Configuration',
                subtitle: 'Finish faces and nozzles for each machine',
                onTap: () {
                  if (outletId == null || outletId!.isEmpty) return;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DispenserConfigurationScreen(
                        outletId: outletId!,
                        repository: OutletRepository(database ?? appDatabase),
                        session: session,
                        expectedMsNozzles: 4,
                        expectedHsdNozzles: 4,
                      ),
                    ),
                  );
                },
              ),
              if (session != null)
                _buildOperationTile(
                  icon: Icons.badge_outlined,
                  title: 'Employees',
                  subtitle: 'Create pump employees with optional login',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          EmployeeManagementScreen(session: session!),
                    ),
                  ),
                ),
              if (session?.role == AppRole.owner)
                _buildOperationTile(
                  icon: Icons.category_outlined,
                  title: 'Nozzle Product Mapping',
                  subtitle: 'Classify MS nozzles after physical verification',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          NozzleProductMappingScreen(session: session!),
                    ),
                  ),
                ),
              if (session != null)
                _buildOperationTile(
                  icon: Icons.payments_outlined,
                  title: 'Payment Handover',
                  subtitle: 'Record cash, UPI, card and cash differences',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PaymentHandoverScreen(session: session!),
                    ),
                  ),
                ),
              _buildOperationTile(
                icon: Icons.swap_horiz,
                title: 'Shift Management',
                subtitle: 'Create employee shifts and assign nozzles',
                onTap: () {
                  if (outletId == null || outletId!.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Outlet information is missing. Please register the outlet first.',
                        ),
                      ),
                    );
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ShiftManagementScreen(
                        outletId: outletId!,
                        session: session,
                      ),
                    ),
                  );
                },
              ),
              if (session?.role == AppRole.owner)
                _buildOperationTile(
                  icon: Icons.manage_accounts_outlined,
                  title: 'Manager Accounts',
                  subtitle: 'Create, reset or deactivate Managers',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ManagerAccountsScreen(session: session!),
                    ),
                  ),
                ),
              if (session?.role == AppRole.owner)
                _buildOperationTile(
                  icon: Icons.local_gas_station_outlined,
                  title: 'Pump Operator Accounts',
                  subtitle: 'Create or deactivate Pump Operator sign-ins',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          PumpOperatorAccountsScreen(session: session!),
                    ),
                  ),
                ),
              _buildOperationTile(
                icon: Icons.water_drop_outlined,
                title: 'Tank Dip Readings',
                subtitle: 'Monitor fuel stock measurements',
              ),
              _buildOperationTile(
                icon: Icons.bar_chart,
                title: 'Reports',
                subtitle: 'View sales and business reports',
              ),
            ],
          ),
        ),
      ),
    );
    final activeSession = session;
    if (activeSession == null) return dashboard;
    return AuthenticatedSessionGuard(session: activeSession, child: dashboard);
  }

  Widget _configurationRow(String label, int count, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: bold ? FontWeight.bold : FontWeight.w500,
          ),
        ),
        Text(
          '$count',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: bold ? 20 : 17,
            color: const Color(0xFF1746A2),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Icon(icon, size: 40, color: const Color(0xFF1746A2)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.blueGrey)),
                  const SizedBox(height: 7),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(subtitle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFuelCard({
    required String title,
    required String litres,
    required String amount,
    required String rate,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.local_gas_station,
              size: 30,
              color: Color(0xFF1746A2),
            ),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(
              litres,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(amount, style: const TextStyle(color: Colors.blueGrey)),
            const SizedBox(height: 6),
            Text(
              'Rate: ₹$rate/L',
              style: const TextStyle(color: Colors.blueGrey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStockCard({required String title, required String stock}) {
    return Card(
      elevation: 1,
      child: ListTile(
        leading: const Icon(
          Icons.inventory_2_outlined,
          color: Color(0xFF1746A2),
        ),
        title: Text(title),
        trailing: Text(
          stock,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.blueGrey,
          ),
        ),
      ),
    );
  }

  Widget _buildOperationTile({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return Card(
      elevation: 1,
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: const Color(0xFF1746A2)),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
