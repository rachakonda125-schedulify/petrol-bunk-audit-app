import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/authentication_repository.dart';
import '../data/outlet_repository.dart';
import 'owner_dashboard_screen.dart';

class DispenserConfigurationScreen extends StatelessWidget {
  final String outletId;
  final OutletRepository repository;
  final AuthenticatedSession? session;
  final int expectedMsNozzles;
  final int expectedHsdNozzles;

  const DispenserConfigurationScreen({
    super.key,
    required this.outletId,
    required this.repository,
    this.session,
    this.expectedMsNozzles = 0,
    this.expectedHsdNozzles = 0,
  });

  Future<void> _continueToDashboard(BuildContext context) async {
    try {
      final outlet = await repository.getOutlet(outletId);

      if (outlet == null) {
        throw StateError('Outlet details could not be found.');
      }

      final pumps = await repository.getPumps(outletId);

      int msCount = 0;
      int hsdCount = 0;

      for (final pump in pumps) {
        final faces = await repository.getPumpFaces(pump.id);

        for (final face in faces) {
          final nozzles = await repository.getNozzlesForFace(face.id);

          for (final nozzle in nozzles) {
            if (nozzle.fuelType == 'MS') {
              msCount++;
            } else if (nozzle.fuelType == 'HSD') {
              hsdCount++;
            }
          }
        }
      }

      if (!context.mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => OwnerDashboardScreen(
            outletId: outletId,
            ownerName: outlet.ownerName,
            outletName: outlet.name,
            numberOfPumps: pumps.length,
            msNozzleCount: msCount,
            hsdNozzleCount: hsdCount,
            session: session,
            database: repository.database,
          ),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not continue to dashboard: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dispenser Configuration')),
      body: FutureBuilder<List<Pump>>(
        future: repository.getPumps(outletId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final pumps = snapshot.data ?? [];

          if (pumps.isEmpty) {
            return const Center(
              child: Text('No dispenser machines found for this outlet.'),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Outlet registered. Planned nozzle configuration: '
                '$expectedMsNozzles MS and $expectedHsdNozzles HSD '
                '(${expectedMsNozzles + expectedHsdNozzles} total).',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              const Text(
                'Configure each physical dispensing machine separately.',
                style: TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 16),
              ...pumps.map(
                (pump) => _PumpConfigurationCard(
                  key: ValueKey(pump.id),
                  pump: pump,
                  repository: repository,
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () => _continueToDashboard(context),
                icon: const Icon(Icons.dashboard),
                label: const Text('SAVE CONFIGURATION & CONTINUE'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _PumpConfigurationCard extends StatefulWidget {
  final Pump pump;
  final OutletRepository repository;

  const _PumpConfigurationCard({
    super.key,
    required this.pump,
    required this.repository,
  });

  @override
  State<_PumpConfigurationCard> createState() => _PumpConfigurationCardState();
}

class _PumpConfigurationCardState extends State<_PumpConfigurationCard> {
  late final TextEditingController _labelController;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _labelController = TextEditingController(
      text: widget.pump.installationLabel ?? '',
    );
  }

  @override
  void dispose() {
    _labelController.dispose();
    super.dispose();
  }

  String _newId(String prefix) =>
      '${prefix}_${DateTime.now().microsecondsSinceEpoch}';

  void _message(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<bool> _confirm(String title, String message) async {
    return await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text(title),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('CANCEL'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: const Text('CONFIRM'),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _saveMachineLabel() async {
    if (_labelController.text.trim().isEmpty) {
      _message('Enter a machine name or label.');
      return;
    }

    setState(() => _busy = true);
    try {
      await widget.repository.setPumpInstallationLabel(
        pumpId: widget.pump.id,
        label: _labelController.text.trim(),
      );
      _message('Machine name saved.');
    } catch (e) {
      _message('Could not save machine name: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _deleteMachine() async {
    final confirmed = await _confirm(
      'Delete machine?',
      'Only an empty machine can be deleted. Machines with faces or '
          'nozzle records cannot be deleted.',
    );
    if (!confirmed) return;

    try {
      await widget.repository.deletePumpIfEmpty(widget.pump.id);
      if (mounted) setState(() {});
      _message('Machine deleted.');
    } catch (e) {
      _message(e.toString());
    }
  }

  Future<void> _addFace() async {
    String name = '';

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Machine Face'),
        content: TextFormField(
          autofocus: true,
          onChanged: (value) => name = value,
          decoration: const InputDecoration(
            labelText: 'Face name',
            hintText: 'Front, Back, Left, Right',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () {
              if (name.trim().isNotEmpty) {
                Navigator.pop(dialogContext, name.trim());
              }
            },
            child: const Text('ADD FACE'),
          ),
        ],
      ),
    );

    if (!mounted || result == null) return;

    try {
      final faces = await widget.repository.getPumpFaces(widget.pump.id);
      await widget.repository.addPumpFace(
        id: _newId('face'),
        pumpId: widget.pump.id,
        faceName: result,
        faceOrder: faces.length + 1,
      );
      if (mounted) setState(() {});
      _message('$result face added.');
    } catch (e) {
      _message('Could not add face: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 18),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Dispenser Machine ${widget.pump.pumpNumber}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173B78),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _labelController,
              decoration: const InputDecoration(
                labelText: 'Installation name',
                hintText: 'Example: Front Machine',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _busy ? null : _saveMachineLabel,
                    child: const Text('SAVE MACHINE NAME'),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  tooltip: 'Delete empty machine',
                  onPressed: _busy ? null : _deleteMachine,
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                ),
              ],
            ),
            const Divider(height: 28),
            const Text(
              'Machine Faces',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            FutureBuilder<List<PumpFace>>(
              future: widget.repository.getPumpFaces(widget.pump.id),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Text('Could not load faces: ${snapshot.error}');
                }

                final faces = snapshot.data ?? [];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (faces.isEmpty) const Text('No faces added yet.'),
                    ...faces.map(
                      (face) => _FaceConfigurationCard(
                        key: ValueKey(face.id),
                        face: face,
                        pump: widget.pump,
                        repository: widget.repository,
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: _addFace,
              icon: const Icon(Icons.add),
              label: const Text('ADD MACHINE FACE'),
            ),
          ],
        ),
      ),
    );
  }
}

class _FaceConfigurationCard extends StatefulWidget {
  final PumpFace face;
  final Pump pump;
  final OutletRepository repository;

  const _FaceConfigurationCard({
    super.key,
    required this.face,
    required this.pump,
    required this.repository,
  });

  @override
  State<_FaceConfigurationCard> createState() => _FaceConfigurationCardState();
}

class _FaceConfigurationCardState extends State<_FaceConfigurationCard> {
  final bool _busy = false;

  String _newId() => 'nozzle_${DateTime.now().microsecondsSinceEpoch}';

  void _message(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<bool> _confirm(String title, String message) async {
    return await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text(title),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('CANCEL'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: const Text('CONFIRM'),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _editFace() async {
    String name = widget.face.faceName;

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Rename Machine Face'),
        content: TextFormField(
          initialValue: widget.face.faceName,
          autofocus: true,
          onChanged: (value) => name = value,
          decoration: const InputDecoration(
            labelText: 'Face name',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () {
              if (name.trim().isNotEmpty) {
                Navigator.pop(dialogContext, name.trim());
              }
            },
            child: const Text('SAVE'),
          ),
        ],
      ),
    );

    if (result == null) return;

    try {
      await widget.repository.updatePumpFace(
        faceId: widget.face.id,
        faceName: result,
      );
      if (mounted) setState(() {});
      _message('Face renamed.');
    } catch (e) {
      _message('Could not rename face: $e');
    }
  }

  Future<void> _deleteFace() async {
    final confirmed = await _confirm(
      'Delete ${widget.face.faceName} face?',
      'Only a face without nozzle records can be deleted.',
    );
    if (!confirmed) return;

    try {
      await widget.repository.deletePumpFaceIfEmpty(widget.face.id);
      if (mounted) setState(() {});
      _message('Face deleted.');
    } catch (e) {
      _message(e.toString());
    }
  }

  Future<void> _addNozzle(List<Nozzle> existingNozzles) async {
    String name = 'N-${existingNozzles.length + 1}';
    String positionText = '${existingNozzles.length + 1}';
    String officialFuel = 'MS';
    String physicalFuel = 'MS';

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, updateDialog) => AlertDialog(
          title: const Text('Add Nozzle'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  initialValue: name,
                  decoration: const InputDecoration(
                    labelText: 'Nozzle identification',
                    hintText: 'Example: N-1',
                  ),
                  onChanged: (value) => name = value,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  initialValue: positionText,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Position number',
                  ),
                  onChanged: (value) => positionText = value,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: officialFuel,
                  decoration: const InputDecoration(
                    labelText: 'Official fuel type',
                  ),
                  items: const [
                    DropdownMenuItem(value: 'MS', child: Text('MS - Petrol')),
                    DropdownMenuItem(value: 'HSD', child: Text('HSD - Diesel')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      updateDialog(() => officialFuel = value);
                    }
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: physicalFuel,
                  decoration: const InputDecoration(
                    labelText: 'Physically checked fuel type',
                  ),
                  items: const [
                    DropdownMenuItem(value: 'MS', child: Text('MS - Petrol')),
                    DropdownMenuItem(value: 'HSD', child: Text('HSD - Diesel')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      updateDialog(() => physicalFuel = value);
                    }
                  },
                ),
                const SizedBox(height: 12),
                const Text(
                  'Check the physical nozzle against the official record.',
                  style: TextStyle(color: Colors.blueGrey, fontSize: 12),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('CANCEL'),
            ),
            ElevatedButton(
              onPressed: () {
                final position = int.tryParse(positionText.trim());
                if (name.trim().isNotEmpty &&
                    position != null &&
                    position > 0) {
                  Navigator.pop(dialogContext, true);
                }
              },
              child: const Text('SAVE NOZZLE'),
            ),
          ],
        ),
      ),
    );

    if (result != true || !mounted) return;

    try {
      final position = int.parse(positionText.trim());

      if (officialFuel != physicalFuel) {
        throw StateError(
          'Fuel mismatch. Official: $officialFuel; physical: $physicalFuel.',
        );
      }

      await widget.repository.addNozzle(
        id: _newId(),
        outletId: widget.pump.outletId,
        pumpId: widget.pump.id,
        faceId: widget.face.id,
        nozzleNumber: name.trim(),
        positionNumber: position,
        fuelType: officialFuel,
      );

      final saved = await widget.repository.getNozzlesForFace(widget.face.id);
      final nozzle = saved.firstWhere((n) => n.positionNumber == position);

      await widget.repository.verifyNozzleFuelType(
        nozzleId: nozzle.id,
        physicallyCheckedFuelType: physicalFuel,
      );

      if (mounted) setState(() {});
      _message('Nozzle saved and verified.');
    } catch (e) {
      _message('Could not save nozzle: $e');
    }
  }

  Future<void> _editNozzle(Nozzle nozzle) async {
    String name = nozzle.nozzleNumber;
    String positionText = nozzle.positionNumber.toString();
    String officialFuel = nozzle.fuelType;
    String physicalFuel = nozzle.physicallyVerifiedFuelType ?? nozzle.fuelType;

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, updateDialog) => AlertDialog(
          title: const Text('Edit Nozzle'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  initialValue: name,
                  decoration: const InputDecoration(
                    labelText: 'Nozzle identification',
                  ),
                  onChanged: (value) => name = value,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  initialValue: positionText,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Position number',
                  ),
                  onChanged: (value) => positionText = value,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: officialFuel,
                  decoration: const InputDecoration(
                    labelText: 'Official fuel type',
                  ),
                  items: const [
                    DropdownMenuItem(value: 'MS', child: Text('MS - Petrol')),
                    DropdownMenuItem(value: 'HSD', child: Text('HSD - Diesel')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      updateDialog(() => officialFuel = value);
                    }
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: physicalFuel,
                  decoration: const InputDecoration(
                    labelText: 'Physically checked fuel type',
                  ),
                  items: const [
                    DropdownMenuItem(value: 'MS', child: Text('MS - Petrol')),
                    DropdownMenuItem(value: 'HSD', child: Text('HSD - Diesel')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      updateDialog(() => physicalFuel = value);
                    }
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('CANCEL'),
            ),
            ElevatedButton(
              onPressed: () {
                final position = int.tryParse(positionText.trim());
                if (name.trim().isNotEmpty &&
                    position != null &&
                    position > 0) {
                  Navigator.pop(dialogContext, true);
                }
              },
              child: const Text('SAVE CHANGES'),
            ),
          ],
        ),
      ),
    );

    if (result != true || !mounted) return;

    try {
      await widget.repository.updateNozzle(
        nozzleId: nozzle.id,
        nozzleNumber: name.trim(),
        positionNumber: int.parse(positionText.trim()),
        fuelType: officialFuel,
        physicallyCheckedFuelType: physicalFuel,
      );
      if (mounted) setState(() {});
      _message('Nozzle updated.');
    } catch (e) {
      _message('Could not edit nozzle: $e');
    }
  }

  Future<void> _deleteNozzle(Nozzle nozzle) async {
    final hasReadings = await widget.repository.hasNozzleReadings(nozzle.id);

    if (!mounted) return;

    final confirmed = await _confirm(
      hasReadings ? 'Archive nozzle?' : 'Delete nozzle?',
      hasReadings
          ? 'This nozzle has saved readings. It will be deactivated '
                'so historical records remain protected.'
          : 'This nozzle has no saved readings and will be permanently deleted.',
    );

    if (!confirmed) return;

    try {
      await widget.repository.deleteOrArchiveNozzle(nozzle.id);
      if (mounted) setState(() {});
      _message(hasReadings ? 'Nozzle archived.' : 'Nozzle deleted.');
    } catch (e) {
      _message('Could not remove nozzle: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFF3F6FC),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.face.faceName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Rename face',
                  onPressed: _busy ? null : _editFace,
                  icon: const Icon(Icons.edit, size: 20),
                ),
                IconButton(
                  tooltip: 'Delete empty face',
                  onPressed: _busy ? null : _deleteFace,
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                ),
              ],
            ),
            const SizedBox(height: 8),
            FutureBuilder<List<Nozzle>>(
              future: widget.repository.getNozzlesForFace(widget.face.id),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Text('Could not load nozzles: ${snapshot.error}');
                }

                final nozzles = snapshot.data ?? [];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (nozzles.isEmpty) const Text('No nozzles added yet.'),
                    ...nozzles.map(
                      (nozzle) => ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.local_gas_station),
                        title: Text(
                          '${nozzle.nozzleNumber} '
                          '(Position ${nozzle.positionNumber})',
                        ),
                        subtitle: Text(
                          '${nozzle.fuelType} • '
                          '${nozzle.isVerified ? "Verified" : "Not verified"}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              nozzle.isVerified
                                  ? Icons.verified
                                  : Icons.warning_amber,
                              color: nozzle.isVerified
                                  ? Colors.green
                                  : Colors.orange,
                            ),
                            PopupMenuButton<String>(
                              onSelected: (action) {
                                if (action == 'edit') {
                                  _editNozzle(nozzle);
                                } else if (action == 'delete') {
                                  _deleteNozzle(nozzle);
                                }
                              },
                              itemBuilder: (context) => const [
                                PopupMenuItem(
                                  value: 'edit',
                                  child: Text('Edit nozzle'),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text('Delete / Archive'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: _busy ? null : () => _addNozzle(nozzles),
                      icon: const Icon(Icons.add),
                      label: const Text('ADD NOZZLE'),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
