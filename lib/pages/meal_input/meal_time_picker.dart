import 'package:flutter/material.dart';

class MealTimePicker extends StatefulWidget {
  final int initialHour; // Default hour (1-12)
  final int initialMinute; // Default minute (0-59)
  final bool isAm; // Default AM or PM (true = AM, false = PM)

  MealTimePicker({
    this.initialHour = 8, // Default to 8 AM
    this.initialMinute = 1, // Default to 01 minute
    this.isAm = false, // Default to PM
  });

  @override
  _MealTimePickerState createState() => _MealTimePickerState();
}

class _MealTimePickerState extends State<MealTimePicker> {
  late int selectedHourIndex;
  late int selectedMinuteIndex;
  late int selectedAmPmIndex;

  late FixedExtentScrollController amPmController;
  late FixedExtentScrollController hourController;
  late FixedExtentScrollController minuteController;

  final List<String> amPmOptions = ['Am', 'Pm'];
  final List<String> hourOptions = List.generate(
      12,
      (index) =>
          '${(index + 1).toString().padLeft(2, '0')} h'); // Hours from 01 to 12
  final List<String> minuteOptions = List.generate(
      60,
      (index) =>
          '${index.toString().padLeft(2, '0')} m'); // Minutes from 00 to 59

  @override
  void initState() {
    super.initState();

    // Initialize the selected indices based on the provided initial values
    selectedHourIndex = widget.initialHour - 1;
    selectedMinuteIndex = widget.initialMinute;
    selectedAmPmIndex = widget.isAm ? 0 : 1;

    // Initialize scroll controllers with the selected indices
    amPmController =
        FixedExtentScrollController(initialItem: selectedAmPmIndex);
    hourController =
        FixedExtentScrollController(initialItem: selectedHourIndex);
    minuteController =
        FixedExtentScrollController(initialItem: selectedMinuteIndex);
  }

  @override
  void dispose() {
    // Dispose controllers when done
    amPmController.dispose();
    hourController.dispose();
    minuteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceEvenly, // Evenly space columns
        children: [
          // Use Expanded for equal distribution
          Expanded(
            child: _buildTimeColumn(
              amPmOptions,
              selectedAmPmIndex,
              amPmController,
              (index) {
                setState(() {
                  selectedAmPmIndex = index;
                });
              },
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: _buildTimeColumn(
              hourOptions,
              selectedHourIndex,
              hourController,
              (index) {
                setState(() {
                  selectedHourIndex = index;
                });
              },
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: _buildTimeColumn(
              minuteOptions,
              selectedMinuteIndex,
              minuteController,
              (index) {
                setState(() {
                  selectedMinuteIndex = index;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeColumn(
      List<String> items,
      int selectedIndex,
      FixedExtentScrollController controller,
      Function(int) onSelectedItemChanged) {
    return Container(
      height: 150, // Define a fixed height to avoid infinite size error
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
      ),
      child: ListWheelScrollView.useDelegate(
        controller: controller, // Use the controller to manage scroll position
        itemExtent: 40,
        perspective: 0.005,
        onSelectedItemChanged: onSelectedItemChanged,
        physics: FixedExtentScrollPhysics(),
        childDelegate: ListWheelChildBuilderDelegate(
          builder: (context, index) {
            final isSelected = index == selectedIndex;
            return Center(
              child: Text(
                items[index],
                style: TextStyle(
                  color: isSelected
                      ? Color(0xFF1B1A1F)
                      : Color(0xFF737B98).withOpacity(0.6),
                  fontSize: isSelected ? 22 : 15,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'General Sans',
                ),
              ),
            );
          },
          childCount: items.length,
        ),
      ),
    );
  }
}
