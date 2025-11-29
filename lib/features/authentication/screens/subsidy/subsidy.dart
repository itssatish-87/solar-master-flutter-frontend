import 'package:flutter/material.dart';
import 'package:urjaconnect/common/widgets/Appbar/custom_appbar.dart';
import 'package:urjaconnect/features/authentication/screens/subsidy/subsidy_data_map.dart';


class SubsidyScreen extends StatefulWidget {
  const SubsidyScreen({super.key});

  @override
  State<SubsidyScreen> createState() => SubsidyScreenState();
}

class SubsidyScreenState extends State<SubsidyScreen> {
  // STEP 2 – variables
  bool _showResult = false;
  String? _selectedState;
  String? _selectedCity;
  String? _selectedProject;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xFFEFF7F7),
        appBar: UcAppBar(
          title: "UrjaConnect",
          menuItems: [
            PopupMenuItem(
              child: const Text("Profile"),
              onTap: () {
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
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 10),

              // Description text
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  "Find available government subsidies and incentives\nfor your solar project.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.4,
                    color: Color(0xFF005B4F), // dark teal
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Main white card (State + City + Project + button)
              Center(
                child: FractionallySizedBox(
                  widthFactor: 0.80,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                          color: Colors.black.withOpacity(0.06),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ───────── STATE ─────────
                        const Text(
                          "State:",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF00695C),
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 6),

                        // STEP 3 – State dropdown
                        DropdownButtonFormField<String>(
                          value: _selectedState,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFF00796B),
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFF00796B),
                                width: 2,
                              ),
                            ),
                          ),
                          items: subsidyData.keys.map((state) {
                            return DropdownMenuItem(
                              value: state,
                              child: Text(state),
                            );
                          }).toList(),
                          onChanged: (v) {
                            setState(() {
                              _selectedState = v;
                              _selectedCity = null; // reset city
                              _showResult = false;
                            });
                          },
                        ),

                        const SizedBox(height: 18),

                        // ───────── CITY ─────────
                        if (_selectedState != null) ...[
                          const Text(
                            "City:",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF00695C),
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 6),

                          // STEP 4 – City dropdown (depends on state)
                          DropdownButtonFormField<String>(
                            value: _selectedCity,
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color(0xFF00796B),
                                  width: 1.5,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color(0xFF00796B),
                                  width: 2,
                                ),
                              ),
                            ),
                            items:
                            subsidyData[_selectedState]!.keys.map((city) {
                              return DropdownMenuItem(
                                value: city,
                                child: Text(city),
                              );
                            }).toList(),
                            onChanged: (v) {
                              setState(() {
                                _selectedCity = v;
                                _showResult = false;
                              });
                            },
                          ),

                          const SizedBox(height: 18),
                        ],

                        // ───────── PROJECT TYPE ─────────
                        const Text(
                          "Project Type:",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF00695C),
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 6),

                        // STEP 5 – Project type dropdown
                        DropdownButtonFormField<String>(
                          value: _selectedProject,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFF00796B),
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFF00796B),
                                width: 2,
                              ),
                            ),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: "Residential",
                              child: Text("Residential"),
                            ),
                            DropdownMenuItem(
                              value: "Commercial",
                              child: Text("Commercial"),
                            ),
                          ],
                          onChanged: (v) {
                            setState(() {
                              _selectedProject = v;
                              _showResult = false;
                            });
                          },
                        ),

                        const SizedBox(height: 22),

                        // ───────── BUTTON ─────────
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF00695C),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            // STEP 6 – Button logic
                            onPressed: () {
                              if (_selectedState != null &&
                                  _selectedCity != null &&
                                  _selectedProject == "Commercial") {
                                setState(() {
                                  _showResult = true;
                                });
                              } else {
                                setState(() {
                                  _showResult = false;
                                });

                                // Optional: show message if conditions not met
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        "Please select State, City and choose Commercial to see subsidy."),
                                  ),
                                );
                              }
                            },
                            child: const Text(
                              "Find Subsidies",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // STEP 7 – Dynamic Result card
              if (_showResult && _selectedState != null && _selectedCity != null)
                FractionallySizedBox(
                  widthFactor: 0.80,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                    decoration: BoxDecoration(
                      color: Colors.white,                           // pure white
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 12,
                          spreadRadius: 1,
                          offset: Offset(0, 4),
                          color: Colors.black.withOpacity(0.10),     // soft shadow
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${_selectedCity!} Commercial Solar Subsidy",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Color(0xFF004D40),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text.rich(
                          TextSpan(
                            children: [
                              const TextSpan(
                                text: "State: ",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(text: "${_selectedState!}\n"),
                              const TextSpan(
                                text: "Commercial: ",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text: subsidyData[_selectedState]![_selectedCity]!,
                              ),
                            ],
                            style: const TextStyle(
                              color: Color(0xFF004D40),
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),


              SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}
