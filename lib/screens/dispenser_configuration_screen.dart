import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/outlet_repository.dart';

class DispenserConfigurationScreen extends StatelessWidget {
  final String outletId;
  final OutletRepository repository;

  const DispenserConfigurationScreen({
    super.key,
    required this.outletId,
    required this.repository,
  });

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
              const Text(
                'Configure each physical dispensing machine separately.',
                style: TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 16),
              ...pumps.map(
                (pump) =>
                    _PumpConfigurationCard(pump: pump, repository: repository),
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

  const _PumpConfigurationCard({required this.pump, required this.repository});

  @override
  State<_PumpConfigurationCard> createState() => _PumpConfigurationCardState();
}

class _PumpConfigurationCardState extends State<_PumpConfigurationCard> {
  final _labelController = TextEditingController();

  bool _savingLabel = false;

  @override
  void initState() {
    super.initState();
    _labelController.text = widget.pump.installationLabel ?? '';
  }

  @override
  void dispose() {
    _labelController.dispose();
    super.dispose();
  }

  String _newId(String prefix) {
    return '${prefix}_${DateTime.now().microsecondsSinceEpoch}';
  }

  Future<void> _saveMachineLabel() async {
    if (_labelController.text.trim().isEmpty) {
      _showMessage('Enter a machine name or label.');
      return;
    }

    setState(() => _savingLabel = true);

    try {
      await widget.repository.setPumpInstallationLabel(
        pumpId: widget.pump.id,
        label: _labelController.text.trim(),
      );

      if (mounted) {
        _showMessage('Machine label saved.');
      }
    } catch (error) {
      if (mounted) {
        _showMessage(error.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _savingLabel = false);
      }
    }
  }

  Future<void> _addFace() async {
    String enteredFaceName = '';

    try {
      final faceName = await showDialog<String>(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Add Machine Face'),
            content: TextFormField(
              autofocus: true,
              onChanged: (value) {
                enteredFaceName = value;
              },
              decoration: const InputDecoration(
                labelText: 'Face name',
                hintText: 'Example: Front, Back, Left, Right',
                border: OutlineInputBorder(),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  FocusScope.of(dialogContext).unfocus();
                  Navigator.of(dialogContext).pop();
                },
                child: const Text('CANCEL'),
              ),
              ElevatedButton(
                onPressed: () {
                  final value = enteredFaceName.trim();

                  if (value.isNotEmpty) {
                    FocusScope.of(dialogContext).unfocus();
                    Navigator.of(dialogContext).pop(value);
                  }
                },
                child: const Text('ADD FACE'),
              ),
            ],
          );
        },
      );

      if (!mounted || faceName == null) return;

      final faces = await widget.repository.getPumpFaces(widget.pump.id);

      await widget.repository.addPumpFace(
        id: _newId('face'),
        pumpId: widget.pump.id,
        faceName: faceName,
        faceOrder: faces.length + 1,
      );

      if (!mounted) return;

      setState(() {});
      _showMessage('$faceName face added.');
    } catch (error) {
      if (mounted) {
        _showMessage('Could not add face: $error');
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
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
                labelText: 'Installation name (optional)',
                hintText: 'Example: Front Machine',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: _savingLabel ? null : _saveMachineLabel,
              child: const Text('SAVE MACHINE NAME'),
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
                  return const Padding(
                    padding: EdgeInsets.all(12),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                if (snapshot.hasError) {
                  return Text('Could not load faces: ${snapshot.error}');
                }

                final faces = snapshot.data ?? [];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (faces.isEmpty)
                      const Text(
                        'No faces added yet. Add the actual faces '
                        'of this machine.',
                        style: TextStyle(color: Colors.blueGrey),
                      ),
                    ...faces.map(
                      (face) => _FaceConfigurationCard(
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
    required this.face,
    required this.pump,
    required this.repository,
  });

  @override
  State<_FaceConfigurationCard> createState() => _FaceConfigurationCardState();
}

class _FaceConfigurationCardState extends State<_FaceConfigurationCard> {
  String _newId() {
    return 'nozzle_${DateTime.now().microsecondsSinceEpoch}';
  }

  Future<void> _addNozzle(List<Nozzle> existingNozzles) async {
    String nozzleName = 'N-${existingNozzles.length + 1}';
    String positionText = '${existingNozzles.length + 1}';
    String officialFuel = 'MS';
    String physicalFuel = 'MS';

    try {
      final result = await showDialog<bool>(
        context: context,
        builder: (dialogContext) {
          return StatefulBuilder(
            builder: (context, updateDialog) {
              return AlertDialog(
                title: const Text('Add Nozzle'),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        initialValue: nozzleName,
                        decoration: const InputDecoration(
                          labelText: 'Nozzle identification',
                          hintText: 'Example: N-1',
                        ),
                        onChanged: (value) {
                          nozzleName = value;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        initialValue: positionText,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Position number',
                          hintText: 'Example: 1',
                        ),
                        onChanged: (value) {
                          positionText = value;
                        },
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        initialValue: officialFuel,
                        decoration: const InputDecoration(
                          labelText: 'Official fuel type',
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'MS',
                            child: Text('MS - Petrol'),
                          ),
                          DropdownMenuItem(
                            value: 'HSD',
                            child: Text('HSD - Diesel'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            updateDialog(() {
                              officialFuel = value;
                            });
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
                          DropdownMenuItem(
                            value: 'MS',
                            child: Text('MS - Petrol'),
                          ),
                          DropdownMenuItem(
                            value: 'HSD',
                            child: Text('HSD - Diesel'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            updateDialog(() {
                              physicalFuel = value;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Check the physical nozzle against the official '
                        'hard-copy record before saving.',
                        style: TextStyle(color: Colors.blueGrey, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      FocusScope.of(dialogContext).unfocus();
                      Navigator.of(dialogContext).pop(false);
                    },
                    child: const Text('CANCEL'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      final position = int.tryParse(positionText.trim());

                      if (nozzleName.trim().isEmpty ||
                          position == null ||
                          position < 1) {
                        return;
                      }

                      FocusScope.of(dialogContext).unfocus();
                      Navigator.of(dialogContext).pop(true);
                    },
                    child: const Text('SAVE NOZZLE'),
                  ),
                ],
              );
            },
          );
        },
      );

      if (!mounted || result != true) return;

      final position = int.parse(positionText.trim());

      if (officialFuel != physicalFuel) {
        throw StateError(
          'Fuel type mismatch. Official record says $officialFuel '
          'but physical check says $physicalFuel. '
          'Correct the selection before saving.',
        );
      }

      await widget.repository.addNozzle(
        id: _newId(),
        outletId: widget.pump.outletId,
        pumpId: widget.pump.id,
        faceId: widget.face.id,
        nozzleNumber: nozzleName.trim(),
        positionNumber: position,
        fuelType: officialFuel,
      );

      final savedNozzles = await widget.repository.getNozzlesForFace(
        widget.face.id,
      );

      final savedNozzle = savedNozzles.firstWhere(
        (nozzle) => nozzle.positionNumber == position,
      );

      await widget.repository.verifyNozzleFuelType(
        nozzleId: savedNozzle.id,
        physicallyCheckedFuelType: physicalFuel,
      );

      if (!mounted) return;

      setState(() {});
      _showMessage('Nozzle saved and verified.');
    } catch (error) {
      if (mounted) {
        _showMessage('Could not save nozzle: $error');
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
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
            Text(
              widget.face.faceName,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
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
                        trailing: Icon(
                          nozzle.isVerified
                              ? Icons.verified
                              : Icons.warning_amber,
                          color: nozzle.isVerified
                              ? Colors.green
                              : Colors.orange,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: () => _addNozzle(nozzles),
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
