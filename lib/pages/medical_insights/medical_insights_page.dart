import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/pages/medical_insights/chart_header.dart';
import 'package:iwellhub/pages/medical_insights/chart_view.dart';
import 'package:iwellhub/pages/medical_insights/highlights_section.dart';
import 'package:iwellhub/pages/medical_insights/range_display.dart';

class MedicalInsightsPage extends StatefulWidget {
  const MedicalInsightsPage({Key? key}) : super(key: key);

  @override
  State<MedicalInsightsPage> createState() => _MedicalInsightsPageState();
}

class _MedicalInsightsPageState extends State<MedicalInsightsPage> {
  bool isLoading = false;
  List<dynamic> insightsData = [];
  Map<String, dynamic>? selectedVital;
  String selectedMonth = '8'; // Default month (August)
  String selectedYear = '2024'; // Default year
  String previousMonth = '8'; // Initialize with default month
  String previousYear = '2024'; // Initialize with default year

  @override
  void initState() {
    super.initState();
    getInsightsData();
  }

  // Fetch data from the API based on selected month and year
  Future<void> getInsightsData() async {
    setState(() {
      isLoading = true;
    });

    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(
        APIEndpoints.vitalHistory,
        queryParams: {"month": selectedMonth, "year": selectedYear},
      ),
      onSuccess: (responseBody) {
        setState(() {
          insightsData = responseBody['vitals'];
          if (insightsData.isNotEmpty) {
            // If a vital is already selected, keep it; otherwise, select the first one
            if (selectedVital == null ||
                !insightsData.any((v) => v['name'] == selectedVital!['name'])) {
              selectedVital = insightsData[0];
            }
          } else {
            selectedVital = null;
          }
          isLoading = false;
          // Update previous month and year after successful fetch
          previousMonth = selectedMonth;
          previousYear = selectedYear;
        });
      },
      onError: (error) {
        setState(() {
          isLoading = false;
        });
        // Optionally, show a snackbar or dialog with the error message
      },
    );
  }

  // Open a dialog to select vital, month, and year
  void _openSelectionDialog() {
    showDialog(
      context: context,
      builder: (context) {
        String tempSelectedMonth = selectedMonth;
        String tempSelectedYear = selectedYear;
        String? tempSelectedVitalName = selectedVital?['name'];

        return AlertDialog(
          title: const Text('Select Vital and Date'),
          content: StatefulBuilder(
            builder: (context, setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Vital Selection Dropdown
                    DropdownButtonFormField<String>(
                      value: tempSelectedVitalName,
                      decoration: const InputDecoration(
                        labelText: 'Vital',
                      ),
                      items: insightsData
                          .map<DropdownMenuItem<String>>(
                            (vital) => DropdownMenuItem<String>(
                              value: vital['name'],
                              child: Text(vital['name']),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          tempSelectedVitalName = value;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    // Month Selection Dropdown
                    DropdownButtonFormField<String>(
                      value: tempSelectedMonth,
                      decoration: const InputDecoration(
                        labelText: 'Month',
                      ),
                      items: List.generate(12, (index) {
                        String monthValue = (index + 1).toString();
                        return DropdownMenuItem<String>(
                          value: monthValue,
                          child: Text(monthValue),
                        );
                      }),
                      onChanged: (value) {
                        setState(() {
                          tempSelectedMonth = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    // Year Selection Dropdown
                    DropdownButtonFormField<String>(
                      value: tempSelectedYear,
                      decoration: const InputDecoration(
                        labelText: 'Year',
                      ),
                      items: List.generate(10, (index) {
                        String year = (2020 + index).toString();
                        return DropdownMenuItem<String>(
                          value: year,
                          child: Text(year),
                        );
                      }),
                      onChanged: (value) {
                        setState(() {
                          tempSelectedYear = value!;
                        });
                      },
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Check if month or year has changed
                bool isMonthChanged = tempSelectedMonth != previousMonth;
                bool isYearChanged = tempSelectedYear != previousYear;

                if (isMonthChanged || isYearChanged) {
                  // If month or year changed, fetch new data
                  Map<String, dynamic>? newSelectedVital;
                  if (tempSelectedVitalName != null) {
                    newSelectedVital = insightsData.firstWhere(
                        (vital) => vital['name'] == tempSelectedVitalName,
                        orElse: () => null);
                  }

                  setState(() {
                    selectedMonth = tempSelectedMonth;
                    selectedYear = tempSelectedYear;
                    selectedVital = newSelectedVital ?? selectedVital;
                  });
                  Navigator.pop(context);
                  getInsightsData();
                } else {
                  // If only vital changed, update selectedVital without fetching data
                  if (tempSelectedVitalName != null &&
                      tempSelectedVitalName != selectedVital!['name']) {
                    Map<String, dynamic>? newSelectedVital;
                    newSelectedVital = insightsData.firstWhere(
                        (vital) => vital['name'] == tempSelectedVitalName,
                        orElse: () => null);

                    if (newSelectedVital != null) {
                      setState(() {
                        selectedVital = newSelectedVital;
                      });
                    }
                  }
                  Navigator.pop(context);
                }
              },
              child: const Text('Apply'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : selectedVital == null
              ? const Center(child: Text('No data available'))
              : SingleChildScrollView(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(48),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(50),
                              bottomRight: Radius.circular(50),
                            ),
                          ),
                          child: Column(
                            children: [
                              ChartHeader(
                                vitalName: selectedVital!['name'],
                                onSettingsPressed: _openSelectionDialog,
                              ),
                              const SizedBox(height: 16),
                              RangeDisplay(
                                range: selectedVital!['range'],
                                measurementPeriod:
                                    selectedVital!['measurementPeriod'],
                                unit: selectedVital!['unit'],
                              ),
                              const SizedBox(height: 16),
                              ChartView(
                                chartData: selectedVital!['chartData'],
                              ),
                              const SizedBox(height: 17),
                            ],
                          ),
                        ),
                        const SizedBox(height: 17),
                        HighlightsSection(
                          highlights: selectedVital!['highlights'],
                        ),
                        const SizedBox(height: 17),
                      ],
                    ),
                  ),
                ),
    );
  }
}
