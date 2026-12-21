class SubscriptionPlanDefinition {
  const SubscriptionPlanDefinition({
    required this.id,
    required this.code,
    required this.displayName,
    required this.durationDays,
    required this.pricePaise,
  });

  final String id;
  final String code;
  final String displayName;
  final int durationDays;
  final int pricePaise;
}

const gstInclusivePlans = [
  SubscriptionPlanDefinition(
    id: 'plan_monthly',
    code: 'MONTHLY',
    displayName: 'Monthly',
    durationDays: 30,
    pricePaise: 50000,
  ),
  SubscriptionPlanDefinition(
    id: 'plan_quarterly',
    code: 'QUARTERLY',
    displayName: 'Quarterly',
    durationDays: 90,
    pricePaise: 142500,
  ),
  SubscriptionPlanDefinition(
    id: 'plan_half_yearly',
    code: 'HALF_YEARLY',
    displayName: 'Half-yearly',
    durationDays: 182,
    pricePaise: 270000,
  ),
  SubscriptionPlanDefinition(
    id: 'plan_yearly',
    code: 'YEARLY',
    displayName: 'Yearly',
    durationDays: 365,
    pricePaise: 500000,
  ),
];

const trialDuration = Duration(days: 7);
const trialReminderDays = [5, 6, 7];

class GstBreakdown {
  const GstBreakdown({
    required this.taxablePaise,
    required this.gstPaise,
    required this.totalPaise,
    required this.status,
  });

  final int taxablePaise;
  final int gstPaise;
  final int totalPaise;
  final String status;
}

GstBreakdown calculateGstInclusive({
  required int totalPaise,
  int? rateBasisPoints,
  String confirmationStatus = 'PENDING_CA',
}) {
  if (confirmationStatus != 'CONFIRMED' || rateBasisPoints == null) {
    return GstBreakdown(
      taxablePaise: totalPaise,
      gstPaise: 0,
      totalPaise: totalPaise,
      status: 'PENDING_CA',
    );
  }
  final taxable = ((totalPaise * 10000) / (10000 + rateBasisPoints)).round();
  return GstBreakdown(
    taxablePaise: taxable,
    gstPaise: totalPaise - taxable,
    totalPaise: totalPaise,
    status: 'CONFIRMED',
  );
}

String formatPlanPrice(int paise) => '₹${(paise / 100).toStringAsFixed(0)}';
