import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/database_provider.dart';
import '../data/nozzle_product_mapping_repository.dart';
import '../data/outlet_repository.dart';
import '../domain/app_role.dart';
import '../widgets/authenticated_session_guard.dart';

class NozzleProductMappingScreen extends StatefulWidget {
  const NozzleProductMappingScreen({super.key, required this.session});

  final AuthenticatedSession session;

  @override
  State<NozzleProductMappingScreen> createState() =>
      _NozzleProductMappingScreenState();
}

class _NozzleProductMappingScreenState extends State<NozzleProductMappingScreen> {
  late Future<List<Nozzle>> _nozzlesFuture;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _nozzlesFuture = OutletRepository(appDatabase)
        .getActiveNozzlesForOutlet(widget.session.outletId);
  }

  Future<void> _classify(Nozzle nozzle, String productId) async {
    if (!await AuthenticatedSessionGuard.ensureActive(
      context,
      widget.session,
    )) {
      return;
    }
    try {
      await NozzleProductMappingRepository(
        appDatabase,
        authenticationRepository,
      ).classifyLegacyMsNozzle(
        actor: widget.session,
        nozzleId: nozzle.id,
        productId: productId,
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
        appBar: AppBar(title: const Text('Nozzle Product Mapping')),
        body: FutureBuilder<List<Nozzle>>(
          future: _nozzlesFuture,
          builder: (context, snapshot) {
            final nozzles = snapshot.data ?? const <Nozzle>[];
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'HSD nozzles map to Diesel. Unclassified MS nozzles stay unclassified until the Owner maps them after physical verification.',
                ),
                const SizedBox(height: 16),
                ...nozzles.map((nozzle) {
                  final classified = nozzle.productId != null;
                  return Card(
                    child: ListTile(
                      title: Text('Nozzle ${nozzle.nozzleNumber}'),
                      subtitle: Text(
                        classified
                            ? '${nozzle.fuelType} • ${nozzle.productId}'
                            : '${nozzle.fuelType} • unclassified',
                      ),
                      trailing: nozzle.fuelType == 'MS' && !classified
                          ? Wrap(
                              spacing: 8,
                              children: [
                                TextButton(
                                  onPressed: () => _classify(
                                    nozzle,
                                    'product_regular_petrol',
                                  ),
                                  child: const Text('Regular'),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      _classify(nozzle, 'product_power_petrol'),
                                  child: const Text('Power'),
                                ),
                              ],
                            )
                          : null,
                    ),
                  );
                }),
              ],
            );
          },
        ),
      ),
    );
  }
}
