// lib/models/solar_result.dart
class SolarResult {
  final double systemKw;
  final double dailyKwh;
  final double monthlyKwh;
  final double annualKwh;
  final double estimatedMonthlySavingsRs;

  // New fields (installation cost)
  final double solarCapacityKw;     // JS: (roofArea * 0.1 * sunlightHours * 0.15)
  final int installationCostRs;     // JS: Math.round(roofArea * 1200)
  final int subsidyRs;              // JS: Math.round(installationCost * 0.3)
  final int monthlySavingsRs;       // JS: Math.round(monthlyBill * 0.8) OR estimated fallback
  final double? paybackYears;       // JS: (installationCost / (monthlySavings * 12)).toFixed(1)

  SolarResult({
    required this.systemKw,
    required this.dailyKwh,
    required this.monthlyKwh,
    required this.annualKwh,
    required this.estimatedMonthlySavingsRs,
    required this.solarCapacityKw,
    required this.installationCostRs,
    required this.subsidyRs,
    required this.monthlySavingsRs,
    required this.paybackYears,
  });
}
