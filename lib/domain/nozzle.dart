import 'fuel_type.dart';

class Nozzle {
  final String id;
  final String outletId;
  final String pumpId;
  final String nozzleNumber;
  final FuelType fuelType;
  final bool isActive;

  const Nozzle({
    required this.id,
    required this.outletId,
    required this.pumpId,
    required this.nozzleNumber,
    required this.fuelType,
    this.isActive = true,
  });

  Nozzle copyWith({String? pumpId, String? nozzleNumber, bool? isActive}) {
    return Nozzle(
      id: id,
      outletId: outletId,
      pumpId: pumpId ?? this.pumpId,
      nozzleNumber: nozzleNumber ?? this.nozzleNumber,
      fuelType: fuelType,
      isActive: isActive ?? this.isActive,
    );
  }
}
