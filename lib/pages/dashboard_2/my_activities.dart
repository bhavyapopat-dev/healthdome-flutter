import 'package:circular_progress_stack/circular_progress_stack.dart';
import 'package:flutter/material.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class MyActivitiesWidget extends StatelessWidget {
  final Function(MenuItem) setCurrentItem;
  final String steps;
  final String calorieVal;
  final String caloriePercentage;
  final String durationVal;
  final String durationUnit;
  final String durationPercentage;
  final String distanceVal;
  final String distanceUnit;
  final String distancePercentage;
  const MyActivitiesWidget(
      {Key? key,
      required this.setCurrentItem,
      required this.steps,
      required this.calorieVal,
      required this.caloriePercentage,
      required this.durationVal,
      required this.durationUnit,
      required this.durationPercentage,
      required this.distanceVal,
      required this.distanceUnit,
      required this.distancePercentage})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxWidth: 343),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Activities',
            style: TextStyle(
              fontFamily: 'Chakra Petch',
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2937),
              letterSpacing: -0.06,
            ),
          ),
          SizedBox(height: 8),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                TotalStepsWidget(setCurrentItem: setCurrentItem, steps: steps),
                SizedBox(height: 12),
                ActivityStatsWidget(
                    caloriePercentage: caloriePercentage,
                    calorieVal: calorieVal,
                    distancePercentage: distancePercentage,
                    distanceUnit: distanceUnit,
                    distanceVal: distanceVal,
                    durationPercentage: distancePercentage,
                    durationUnit: durationUnit,
                    durationVal: durationVal),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TotalStepsWidget extends StatelessWidget {
  final Function(MenuItem) setCurrentItem;
  final String steps;
  const TotalStepsWidget(
      {Key? key, required this.setCurrentItem, required this.steps})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                steps,
                style: TextStyle(
                  color: Color(0xFF1F2937),
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.33,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Total Steps',
                style: TextStyle(
                  color: Color(0xFF4B5563),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.06,
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            setCurrentItem(MenuItems.stressManagement);
          },
          child: CustomImageView(
            imagePath: 'assets/svg/Solid arrow diagonal top right.svg',
            width: 32,
            height: 32,
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }
}

class ActivityStatsWidget extends StatelessWidget {
  final String calorieVal;
  final String caloriePercentage;
  final String durationVal;
  final String durationUnit;
  final String durationPercentage;
  final String distanceVal;
  final String distanceUnit;
  final String distancePercentage;
  const ActivityStatsWidget(
      {Key? key,
      required this.calorieVal,
      required this.caloriePercentage,
      required this.durationVal,
      required this.durationUnit,
      required this.durationPercentage,
      required this.distanceVal,
      required this.distanceUnit,
      required this.distancePercentage})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: StatItemWidget(
              iconUrl: 'assets/svg/my_act 1.svg',
              label: 'Calorie',
              value: calorieVal,
              unit: 'cal',
            ),
          ),
          Expanded(
            child: StatItemWidget(
              iconUrl: 'assets/svg/my_act 2.svg',
              label: 'Duration',
              value: durationVal,
              unit: durationUnit,
            ),
          ),
          Expanded(
            child: StatItemWidget(
              iconUrl: 'assets/svg/my_act 3.svg',
              label: 'Distance',
              value: distanceVal,
              unit: distanceUnit,
            ),
          ),
          AnimatedStackCircularProgressBar(
            size: 70,
            progressStrokeWidth: 5, // Reduced stroke width
            backStrokeWidth: 5, // Reduced stroke width
            startAngle: 0,
            backColor: const Color(0xffD7DEE7),
            bars: [
              AnimatedBarValue(
                barColor: Color(0xFF1E64FA),
                barValues: double.parse(distancePercentage),
                fullProgressColors: Color(0xFF1E64FA),
              ),
              AnimatedBarValue(
                barColor: Color(0xFF4B5563),
                barValues: double.parse(durationPercentage),
                fullProgressColors: Color(0xFF1E64FA),
              ),
              AnimatedBarValue(
                barColor: Color(0xFFF59E0B),
                barValues: double.parse(caloriePercentage),
                fullProgressColors: Color(0xFF1E64FA),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class StatItemWidget extends StatelessWidget {
  final String iconUrl;
  final String label;
  final String value;
  final String unit;

  const StatItemWidget({
    Key? key,
    required this.iconUrl,
    required this.label,
    required this.value,
    required this.unit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomImageView(
          imagePath: iconUrl,
          width: 20,
          height: 20,
          fit: BoxFit.contain,
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: Color(0xFF4B5563),
            fontSize: 12,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.01,
          ),
        ),
        Row(
          children: [
            Text(
              value,
              style: TextStyle(
                color: Color(0xFF1F2937),
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.06,
              ),
            ),
            SizedBox(width: 2),
            Text(
              unit,
              style: TextStyle(
                color: Color(0xFF4B5563),
                fontSize: 16,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.06,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
