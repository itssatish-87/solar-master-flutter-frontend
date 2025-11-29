// lib/widgets/last_result_card.dart
import 'package:flutter/material.dart';

import '../../../../../model/solar_result.dart';

class LastResultCard extends StatelessWidget {
  final SolarResult result;

  const LastResultCard({super.key, required this.result});

  Widget _row(String left, String right) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6.0),
    child: Row(
      children: [Expanded(child: Text(left)), Text(right, style: TextStyle(fontWeight: FontWeight.bold))],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text('Last Estimate', style: TextStyle(fontWeight: FontWeight.w700)),
            SizedBox(height: 8),
            _row('Estimated Solar Capacity', '${result.systemKw.toStringAsFixed(2)} kW'),
            _row('Monthly', '${result.monthlyKwh.toStringAsFixed(0)} kWh'),
            _row('Monthly Savings', '₹ ${result.estimatedMonthlySavingsRs.toStringAsFixed(0)}'),
            _row('Approx. Installation Cost', '₹ ${result.installationCostRs}'),
            _row('Estimated Subsidy (30%)', '₹ ${result.subsidyRs}'),
          ],
        ),
      ),
    );
  }
}
