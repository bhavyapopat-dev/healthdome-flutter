import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/pages/medicine_detail/medication_header.dart';
import 'package:iwellhub/pages/medicine_detail/drug_detail.dart';
import 'package:iwellhub/pages/medicine_detail/medication_statistics.dart';
import 'package:iwellhub/pages/medicine_detail/medication_gallery.dart';
import 'package:iwellhub/pages/medicine_detail/medication_directions.dart';
import 'package:iwellhub/pages/medicine_detail/medication_schedule.dart';
import 'package:iwellhub/pages/medicine_detail/medication_actions.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MedicineDetailPage extends StatefulWidget {
  const MedicineDetailPage({Key? key}) : super(key: key);

  @override
  _MedicineDetailPageState createState() => _MedicineDetailPageState();
}

class _MedicineDetailPageState extends State<MedicineDetailPage> {
  int selectedTabIndex =
      0; // Keeps track of the selected tab (0 = Overview, 1 = AI Insight)
  Map<String, dynamic> drugDetails = {};
  bool isLoading = false;

  Future<void> getDrugDetail() async {
    setState(() {
      isLoading = true;
    });
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String drugName = prefs.getString('searched_drug') ?? "";

    String url =
        await getFamilyMemberEndpoint('${APIEndpoints.drugDetails}/$drugName');

    await APIClient.handleApiCall(
        context: context,
        apiCall: () => APIClient.get(url),
        onSuccess: (responseBody) {
          setState(() {
            isLoading = false;
            drugDetails = responseBody;
          });
        },
        onError: (error) {
          setState(() {
            isLoading = false;
          });
        });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getDrugDetail();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Center(
                child: CircularProgressIndicator(),
              ),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  // MedicationHeader remains at the top
                  MedicationHeader(
                    title: drugDetails['drugInfo']['name'],
                    tags: drugDetails['drugInfo']['categories'],
                    description: drugDetails['drugInfo']['description'],
                    price: drugDetails['drugInfo']['price'],
                    timeTaken:
                        '${drugDetails['drugInfo']['timesTaken']}x Taken',
                    dosageFrequency: drugDetails['drugInfo']['dosageFrequency'],
                  ),

                  // Translate content upwards to create overlap with header
                  Transform.translate(
                    offset: Offset(0, 75), // Adjust this value for overlap
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Custom segmented-style tab buttons
                        SizedBox(
                          height: 30,
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 16),
                          height: 50,
                          decoration: BoxDecoration(
                            color: Color(0xFFE5E7EB),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              // Overview Tab
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedTabIndex =
                                          0; // Set selected tab index to 0 for Overview
                                    });
                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: selectedTabIndex == 0
                                          ? Color(0xFFF3F4F6)
                                          : Color(0xFFE5E7EB),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      'Overview',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              // AI Insight Tab
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedTabIndex =
                                          1; // Set selected tab index to 1 for AI Insight
                                    });
                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: selectedTabIndex == 1
                                          ? Color(0xFFF3F4F6)
                                          : Color(0xFFE5E7EB),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      'AI Insight',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Conditional content based on the selected tab
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 16, vertical: 16),
                          child: selectedTabIndex == 0
                              ? Column(
                                  children: [
                                    // MedicationStatistics(),
                                    MedicationStatistics(
                                      totalTaken: drugDetails['statistics']
                                          ['totalTaken'],
                                      taken: drugDetails['statistics']
                                          ['statsGraph']['taken'],
                                      rescheduled: drugDetails['statistics']
                                          ['statsGraph']['rescheduled'],
                                      skipped: drugDetails['statistics']
                                          ['statsGraph']['skipped'],
                                    ),
                                    Divider(),
                                    DrugDetail(
                                      detail: drugDetails['drugDetails']
                                          ['detail'],
                                      importantNoteTitle: "Important Note!",
                                      importantNoteMessage:
                                          drugDetails['drugDetails']
                                              ['importantNote'],
                                    ),
                                    Divider(),
                                    MedicationGallery(
                                      galleryImages: drugDetails['gallery']
                                          .map((item) =>
                                              item['image'].toString())
                                          .toList(),
                                    ),
                                    Divider(),
                                    MedicationDirections(
                                        directions:
                                            drugDetails['directionsForUse']),
                                    Divider(),
                                    MedicationSchedule(
                                      days: drugDetails['weeklyStats']['days'],
                                      scheduleItems:
                                          drugDetails['activeSchedule'],
                                    ),
                                    Divider(),
                                    MedicationActions(),
                                  ],
                                )
                              : Center(
                                  child: Text(
                                    'AI Insight Content Coming Soon',
                                    style: TextStyle(fontSize: 16),
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
