// lib/utils/solar_calculator.dart
import '../../model/solar_result.dart';


class SolarCalculator {
  static SolarResult calculate({
    required double roofAreaSqft,
    required double sunlightHoursPerDay,
    double powerPerSqftKw = 0.017, // kW per sqft approx (17 W/sqft)
    double usableRoofFactor = 0.75,
    double systemLossFactor = 0.80,
    double electricityRateRs = 8.0,
    double? monthlyBillRs, // pass monthly bill if available
  }) {
    final usableArea = roofAreaSqft * usableRoofFactor;
    final rawSystemKw = usableArea * powerPerSqftKw;
    final systemKw = rawSystemKw * systemLossFactor;

    final dailyKwh = systemKw * sunlightHoursPerDay;
    final monthlyKwh = dailyKwh * 30;
    final annualKwh = dailyKwh * 365;

    final estimatedMonthlySavingsRs = monthlyKwh * electricityRateRs;

    // ---- JS formulas converted to Dart ----
    // solarCapacity (kW) from JS: (roofArea * 0.1 * sunlightHours * 0.15)
    final double solarCapacityKw = roofAreaSqft * 0.1 * sunlightHoursPerDay * 0.15;

    // installation cost: Math.round(roofArea * 1200)
    final int installationCostRs = (roofAreaSqft * 1200).round();

    // subsidy: Math.round(installationCost * 0.3)
    final int subsidyRs = (installationCostRs * 0.3).round();

    // monthly savings:
    // if user provided monthlyBillRs use the JS rule: Math.round(monthlyBill * 0.8)
    // otherwise fall back to estimatedMonthlySavingsRs (from energy generation)
    final int monthlySavingsRs = (monthlyBillRs != null && monthlyBillRs > 0)
        ? (monthlyBillRs * 0.8).round()
        : estimatedMonthlySavingsRs.round();

    // payback period in years:
    final double? paybackYears = (monthlySavingsRs > 0)
        ? (installationCostRs / (monthlySavingsRs * 12))
        : null; // null means cannot compute / infinite

    return SolarResult(
      systemKw: systemKw,
      dailyKwh: dailyKwh,
      monthlyKwh: monthlyKwh,
      annualKwh: annualKwh,
      estimatedMonthlySavingsRs: estimatedMonthlySavingsRs,
      solarCapacityKw: solarCapacityKw,
      installationCostRs: installationCostRs,
      subsidyRs: subsidyRs,
      monthlySavingsRs: monthlySavingsRs,
      paybackYears: paybackYears,
    );
  }
}
