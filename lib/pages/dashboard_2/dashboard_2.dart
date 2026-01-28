import 'dart:convert';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/pages/dashboard_1/calorie_counter.dart';
import 'package:iwellhub/pages/dashboard_1/diet_challenge.dart';
import 'package:iwellhub/pages/dashboard_1/glucose_widget.dart';
import 'package:iwellhub/pages/dashboard_1/health_score_widget.dart';
import 'package:iwellhub/pages/dashboard_1/heart_rate_widget.dart';
import 'package:iwellhub/pages/dashboard_1/hemoglobin_widget.dart';
import 'package:iwellhub/pages/dashboard_1/nutrition_breakdown.dart';
import 'package:iwellhub/pages/dashboard_1/water_intake_widget.dart';
import 'package:iwellhub/pages/dashboard_2/appointment_card.dart';
import 'package:iwellhub/pages/dashboard_2/header.dart';
import 'package:iwellhub/pages/dashboard_2/health_chatbot_widget.dart';
import 'package:iwellhub/pages/dashboard_2/insights_card.dart';
import 'package:iwellhub/pages/dashboard_2/medication_card.dart';
import 'package:iwellhub/pages/dashboard_2/my_activities.dart';
import 'package:iwellhub/pages/dashboard_2/symptom_checker.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:marquee/marquee.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Dashboard2 extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;
  const Dashboard2({Key? key, required this.setCurrentItem}) : super(key: key);

  @override
  State<Dashboard2> createState() => _Dashboard2State();
}

class _Dashboard2State extends State<Dashboard2> {
  Map<String, dynamic> dashboardData = {};
  bool isLoading = true;
  Map<String, dynamic> user = {};

  @override
  void initState() {
    super.initState();
    loadData();
  }

  /// Loads user and dashboard data from SharedPreferences.
  /// If dashboard data is not present, fetches from API.
  Future<void> loadData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Load user data
    String? userString = prefs.getString("user");
    if (userString != null) {
      user = jsonDecode(userString);
    } else {
      // Handle the case where user data is missing
      // You might want to redirect to login or show an error
      setState(() {
        isLoading = false;
      });
      return;
    }

    // Attempt to load dashboard data from SharedPreferences
    String? dashboardString = prefs.getString("dashboard_data");
    if (dashboardString != null) {
      // If dashboard data exists, parse and use it
      dashboardData = jsonDecode(dashboardString);
      setState(() {
        isLoading = false;
      });
    } else {
      // If not present, fetch from API
      await fetchDashboardData(prefs);
    }

    // Show Pro Banner after loading data
    showProBanner();
  }

  /// Fetches dashboard data from the API and stores it in SharedPreferences.
  Future<void> fetchDashboardData(SharedPreferences prefs) async {
    String endpoint = await getFamilyMemberEndpoint(APIEndpoints.dashboard);
    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(endpoint),
      onSuccess: (responseBody) async {
        if (responseBody != null) {
          // Convert new data to JSON string
          String newData = jsonEncode(responseBody);
          // Retrieve existing dashboard data from preferences
          String? existingData = prefs.getString('dashboard_data');

          // Only update if the new data is different from existing data
          if (existingData != newData) {
            await prefs.setString('dashboard_data', newData);
          }
        }

        setState(() {
          dashboardData = responseBody ?? dashboardData;
          isLoading = false;
        });
      },
      onError: (error) {
        // Handle errors without modifying the existing dashboard data
        setState(() {
          isLoading = false;
        });
        showErrorSnackbar(
            "Failed to load new dashboard data. Using cached data.");
      },
      showSuccessToast: false,
    );
  }

  void showErrorSnackbar(String message) {
    final snackBar = SnackBar(
      backgroundColor: Colors.redAccent,
      content: Text(message),
    );
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  /// Handles API call with proper error handling.
  /// You can replace this with your existing APIClient.handleApiCall if preferred.
  Future<void> getDashboardData() async {
    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(APIEndpoints.dashboard),
      onSuccess: (responseBody) async {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('dashboard_data', jsonEncode(responseBody));
        setState(() {
          dashboardData = responseBody;
          isLoading = false;
        });
      },
      onError: (error) {
        setState(() {
          isLoading = false;
        });
        showErrorSnackbar("Failed to load dashboard data.");
      },
      showSuccessToast: false,
    );
  }

  /// Formats ISO time string to a more readable format.
  String formatTime(String isoTime) {
    final dateTime = DateTime.parse(isoTime);
    // Format the time as needed, e.g., '04:15 PM - 05:15 PM Today'
    return "${dateTime.hour}:${dateTime.minute} ${dateTime.year}-${dateTime.month}-${dateTime.day}";
  }

  /// Displays a Pro Banner if the user is not a pro member.
  Future<void> showProBanner() async {
    if (!mounted) return; // Ensure the widget is still in the widget tree

    final snackBar = SnackBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      behavior: SnackBarBehavior.floating,
      duration: Duration(days: 365),
      content: GestureDetector(
        onTap: () {
          print("Pro Banner clicked!");
          // Optionally, navigate to Pro subscription screen
          widget.setCurrentItem(MenuItems.paymentTerms);
          ScaffoldMessenger.of(context)..hideCurrentSnackBar();
        },
        child: AwesomeSnackbarContent(
          title: 'Oh Hey!!',
          message:
              'You can get many perks by becoming a pro member. only \$0.49/mo!',
          contentType: ContentType.help,
        ),
      ),
    );

    bool isPro = user['isPro'] ?? false;
    if (!isPro) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(snackBar);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  Dashboard2Header(
                    setCurrentItem: widget.setCurrentItem,
                    userName: user['firstName'] ?? 'User',
                    date: DateTime.now(),
                    healthPercentage: double.tryParse(dashboardData['report']
                                    ['insights']['score']['percentage']
                                ?.toString() ??
                            '0') ??
                        0,
                    isPro: user['isPro'] ?? false,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Column(children: [
                      SizedBox(height: 16),
                      Container(
                        height: 32,
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        decoration: const BoxDecoration(
                          color: primaryAppColor,
                        ),
                        child: Marquee(
                          text: dashboardData['currentHeadline'] ?? " ",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Smart Health Insights',
                              style: TextStyle(
                                fontFamily: 'Chakra Petch',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                widget
                                    .setCurrentItem(MenuItems.medicalInsights);
                              },
                              child: Text(
                                'See All',
                                style: TextStyle(
                                  fontFamily: 'Chakra Petch',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1E64FA),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 8),
                      SizedBox(
                        height: 265, // Set a specific height for the container
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              InsightsCard(
                                backgroundColor: Color(0xFF1E64FA),
                                title: "iWellHub Score",
                                icon: "assets/icons/d2 card 1.svg",
                                value: dashboardData['report']['insights']
                                        ['score']['percentage']
                                    .toString(),
                                unit: "%",
                                imageUrl: "assets/images/d2 card img 1.png",
                              ),
                              InsightsCard(
                                backgroundColor: Color(0xFF6B7280),
                                title: "Sleep Quality",
                                icon: "assets/icons/d2 card 2.svg",
                                value: dashboardData['report']['insights']
                                        ['sleep']['hours']
                                    .toString(),
                                unit: dashboardData['report']['insights']
                                    ['sleep']['unit'],
                                imageUrl: "assets/images/d2 card img 2.png",
                              ),
                              InsightsCard(
                                backgroundColor: Color(0xFF2DD4BF),
                                title: "Blood Pressure",
                                icon: "assets/icons/d2 card 3.svg",
                                value: dashboardData['report']['insights']
                                        ['bloodPressure']['last']
                                    .toString(),
                                unit: dashboardData['report']['insights']
                                    ['bloodPressure']['unit'],
                                imageUrl: "assets/images/d2 card img 3.png",
                              ),
                              InsightsCard(
                                backgroundColor: Color(0xFFF43F5E),
                                title: "Heart Rate",
                                icon: "assets/icons/d2 card 4.png",
                                value: dashboardData['report']['insights']
                                        ['hartRate']['last']
                                    .toString(),
                                unit: dashboardData['report']['insights']
                                    ['hartRate']['unit'],
                                imageUrl: "assets/images/d2 card img 4.png",
                              ),
                              InsightsCard(
                                backgroundColor: Color(0xFF2563EB),
                                title: "Hydration",
                                icon: "assets/icons/d2 card 5.svg",
                                value: dashboardData['report']['insights']
                                        ['hydration']['last']
                                    .toString(),
                                unit: dashboardData['report']['insights']
                                    ['hydration']['unit'],
                                imageUrl: "assets/images/d2 card img 5.png",
                              ),
                              // Add more InsightsCard widgets here
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 24),
                      Container(
                        constraints: const BoxConstraints(maxWidth: 371),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                WaterIntakeWidget(
                                  value: dashboardData['report']['waterIntake']
                                          ['value']
                                      .toString(),
                                  unit: dashboardData['report']['waterIntake']
                                          ['unit']
                                      .toString(),
                                ),
                                SizedBox(width: 9),
                                HeartRateWidget(
                                  value: dashboardData['report']['hartRate']
                                          ['value']
                                      .toString(),
                                  unit: dashboardData['report']['hartRate']
                                          ['unit']
                                      .toString(),
                                ),
                              ],
                            ),
                            const SizedBox(height: 9),
                            HealthScoreWidget(
                              value: dashboardData['report']['healthScore']
                                      ['value']
                                  .toString(),
                            ),
                            const SizedBox(height: 9),
                            Row(
                              children: [
                                GlucoseWidget(
                                  value: dashboardData['report']['glucose']
                                          ['value']
                                      .toString(),
                                  unit: dashboardData['report']['glucose']
                                          ['unit']
                                      .toString(),
                                  condition: dashboardData['report']['glucose']
                                          ['condition']
                                      .toString(),
                                ),
                                const SizedBox(width: 9),
                                HemoglobinWidget(
                                  value: dashboardData['report']['hemoglobin']
                                          ['value']
                                      .toString(),
                                  unit: dashboardData['report']['hemoglobin']
                                          ['unit']
                                      .toString(),
                                  condition: dashboardData['report']
                                          ['hemoglobin']['condition']
                                      .toString(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(47),
                          color: Colors.white,
                        ),
                        constraints: BoxConstraints(maxWidth: 480),
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(0, 20, 0, 22),
                          child: Column(
                            children: [
                              CalorieCounter(
                                val: dashboardData['report']['calories']
                                        ['value']
                                    .toString(),
                                unit: dashboardData['report']['calories']
                                        ['unit']
                                    .toString(),
                                avg: dashboardData['report']['calories']['avg']
                                    .toString(),
                              ),
                              NutritionBreakdown(
                                proteinVal: dashboardData['report']['protin']
                                        ['value']
                                    .toString(),
                                proteinAvg: dashboardData['report']['protin']
                                        ['avg']
                                    .toString(),
                                proteinUnit: dashboardData['report']['protin']
                                        ['unit']
                                    .toString(),
                                carbsVal: dashboardData['report']['carbs']
                                        ['value']
                                    .toString(),
                                carbsAvg: dashboardData['report']['carbs']
                                        ['avg']
                                    .toString(),
                                carbsUnit: dashboardData['report']['carbs']
                                        ['unit']
                                    .toString(),
                                fatVal: dashboardData['report']['fat']['value']
                                    .toString(),
                                fatAvg: dashboardData['report']['fat']['avg']
                                    .toString(),
                                fatUnit: dashboardData['report']['fat']['unit']
                                    .toString(),
                              ),
                              DietChallenge(
                                daysLeft: dashboardData['report']
                                        ['dietChallenge']['daysLeft']
                                    .toString(),
                                fatValue: dashboardData['report']
                                        ['dietChallenge']['fatValue']
                                    .toString(),
                                unit: dashboardData['report']['dietChallenge']
                                        ['unit']
                                    .toString(),
                                type: dashboardData['report']['dietChallenge']
                                        ['type']
                                    .toString(),
                                challenge: dashboardData['report']
                                        ['dietChallenge']['challenge']
                                    .toString(),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Divider(),
                      SizedBox(height: 24),
                      Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'Virtual Consultations',
                              style: TextStyle(
                                fontFamily: 'Chakra Petch',
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.06,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                            SizedBox(height: 8),
                            Container(
                              padding: EdgeInsets.only(
                                  left: 16, right: 16, top: 16, bottom: 0),
                              decoration: BoxDecoration(
                                color: Color(0xFFF3F4F6),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '${dashboardData['report']['virtualConsultations'].length}',
                                              style: TextStyle(
                                                fontSize: 30,
                                                fontWeight: FontWeight.w700,
                                                letterSpacing: -0.33,
                                                color: Color(0xFF1F2937),
                                              ),
                                            ),
                                            SizedBox(height: 4),
                                            Text(
                                              'Upcoming Appointments.',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                letterSpacing: -0.06,
                                                color: Color(0xFF4B5563),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      CustomImageView(
                                        imagePath:
                                            'assets/svg/Solid arrow diagonal top right.svg',
                                        width: 32,
                                        height: 32,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 12),
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        NeverScrollableScrollPhysics(), // Prevents nested scrolling
                                    itemCount: dashboardData['report']
                                            ['virtualConsultations']
                                        .length,
                                    itemBuilder: (context, index) {
                                      final appointment =
                                          dashboardData['report']
                                              ['virtualConsultations'][index];
                                      return Column(children: [
                                        SizedBox(height: 4),
                                        AppointmentCard(
                                          doctorName: appointment['doctor']
                                                  ['name']
                                              .toString(),
                                          time: formatTime(
                                              appointment['appoinmentTime']
                                                  .toString()),
                                        ),
                                        SizedBox(height: 4),
                                      ]);
                                    },
                                  ),
                                  Center(
                                    child: TextButton(
                                      onPressed: () {
                                        // Handle see all button press
                                      },
                                      child: Text(
                                        'See All',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: -0.03,
                                          color: Color(0xFF1E64FA),
                                        ),
                                      ),
                                      style: TextButton.styleFrom(
                                        foregroundColor: Color(0xFF1E64FA),
                                        backgroundColor:
                                            Color.fromARGB(0, 0, 0, 0),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24),
                      Divider(),
                      SizedBox(height: 16),
                      GestureDetector(
                        onTap: () {
                          widget.setCurrentItem(MenuItems.aiChat);
                        },
                        child: HealthChatbotWidget(
                          total:
                              '${dashboardData['report']['chatBotTopics']['total']}',
                          left:
                              '${dashboardData['report']['chatBotTopics']['left']}',
                        ),
                      ),
                      SizedBox(height: 24),
                      Divider(),
                      SizedBox(height: 16),
                      Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'Medication Management',
                              style: TextStyle(
                                fontFamily: 'Chakra Petch',
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.06,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                            SizedBox(height: 8),
                            Container(
                              padding: EdgeInsets.only(
                                  left: 16, right: 16, top: 16, bottom: 0),
                              decoration: BoxDecoration(
                                color: Color(0xFFF3F4F6),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '${dashboardData['medicineReminder']['medicines'].length}',
                                              style: TextStyle(
                                                fontSize: 30,
                                                fontWeight: FontWeight.w700,
                                                letterSpacing: -0.33,
                                                color: Color(0xFF1F2937),
                                              ),
                                            ),
                                            SizedBox(height: 4),
                                            Text(
                                              'Total Medications.',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                letterSpacing: -0.06,
                                                color: Color(0xFF4B5563),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          widget.setCurrentItem(
                                              MenuItems.medicationHistory);
                                        },
                                        child: CustomImageView(
                                          imagePath:
                                              'assets/svg/Solid arrow diagonal top right.svg',
                                          width: 32,
                                          height: 32,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 12),
                                  if (dashboardData['medicineReminder']
                                              ['medicines']
                                          .length >
                                      0)
                                    ...dashboardData['medicineReminder']
                                            ['medicines']
                                        .map<Widget>((medicine) {
                                      return Column(
                                        children: [
                                          MedicationCard(
                                            name:
                                                medicine['name']?.toString() ??
                                                    '',
                                            dosage: medicine['dosage']
                                                    ?.toString() ??
                                                '',
                                            details: medicine['instructions']
                                                    ?.toString() ??
                                                '',
                                          ),
                                          SizedBox(height: 8),
                                        ],
                                      );
                                    }).toList(),
                                  // Optionally, handle the case when there are no medicines
                                  if (dashboardData['medicineReminder']
                                          ['medicines']
                                      .isEmpty)
                                    Text(
                                      'No medications scheduled.',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  Center(
                                    child: TextButton(
                                      onPressed: () {
                                        widget.setCurrentItem(
                                            MenuItems.medicationHistory);
                                      },
                                      child: Text(
                                        'See All',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: -0.03,
                                          color: Color(0xFF1E64FA),
                                        ),
                                      ),
                                      style: TextButton.styleFrom(
                                        foregroundColor: Color(0xFF1E64FA),
                                        backgroundColor:
                                            Color.fromARGB(0, 0, 0, 0),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 24),
                            Divider(),
                            SizedBox(height: 16),
                            SymptomChecker(
                                setCurrentItem: widget.setCurrentItem),
                            SizedBox(height: 24),
                            Divider(),
                            SizedBox(height: 16),
                            MyActivitiesWidget(
                                steps:
                                    '${dashboardData['report']['activities']['steps']}',
                                calorieVal:
                                    '${dashboardData['report']['activities']['calorie']}',
                                caloriePercentage:
                                    '${dashboardData['report']['activityChat']['calorie']['percentage']}',
                                durationVal:
                                    '${dashboardData['report']['activities']['duration']}',
                                durationUnit:
                                    '${dashboardData['report']['activities']['durationUnit']}',
                                durationPercentage:
                                    '${dashboardData['report']['activityChat']['duration']['percentage']}',
                                distanceVal:
                                    '${dashboardData['report']['activities']['distance']}',
                                distanceUnit:
                                    '${dashboardData['report']['activities']['distanceUnit']}',
                                distancePercentage:
                                    '${dashboardData['report']['activityChat']['distance']['percentage']}',
                                setCurrentItem: widget.setCurrentItem),
                            SizedBox(height: 16),
                          ],
                        ),
                      ),
                    ]),
                  )
                ],
              ),
            ),
    );
  }
}
