class BusinessDay {
  const BusinessDay._();

  static DateTime startOf({
    required DateTime instant,
    required int startMinutes,
  }) {
    if (startMinutes < 0 || startMinutes >= 24 * 60) {
      throw ArgumentError('Business-day start must be between 00:00 and 23:59.');
    }
    final dayStart = DateTime(
      instant.year,
      instant.month,
      instant.day,
    ).add(Duration(minutes: startMinutes));
    if (instant.isBefore(dayStart)) {
      return dayStart.subtract(const Duration(days: 1));
    }
    return dayStart;
  }

  static DateTime endOf({
    required DateTime instant,
    required int startMinutes,
  }) => startOf(instant: instant, startMinutes: startMinutes).add(
    const Duration(days: 1),
  );

  static DateTime weekStart({
    required DateTime instant,
    required int startMinutes,
  }) {
    final day = startOf(instant: instant, startMinutes: startMinutes);
    return day.subtract(Duration(days: day.weekday - DateTime.monday));
  }

  static DateTime monthStart({
    required DateTime instant,
    required int startMinutes,
  }) {
    final day = startOf(instant: instant, startMinutes: startMinutes);
    return DateTime(day.year, day.month, 1).add(Duration(minutes: startMinutes));
  }
}

const productRegularPetrol = 'product_regular_petrol';
const productPowerPetrol = 'product_power_petrol';
const productDiesel = 'product_diesel';

const catalogProductIds = [
  productRegularPetrol,
  productPowerPetrol,
  productDiesel,
];

String productDisplayName(String? productId) => switch (productId) {
  productRegularPetrol => 'Regular Petrol',
  productPowerPetrol => 'Power/Speed Petrol',
  productDiesel => 'Diesel',
  _ => 'Unclassified',
};
