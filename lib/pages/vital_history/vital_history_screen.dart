import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/pages/vital_history/vital_card.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:intl/intl.dart'; // For date formatting

class VitalHistoryScreen extends StatefulWidget {
  const VitalHistoryScreen({super.key});

  @override
  State<VitalHistoryScreen> createState() => _VitalHistoryScreenState();
}

class _VitalHistoryScreenState extends State<VitalHistoryScreen> {
  DateTime selectedDate = DateTime.now(); // Default date is set to current date
  final List<String> tags = ['All', 'Lung', 'Heart', 'Gut', 'Muscle'];
  String selectedTag = 'All'; // Track the selected tag
  bool isLoading = false;
  Map<String, dynamic> apiData = {}; // Changed from List to Map

  // Mapping categories to their respective image assets
  final Map<String, String> categoryImageMap = {
    'Lung': 'assets/images/vitals lung.png',
    'Heart': 'assets/images/vitals heart.png',
    'Gut': 'assets/images/vitals gut.png',
    'Muscle': 'assets/images/vitals muscle.png',
    // Add more categories and their images if needed
  };

  Future<void> getApiData() async {
    setState(() {
      isLoading = true;
    });
    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(
        APIEndpoints.vitalHistory,
        queryParams: {
          'month': selectedDate.month.toString(),
          'year': selectedDate.year.toString(),
        },
      ),
      onSuccess: (responseBody) {
        setState(() {
          isLoading = false;
          apiData = responseBody; // Assign entire response to apiData
        });
      },
      onError: (error) {
        setState(() {
          isLoading = false;
        });
        // Optionally, handle error (e.g., show a snackbar)
      },
    );
  }

  Widget _buildTag(String text) {
    bool isSelected = selectedTag == text;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTag = text; // Update the selected tag
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: isSelected
                ? Colors.indigo
                : Colors.white, // Highlight selected tag
            border: Border.all(
              color: isSelected ? Colors.indigo : Colors.grey.shade300,
            ),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: isSelected ? Colors.white : const Color(0xFF647067),
              letterSpacing: -0.08,
              fontFamily: 'Nunito',
            ),
          ),
        ),
      ),
    );
  }

  // Function to show the date picker
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000), // Minimum date to pick
      lastDate: DateTime(2100), // Maximum date to pick
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.fromSwatch(
              primarySwatch: Colors.indigo,
            ),
          ), // Customize theme for the date picker
          child: child!,
        );
      },
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked; // Update selected date
      });
      getApiData();
    }
  }

  @override
  void initState() {
    super.initState();
    getApiData();
  }

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat.yMMM().format(selectedDate);
    int totalTests = apiData['totalTests'] ?? 0;
    List<dynamic> tests = apiData['tests'] ?? [];

    // Filter tests based on the selected tag
    List<dynamic> filteredTests = selectedTag == 'All'
        ? tests
        : tests.where((test) => test['category'] == selectedTag).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : SingleChildScrollView(
              child: Container(
                decoration: const BoxDecoration(),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: const Color(0xFFE3E4E3),
                            ),
                            child: const Center(
                              child: CustomImageView(
                                imagePath: 'assets/svg/left_chevron.svg',
                                width: 24,
                                height: 24,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        textAlign: TextAlign.left,
                        'Vital History',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.45,
                          color: Color(0xFF313A34),
                          fontFamily: 'Nunito',
                        ),
                      ),
                      const SizedBox(height: 16),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: tags.map((tag) => _buildTag(tag)).toList(),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '$totalTests Total',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.13,
                              color: Color(0xFF313A34),
                              fontFamily: 'Nunito',
                            ),
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () =>
                                    _selectDate(context), // Trigger date picker
                                child: Row(
                                  children: [
                                    // Custom calendar image (replace with actual asset logic)
                                    const CustomImageView(
                                      imagePath: 'assets/svg/d2 calendar.svg',
                                      width: 20,
                                      height: 20,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      formattedDate, // Display the selected month and year
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: -0.08,
                                        color: Color(0xFF313A34),
                                        fontFamily: 'Nunito',
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    // Dropdown arrow image (replace with actual asset logic)
                                    const CustomImageView(
                                      imagePath: 'assets/svg/dropdown_icon.svg',
                                      width: 20,
                                      height: 20,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Dynamically generate VitalCards based on filtered API data
                      ...filteredTests.map((test) {
                        String category = test['category'] ?? 'Unknown';
                        String testName = test['testName'] ?? 'Unnamed Test';
                        String description =
                            test['description'] ?? 'No Description';
                        double progress =
                            (test['progress']?.toDouble() ?? 0) / 100.0;
                        String imageUrl = categoryImageMap[category] ??
                            'assets/images/default.png'; // Default image if category not found

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: VitalCard(
                            type: category,
                            title: testName,
                            progress: progress,
                            status: description,
                            imageUrl: imageUrl,
                          ),
                        );
                      }).toList(),
                      // If no tests are found for the selected category, show a message
                      if (filteredTests.isEmpty)
                        const Padding(
                          padding: EdgeInsets.only(top: 20),
                          child: Center(
                            child: Text(
                              'No tests found for the selected category.',
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF647067),
                                fontFamily: 'Nunito',
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
