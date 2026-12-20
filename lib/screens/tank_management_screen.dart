import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/database_provider.dart';
import '../data/stock_repository.dart';
import '../data/tank_repository.dart';
import '../domain/app_role.dart';
import '../domain/business_day.dart';
import '../widgets/authenticated_session_guard.dart';
import 'calibration_management_screen.dart';

class TankManagementScreen extends StatefulWidget {
  const TankManagementScreen({super.key, required this.session});

  final AuthenticatedSession session;

  @override
  State<TankManagementScreen> createState() => _TankManagementScreenState();
}

class _TankManagementScreenState extends State<TankManagementScreen> {
  late final TankRepository _tanks;
  late final StockRepository _stock;
  late Future<List<Tank>> _future;
  final _number = TextEditingController();
  final _capacity = TextEditingController();
  String _productId = productRegularPetrol;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _tanks = TankRepository(appDatabase, authenticationRepository);
    _stock = StockRepository(appDatabase, authenticationRepository);
    _future = _tanks.getActiveTanks(widget.session.outletId);
  }

  @override
  void dispose() {
    _number.dispose();
    _capacity.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    setState(() => _saving = true);
    try {
      final litres = double.parse(_capacity.text.trim());
      await _tanks.createTank(
        actor: widget.session,
        id: 'tank_${widget.session.outletId}_${_number.text.trim()}',
        tankNumber: int.parse(_number.text.trim()),
        productId: _productId,
        capacityMilliLitres: (litres * 1000).round(),
      );
      setState(() {
        _future = _tanks.getActiveTanks(widget.session.outletId);
      });
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$error')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final role = widget.session.role;
    if (role != AppRole.owner && role != AppRole.manager) {
      return const Scaffold(
        body: Center(child: Text('Owner or Manager access is required.')),
      );
    }
    return AuthenticatedSessionGuard(
      session: widget.session,
      child: Scaffold(
        appBar: AppBar(title: const Text('Tank Stock Management')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextField(
              controller: _number,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Tank number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _productId,
              decoration: const InputDecoration(
                labelText: 'Product',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: productRegularPetrol,
                  child: Text('Regular Petrol'),
                ),
                DropdownMenuItem(
                  value: productPowerPetrol,
                  child: Text('Power/Speed Petrol'),
                ),
                DropdownMenuItem(value: productDiesel, child: Text('Diesel')),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _productId = value);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _capacity,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Capacity (litres)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _saving ? null : _create,
              child: const Text('ADD TANK'),
            ),
            const SizedBox(height: 16),
            FutureBuilder<List<Tank>>(
              future: _future,
              builder: (context, snapshot) {
                final tanks = snapshot.data ?? const <Tank>[];
                if (tanks.isEmpty) {
                  return const Text('No tanks configured. Add 2 to 5 tanks.');
                }
                return Column(
                  children: tanks
                      .map(
                        (tank) => ListTile(
                          title: Text(
                            'Tank ${tank.tankNumber} • ${productDisplayName(tank.productId)}',
                          ),
                          subtitle: Text(
                            'Capacity ${tank.capacityMilliLitres / 1000} L',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CalibrationManagementScreen(
                                session: widget.session,
                                tank: tank,
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                );
              },
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () async {
                try {
                  await _stock.reconcile(actor: widget.session);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Stock reconciliation saved.')),
                  );
                } catch (error) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text('$error')));
                }
              },
              child: const Text('SAVE STOCK RECONCILIATION'),
            ),
          ],
        ),
      ),
    );
  }
}
