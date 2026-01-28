import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:iwellhub/utils/constants.dart';

class MealDateSelector extends StatefulWidget {
  @override
  _MealDateSelectorState createState() => _MealDateSelectorState();
}

class _MealDateSelectorState extends State<MealDateSelector> {
  DateTime selectedDate = DateTime.now(); // initial selected date

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Container(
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
            width: 55.0,
            height: 110.0,
          ),
          itemBuilder: (
            BuildContext context,
            DateTime date,
            bool isSelected,
            VoidCallback onTap,
          ) {
            return InkResponse(
              splashFactory: NoSplash.splashFactory,
              onTap: onTap,
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected ? primaryAppColor : const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(50),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 8,
                    ),
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Text(
                      EasyDateFormatter.shortDayName(date, "en_US"),
                      style: TextStyle(
                        fontFamily: 'Chakra Petch',
                        fontSize: 14,
                        letterSpacing: -0.03,
                        color: isSelected ? Colors.white : Color(0xFF4B5563),
                      ),
                    ),
                    Text(
                      date.day.toString(),
                      style: TextStyle(
                        fontFamily: 'Chakra Petch',
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.16,
                        color: isSelected ? Colors.white : Color(0xFF4B5563),
                      ),
                    ),
                    const SizedBox(height: 6),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  String _getDayName(int index) {
    List<String> days = ['Sat', 'Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri'];
    return days[index];
  }
}

class _DateItem extends StatelessWidget {
  final String day;
  final String date;
  final bool isSelected;

  const _DateItem({
    required this.day,
    required this.date,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 41,
      margin: EdgeInsets.symmetric(horizontal: 4),
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: isSelected ? Color(0xFFAC92F7) : Color(0xFFF7F6F9),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(height: 12),
          Text(
            day,
            style: TextStyle(
              color: isSelected ? Colors.white : Color(0xFF737B98),
              fontSize: 11,
              fontWeight: FontWeight.w400,
              fontFamily: 'General Sans',
            ),
          ),
          SizedBox(height: 6),
          Text(
            date,
            style: TextStyle(
              color: isSelected ? Colors.white : Color(0xFF1B1A1F),
              fontSize: 15,
              fontWeight: FontWeight.w500,
              fontFamily: 'General Sans',
            ),
          ),
        ],
      ),
    );
  }
}
