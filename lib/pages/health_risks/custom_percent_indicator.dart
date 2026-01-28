import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class CustomCircularIndicator extends StatefulWidget {
  final int percent;
  final String? label; // Make label optional by using String?

  const CustomCircularIndicator({
    Key? key,
    required this.percent,
    this.label, // Optional parameter
  }) : super(key: key);

  @override
  _CustomCircularIndicatorState createState() =>
      _CustomCircularIndicatorState();
}

class _CustomCircularIndicatorState extends State<CustomCircularIndicator> {
  // Method to get color based on the percent value
  Color _getProgressColor() {
    if (widget.percent <= 33) {
      return Colors.red; // Red for 0-33%
    } else if (widget.percent <= 66) {
      return Colors.orange; // Orange for 34-66%
    } else {
      return Colors.blue; // Blue for 67-100%
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularPercentIndicator(
          radius: 25.0,
          lineWidth: 5.0,
          percent: widget.percent / 100,
          animation: true,
          center: Text("${widget.percent}%"),
          circularStrokeCap: CircularStrokeCap.round,
          progressColor: _getProgressColor(),
        ),
        if (widget.label != null) // Conditionally display label
          Text(widget.label!), // Display label if it's provided
      ],
    );
  }
}
