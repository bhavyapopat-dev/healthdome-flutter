import 'package:flutter/material.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:iwellhub/pages/medication_history/medication_card.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:timelines/timelines.dart';

class MedicationHistoryScreen extends StatefulWidget {
  @override
  _MedicationHistoryScreenState createState() =>
      _MedicationHistoryScreenState();
}

class _MedicationHistoryScreenState extends State<MedicationHistoryScreen> {
  DateTime selectedDate = DateTime.now();

  final List<Map<String, dynamic>> medicationHistory = [
    {
      "time": "13:00",
      "medicationName": "Calcium",
      "dosage": "1000mg",
      "schedule": "Morning",
      "duration": "2 weeks",
      "endDate": "Oct 30, 2024",
      "remainingCapsulesCount": 10,
      "hasAutoRefill": true,
    },
    {
      "time": "14:00",
      "medicationName": "Vitamin D",
      "dosage": "500 IU",
      "schedule": "Afternoon",
      "duration": "1 month",
      "endDate": "Nov 15, 2024",
      "remainingCapsulesCount": 20,
      "hasAutoRefill": false,
    },
    {
      "time": "16:00",
      "medicationName": "Magnesium",
      "dosage": "1000mg",
      "schedule": "Evening",
      "duration": "3 months",
      "endDate": "Dec 20, 2024",
      "remainingCapsulesCount": 5,
      "hasAutoRefill": true,
    },
    {
      "time": "17:00",
      "medicationName": "Amoxicillin",
      "dosage": "800mg",
      "schedule": "Night",
      "duration": "7 days",
      "endDate": "Oct 28, 2024",
      "remainingCapsulesCount": 2,
      "hasAutoRefill": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color(0xFFF3F4F6)),
                  child: Center(
                    child: CustomImageView(
                      imagePath: 'assets/svg/left_chevron.svg',
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(
                  width: 16,
                ),
                Text(
                  'Medication History',
                  style: TextStyle(
                    fontFamily: 'Chakra Petch',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1F2937),
                    letterSpacing: -0.16,
                  ),
                ),
              ],
            ),
          ),
          Container(
              padding: EdgeInsets.symmetric(vertical: 12),
              color: Colors.white,
              child: EasyInfiniteDateTimeLine(
                selectionMode: const SelectionMode.autoCenter(),
                firstDate: DateTime(1970),
                focusDate: selectedDate,
                lastDate: DateTime(2100),
                onDateChange: (newDate) {
                  setState(() {
                    selectedDate = newDate;
                  });
                },
                dayProps: const EasyDayProps(
                  // You must specify the width in this case.
                  width: 64.0,
                  // The height is not required in this case.
                  height: 90.0,
                ),
                itemBuilder: (
                  BuildContext context,
                  DateTime date,
                  bool isSelected,
                  VoidCallback onTap,
                ) {
                  return InkResponse(
                    // You can use `InkResponse` to make your widget clickable.
                    // The `onTap` callback responsible for triggering the `onDateChange`
                    // callback and animating to the selected date if the `selectionMode` is
                    // SelectionMode.autoCenter() or SelectionMode.alwaysFirst().
                    splashFactory: NoSplash.splashFactory,
                    onTap: onTap,
                    child: Container(
                      // use `isSelected` to specify whether the widget is selected or not.
                      decoration: BoxDecoration(
                          color: const Color(0xFFF3F4F6),
                          border: isSelected
                              ? Border.all(color: Colors.blue, width: 2)
                              : null,
                          borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            EasyDateFormatter.shortDayName(date, "en_US"),
                            style: const TextStyle(
                              fontFamily: 'Chakra Petch',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.03,
                              color: Color(0xFF4B5563),
                            ),
                          ),
                          Text(
                            date.day.toString(),
                            style: const TextStyle(
                              fontFamily: 'Chakra Petch',
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.16,
                              color: Color(0xFF4B5563),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(1),
                              color: isSelected
                                  ? Colors.blue
                                  : const Color(0xFFD1D5DB),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              )),
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildTimeline(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeline() {
    return FixedTimeline.tileBuilder(
      builder: TimelineTileBuilder.connected(
        connectionDirection: ConnectionDirection.before,
        itemCount: medicationHistory.length,
        contentsBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 1),
            child: _buildItem(medicationHistory[index]),
          );
        },

        indicatorBuilder: (context, index) {
          // Custom rounded vertical rectangle with icon and time
          return Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: const Color(0xFFF3F4F6),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.access_time_filled,
                  color: Color(0xFF1F2937),
                  size: 24,
                ), // Time icon
                SizedBox(height: 4),
                Text(
                  medicationHistory[index]['time'],
                  style: const TextStyle(
                    color: Color(0xFF1F2937),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Chakra Petch',
                    letterSpacing: -0.03,
                  ),
                ),
              ],
            ),
          );
        },
        connectorBuilder: (context, index, type) {
          return DashedLineConnector(
            dash: 2,
            gap: 4,
            color: Colors.grey.shade600,
            thickness: 1.5,
          );
        },
        // Align timeline to the left and adjust spacing
        nodePositionBuilder: (context, index) =>
            0, // Position indicator to the left
        indicatorPositionBuilder: (context, index) => 0.1,
      ),
    );
  }

  Widget _buildItem(Map<String, dynamic> medication) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: MedicationCard(
        medicationName: medication['medicationName'],
        dosage: medication['dosage'],
        schedule: medication['schedule'],
        duration: medication['duration'],
        endDate: medication['endDate'],
        remainingCapsulesCount: medication['remainingCapsulesCount'],
        hasAutoRefill: medication['hasAutoRefill'],
      ),
    );
  }
}
