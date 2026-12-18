enum FuelType { ms, hsd }

extension FuelTypeExtension on FuelType {
  String get code {
    switch (this) {
      case FuelType.ms:
        return 'MS';
      case FuelType.hsd:
        return 'HSD';
    }
  }

  String get displayName {
    switch (this) {
      case FuelType.ms:
        return 'Petrol';
      case FuelType.hsd:
        return 'Diesel';
    }
  }
}
