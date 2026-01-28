import 'package:flutter/material.dart';
import 'dart:math';

class CalorieCounter extends StatelessWidget {
  final String val;
  final String avg;
  final String unit;
  const CalorieCounter(
      {Key? key, required this.val, required this.avg, required this.unit})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 26),
      padding: EdgeInsets.all(17),
      height: 360,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        color: Color(0xFFF0F6D0),
      ),
      child: Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 43,
                    height: 43,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(107),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Icon(Icons.fitness_center,
                          size: 18), // Adjust icon as needed
                    ),
                  ),
                  SizedBox(width: 9),
                  Text(
                    'Today Body Calories',
                    style: TextStyle(
                      fontFamily: 'Raleway',
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.54,
                    ),
                  ),
                ],
              ),
              Icon(Icons.more_vert, size: 18), // Adjust icon as needed
            ],
          ),
          Positioned.fill(
            top: 60, // Adjust as needed to position the arc
            child: CustomPaint(
              painter: ArcProgressPainter(
                currentCalories: 1876, // Dynamic value for current calories
                maxCalories: 3200, // Dynamic value for max calories
              ),
            ),
          ),
          Positioned(
            left: 121,
            bottom: 0,
            child: Column(
              children: [
                Text(
                  val,
                  style: TextStyle(
                    fontFamily: 'Raleway',
                    fontSize: 43,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                    letterSpacing: -0.54,
                  ),
                ),
                SizedBox(height: 9),
                Text(
                  unit,
                  style: TextStyle(
                    fontFamily: 'Raleway',
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF959595),
                    letterSpacing: -0.54,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 13,
            bottom: 20,
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontFamily: 'Raleway',
                  fontSize: 21,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  letterSpacing: -0.54,
                ),
                children: [
                  TextSpan(
                      text: '0 ',
                      style: TextStyle(
                        color: Color(0xFF707070),
                      )),
                  TextSpan(
                    text: unit,
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF707070),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: 13,
            bottom: 20,
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontFamily: 'Raleway',
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF707070),
                  letterSpacing: -0.54,
                ),
                children: [
                  TextSpan(text: avg),
                  TextSpan(
                    text: unit,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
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

class ArcProgressPainter extends CustomPainter {
  final double currentCalories;
  final double maxCalories;

  ArcProgressPainter(
      {required this.currentCalories, required this.maxCalories});

  @override
  void paint(Canvas canvas, Size size) {
    Paint arcPaint = Paint()
      ..color = Color(0xFFB8E986)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 25;

    Paint backgroundArcPaint = Paint()
      ..color = Color(0xFFDBDBDB)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 25;

    double startAngle = pi; // Start from the left
    double sweepAngle = pi; // Half circle (180 degrees)

    // Draw the background arc
    canvas.drawArc(
      Rect.fromCircle(
          center: Offset(size.width / 2, size.height / 2),
          radius: size.width / 2.5),
      startAngle,
      sweepAngle,
      false,
      backgroundArcPaint,
    );

    // Calculate the current arc sweep based on calories
    double progressAngle = (currentCalories / maxCalories) * sweepAngle;

    // Draw the progress arc
    canvas.drawArc(
      Rect.fromCircle(
          center: Offset(size.width / 2, size.height / 2),
          radius: size.width / 2.5),
      startAngle,
      progressAngle,
      false,
      arcPaint,
    );

    // Draw the needle
    Paint needlePaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    // Calculate the needle's position
    double needleAngle = startAngle + progressAngle;
    double needleLength = size.width / 2.5;

    Offset needleStart = Offset(size.width / 2, size.height / 2);
    Offset needleEnd = Offset(
      size.width / 2 + needleLength * cos(needleAngle),
      size.height / 2 + needleLength * sin(needleAngle),
    );

    canvas.drawLine(needleStart, needleEnd, needlePaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
