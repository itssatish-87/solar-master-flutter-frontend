// lib/screens/calculation_screen.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:urjaconnect/common/widgets/Appbar/custom_appbar.dart';
import 'package:urjaconnect/features/authentication/screens/solarcalculate/widget/header_image.dart';
import 'package:urjaconnect/features/authentication/screens/solarcalculate/widget/labeled_field.dart';
import 'package:urjaconnect/features/authentication/screens/solarcalculate/widget/last_result_card.dart';
import 'package:urjaconnect/features/authentication/screens/solarcalculate/widget/location_autocomplete.dart';

import '../../../../model/solar_result.dart';
import '../../../../utils/constants/solar_calculator.dart';

class SolarCalculationScreen extends StatefulWidget {
  const SolarCalculationScreen({super.key});

  @override
  State<SolarCalculationScreen> createState() => _SolarCalculationScreenState();
}

class _SolarCalculationScreenState extends State<SolarCalculationScreen> {
  final String headerImage = 'assets/images/solarpanel.png';

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _areaController = TextEditingController();
  final TextEditingController _sunlightController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _billController = TextEditingController();
  final TextEditingController _consumptionController = TextEditingController();

  bool _isCalculating = false;
  SolarResult? _lastResult;

  List<Map<String, dynamic>> _cityData = [];
  Map<String, Map<String, dynamic>> _cityLookup = {};
  Map<String, dynamic>? _lastSelectedCityData;
  bool _useCityDefaults = true;

  @override
  void initState() {
    super.initState();
    _loadCityData();
  }

  Future<void> _loadCityData() async {
    try {
      final jsonStr = await rootBundle.loadString('assets/city_data.json');
      final List<dynamic> data = json.decode(jsonStr);
      _cityData = data.map((e) => Map<String, dynamic>.from(e as Map)).toList();

      _cityLookup = {
        for (var item in _cityData)
          (item['city'] as String).toLowerCase(): {
            'city': item['city'],
            'state': item['state'],
            'sunHours': (item['sunHours'] as num).toDouble(),
            'rateRs': (item['rateRs'] as num).toDouble(),
            'subsidyPercent': item.containsKey('subsidyPercent') ? (item['subsidyPercent'] as num).toDouble() : 0.0,
          }
      };
      setState(() {});
    } catch (e) {
      _cityData = [
        {'city': 'Bangalore', 'state': 'Karnataka', 'sunHours': 5.0, 'rateRs': 8.0, 'subsidyPercent': 10}
      ];
      _cityLookup = {'bangalore': _cityData[0]};
      setState(() {});
    }
  }

  @override
  void dispose() {
    _areaController.dispose();
    _sunlightController.dispose();
    _locationController.dispose();
    _billController.dispose();
    _consumptionController.dispose();
    super.dispose();
  }

  double estimateRateFromBill(double monthlyBillRs, {double estimatedMonthlyConsumptionKwh = 300.0}) {
    if (monthlyBillRs <= 0) return 0.0;
    final cons = (estimatedMonthlyConsumptionKwh <= 0) ? 300.0 : estimatedMonthlyConsumptionKwh;
    return monthlyBillRs / cons;
  }

  void _applyCityDefaults(String cityName) {
    if (!_useCityDefaults) return;
    final key = cityName.toLowerCase();
    if (_cityLookup.containsKey(key)) {
      final data = _cityLookup[key]!;
      _lastSelectedCityData = data;
      if ((_sunlightController.text.trim().isEmpty) || double.tryParse(_sunlightController.text.trim()) == 0) {
        _sunlightController.text = (data['sunHours'] as double).toString();
      }
    }
  }

  Widget _resultRow(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6.0),
    child: Row(
      children: [Expanded(child: Text(label)), Text(value, style: TextStyle(fontWeight: FontWeight.bold))],
    ),
  );

  void _showResult(SolarResult result) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Estimated Solar Potential & Cost'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _resultRow('System Size', '${result.systemKw.toStringAsFixed(2)} kW'),
            _resultRow('Estimated Solar Capacity', '${result.solarCapacityKw.toStringAsFixed(2)} kW'),
            _resultRow('Daily', '${result.dailyKwh.toStringAsFixed(2)} kWh'),
            _resultRow('Monthly', '${result.monthlyKwh.toStringAsFixed(2)} kWh'),
            _resultRow('Annual', '${result.annualKwh.toStringAsFixed(2)} kWh'),
            SizedBox(height: 8),
            Divider(),
            _resultRow('Est. Monthly Savings (energy)', '₹ ${result.estimatedMonthlySavingsRs.toStringAsFixed(0)}'),
            _resultRow('Monthly Savings (from bill / fallback)', '₹ ${result.monthlySavingsRs}'),
            SizedBox(height: 8),
            Divider(),
            _resultRow('Approx. Installation Cost', '₹ ${result.installationCostRs}'),
            _resultRow('Estimated Subsidy (30%)', '₹ ${result.subsidyRs}'),
            _resultRow('Approx. Payback (years)', result.paybackYears != null ? '${result.paybackYears!.toStringAsFixed(1)}' : 'N/A'),
          ],
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Close'))],
      ),
    );
  }


  void _calculate() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isCalculating = true);

    final double area = double.tryParse(_areaController.text.trim()) ?? 0.0;
    final double userSunHours = double.tryParse(_sunlightController.text.trim()) ?? 0.0;
    final double? monthlyBill = double.tryParse(_billController.text.trim());
    final double? userConsumption = double.tryParse(_consumptionController.text.trim());

    double usedRate = 8.0;
    if (monthlyBill != null && monthlyBill > 0) {
      if (userConsumption != null && userConsumption > 0) {
        usedRate = monthlyBill / userConsumption;
      } else {
        usedRate = estimateRateFromBill(monthlyBill, estimatedMonthlyConsumptionKwh: 300.0);
      }
    } else if (_lastSelectedCityData != null) {
      usedRate = _lastSelectedCityData!['rateRs'] as double;
    }

    double usedSunHours = userSunHours;
    if ((usedSunHours <= 0) && (_lastSelectedCityData != null)) {
      usedSunHours = _lastSelectedCityData!['sunHours'] as double;
    }

    final result = SolarCalculator.calculate(
      roofAreaSqft: area,
      sunlightHoursPerDay: usedSunHours,
      electricityRateRs: usedRate,
      monthlyBillRs: monthlyBill, // pass this so monthly-savings-from-bill can be applied
    );


    setState(() {
      _isCalculating = false;
      _lastResult = result;
    });

    _showResult(result);
  }

  @override
  Widget build(BuildContext context) {
    final primary = Color(0xFF0B6A5A);
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFEEEEEE),
        appBar: UcAppBar(title: 'Solar Potential Calculator',showBackButton: true,
          menuItems: [
            PopupMenuItem(
              child: const Text("Profile"),
              onTap: () {
                // Handle profile
                debugPrint("Profile clicked");
              },
            ),
            PopupMenuItem(
              child: const Text("Settings"),
              onTap: () {
                debugPrint("Settings clicked");
              },
            ),
            PopupMenuItem(
              child: const Text("Logout"),
              onTap: () {
                debugPrint("Logout clicked");
              },
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: ConstrainedBox(

              constraints: BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 6),
                  Text('Estimate your rooftop solar power capacity and savings.',
                      style: TextStyle(fontSize: 16, color: Colors.grey[800]), textAlign: TextAlign.center),
                  SizedBox(height: 12),
                  Card(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 8,
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            if (headerImage.isNotEmpty) ...[
                              HeaderImage(assetPath: headerImage),
                              SizedBox(height: 12),
                            ],

                            // fields using LabeledField
                            LabeledField(
                              label: 'Roof Area (sq ft):',
                              hint: 'e.g., 500',
                              controller: _areaController,
                              keyboardType: TextInputType.numberWithOptions(decimal: true),
                              validator: (v) {
                                if ((v ?? '').trim().isEmpty) return 'Enter roof area';
                                final d = double.tryParse(v!.trim());
                                if (d == null || d <= 0) return 'Enter valid number';
                                return null;
                              },
                            ),

                            SizedBox(height: 12),

                            LabeledField(
                              label: 'Average Sunlight Hours per day:',
                              hint: 'e.g., 5 (optional if you select city)',
                              controller: _sunlightController,
                              keyboardType: TextInputType.numberWithOptions(decimal: true),
                            ),

                            SizedBox(height: 12),

                            SwitchListTile(
                              value: _useCityDefaults,
                              onChanged: (v) => setState(() => _useCityDefaults = v),
                              title: Text('Use city defaults (sun-hours & rate)'),
                              subtitle: Text('If on, values from selected city will be used when available'),
                            ),

                            SizedBox(height: 6),

                            Align(alignment: Alignment.centerLeft, child: Text('Location (City or Zip code):',
                                style: TextStyle(fontWeight: FontWeight.w700, color: primary))),
                            SizedBox(height: 8),

                            LocationAutocomplete(
                              cityData: _cityData,
                              cityLookup: _cityLookup,
                              controller: _locationController,
                              useCityDefaults: _useCityDefaults,
                              onSelected: (sel) {
                                if (_useCityDefaults) _applyCityDefaults(sel);
                              },
                            ),

                            SizedBox(height: 12),

                            LabeledField(
                              label: 'Monthly Electricity Bill (₹):',
                              hint: 'e.g., 2500 (optional)',
                              controller: _billController,
                              keyboardType: TextInputType.numberWithOptions(decimal: true),
                            ),

                            SizedBox(height: 12),

                            LabeledField(
                              label: 'Estimated monthly consumption (kWh) (optional):',
                              hint: 'e.g., 300 (enter to compute accurate rate from bill)',
                              controller: _consumptionController,
                              keyboardType: TextInputType.numberWithOptions(decimal: true),
                            ),

                            SizedBox(height: 16),

                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: _isCalculating ? null : _calculate,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primary,
                                  padding: EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  elevation: 4,
                                ),
                                child: _isCalculating
                                    ? SizedBox(height: 18, width: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                    : Text('Calculate Solar Potential', style: TextStyle(fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 18),

                  if (_lastResult != null) LastResultCard(result: _lastResult!),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
