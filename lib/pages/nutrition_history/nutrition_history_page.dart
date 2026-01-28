import 'package:flutter/material.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:timelines/timelines.dart';

class NutritionHistoryScreen extends StatefulWidget {
  @override
  _NutritionHistoryScreenState createState() => _NutritionHistoryScreenState();
}

class _NutritionHistoryScreenState extends State<NutritionHistoryScreen> {
  DateTime selectedDate = DateTime.now();

  // Items list at class level
  List<Map<String, dynamic>> items = [
    {
      "time": "13:00",
      "entries": [
        {
          "name": "Calcium",
          "dosage": "1000mg",
          "afterEating": true,
          "checked": false
        },
        {
          "name": "Vitamin D",
          "dosage": "500 IU",
          "afterEating": true,
          "checked": false
        },
      ]
    },
    {
      "time": "14:00",
      "entries": [
        {
          "name": "Magnesium",
          "dosage": "1000mg",
          "afterEating": false,
          "checked": true
        },
        {
          "name": "Zinc",
          "dosage": "150mg",
          "afterEating": true,
          "checked": false
        }
      ]
    },
    {
      "time": "16:00",
      "entries": [
        {
          "name": "Probiotics",
          "dosage": "1000mg",
          "afterEating": true,
          "checked": true
        },
        {
          "name": "Calcium",
          "dosage": "800mg",
          "afterEating": true,
          "checked": false
        }
      ]
    },
    {
      "time": "17:00",
      "entries": [
        {
          "name": "Amoxicillin",
          "dosage": "800mg",
          "afterEating": true,
          "checked": false
        }
      ]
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
                  'Nutrition History',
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
        itemCount: items.length,
        contentsBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: _buildItem(items[index], index),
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
                  items[index]['time'],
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
      ),
    );
  }

  Widget _buildItem(Map<String, dynamic> item, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Time shown only once
        Padding(
          padding: EdgeInsets.only(bottom: 8.0, left: 12.0),
          child: Text(
            item["time"],
            style: TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        // Iterate over each entry under the same time
        ...List.generate(item["entries"].length, (entryIndex) {
          var entry = item["entries"][entryIndex];
          return Dismissible(
            key: Key(entry["name"] + entryIndex.toString()), // Unique key
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: EdgeInsets.symmetric(horizontal: 20),
              margin: EdgeInsets.only(bottom: 13),
              color: Colors.red,
              child: Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (direction) {
              setState(() {
                item["entries"].removeAt(entryIndex); // Remove individual entry
              });
            },
            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 12,
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border(
                            bottom: BorderSide(
                              color: Color(0xFFD1D5DB),
                              width: 1,
                            ),
                          ),
                          color: Color(0xFFF3F4F6),
                        ),
                        constraints: BoxConstraints(maxWidth: 300),
                        padding: EdgeInsets.all(12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Icon(
                                      Icons.food_bank,
                                      color: Color(0xFF1F2937),
                                      size: 40,
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          entry["name"],
                                          style: TextStyle(
                                            color: Color(0xFF1F2937),
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: -0.03,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Row(
                                          children: [
                                            Text(
                                              entry["dosage"],
                                              style: TextStyle(
                                                color: Color(0xFF4B5563),
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                letterSpacing: -0.01,
                                              ),
                                            ),
                                            SizedBox(width: 8),
                                            Container(
                                              width: 4,
                                              height: 4,
                                              decoration: BoxDecoration(
                                                color: Color(0xFF9CA3AF),
                                                borderRadius:
                                                    BorderRadius.circular(0.5),
                                              ),
                                            ),
                                            SizedBox(width: 8),
                                            Text(
                                              entry["afterEating"]
                                                  ? "After Eating"
                                                  : "Before Eating",
                                              style: TextStyle(
                                                color: Color(0xFF4B5563),
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                letterSpacing: -0.01,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                // Checkbox for each entry
                                Checkbox(
                                  value: entry["checked"],
                                  onChanged: (bool? value) {
                                    setState(() {
                                      entry["checked"] = value!;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 12,
                )
              ],
            ),
          );
        }),
      ],
    );
  }
}
