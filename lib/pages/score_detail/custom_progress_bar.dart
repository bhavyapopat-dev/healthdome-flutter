import 'package:flutter/material.dart';
import 'dart:math';

class CustomProgressBar extends StatefulWidget {
  final double progress;
  final double maxProgress;

  CustomProgressBar({required this.progress, required this.maxProgress});

  @override
  _CustomProgressBarState createState() => _CustomProgressBarState();
}

class _CustomProgressBarState extends State<CustomProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize the AnimationController and set its duration
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    // Create an Animation for progress (from 0 to widget.progress)
    _progressAnimation =
        Tween<double>(begin: 0, end: widget.progress).animate(_controller)
          ..addListener(() {
            setState(() {});
          });

    // Start the animation
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: 300,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(300, 300),
            painter: ArcPainter(
              progressPercentage: _progressAnimation.value / widget.maxProgress,
            ),
          ),
          // Add grey circle behind the text
          Container(
            width: 175, // Adjust size as per your need
            height: 175, // Adjust size as per your need
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${_progressAnimation.value.toInt()}',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'out of ${widget.maxProgress.toInt()}',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ArcPainter extends CustomPainter {
  final double progressPercentage;

  ArcPainter({required this.progressPercentage});

  @override
  void paint(Canvas canvas, Size size) {
    Paint arcPaint = Paint()
      ..color = Color(0xFF1E64FA)
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = 32;

    Paint backgroundArcPaint = Paint()
      ..color = Colors.grey.shade300
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = 32;

    Paint dottedLinePaint = Paint()
      ..color = Colors.white
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.fill;

    Paint connectingLinePaint = Paint()
      ..color = Colors.white
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2; // Adjusted thickness to 2

    double startAngle = pi / 1.25;
    double sweepAngle = pi * progressPercentage * 1.4;

    // Draw the background arc
    canvas.drawArc(
      Rect.fromCircle(
          center: Offset(size.width / 2, size.height / 2),
          radius: size.width / 2.5),
      pi / 1.25,
      pi + (pi / 2.5),
      false,
      backgroundArcPaint,
    );

    // Draw the animated progress arc
    canvas.drawArc(
      Rect.fromCircle(
          center: Offset(size.width / 2, size.height / 2),
          radius: size.width / 2.5),
      startAngle,
      sweepAngle,
      false,
      arcPaint,
    );

    // Create the arc path for drawing dots and connecting line
    Path arcPath = Path();
    arcPath.addArc(
      Rect.fromCircle(
          center: Offset(size.width / 2, size.height / 2),
          radius: size.width / 2.5),
      pi / 1.25,
      pi + (pi / 2.5),
    );

    // Draw the connecting white line along the arc
    canvas.drawPath(arcPath, connectingLinePaint);

    // Define the length and gap for dots
    double arcLength = (pi + (pi / 2.5)) * (size.width);
    double gapBetweenDots = arcLength / 20; // Adjust number of dots
    double currentPosition = 0;

    while (currentPosition < arcLength) {
      // Get the position of the current dot on the arc
      Offset position = arcPath
              .computeMetrics()
              .first
              .getTangentForOffset(currentPosition)
              ?.position ??
          Offset.zero;

      // Draw dot at the computed position
      canvas.drawCircle(
          position, 5, dottedLinePaint); // 5 is the radius of the dot

      // Move to next position
      currentPosition += gapBetweenDots;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
