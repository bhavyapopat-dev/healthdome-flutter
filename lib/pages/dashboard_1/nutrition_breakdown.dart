import 'package:flutter/material.dart';

class NutritionBreakdown extends StatelessWidget {
  final String proteinVal;
  final String proteinAvg;
  final String proteinUnit;
  final String carbsVal;
  final String carbsAvg;
  final String carbsUnit;
  final String fatVal;
  final String fatAvg;
  final String fatUnit;
  const NutritionBreakdown(
      {Key? key,
      required this.proteinVal,
      required this.proteinAvg,
      required this.proteinUnit,
      required this.carbsVal,
      required this.carbsAvg,
      required this.carbsUnit,
      required this.fatVal,
      required this.fatAvg,
      required this.fatUnit})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(26, 9, 26, 0),
      child: Row(
        children: [
          Expanded(
              child: NutritionItem(
                  title: 'Protein',
                  current: int.parse(proteinVal),
                  total: int.parse(proteinAvg),
                  unit: proteinUnit,
                  color: Color(0xFF7AD393))),
          SizedBox(width: 9),
          Expanded(
              child: NutritionItem(
                  title: 'Carbs',
                  current: int.parse(carbsVal),
                  total: int.parse(carbsAvg),
                  unit: carbsUnit,
                  color: Color(0xFF7AD393))),
          SizedBox(width: 9),
          Expanded(
              child: NutritionItem(
                  title: 'Fat',
                  current: int.parse(fatVal),
                  total: int.parse(fatAvg),
                  unit: fatUnit,
                  color: Color(0xFF7AD393))),
        ],
      ),
    );
  }
}

class NutritionItem extends StatelessWidget {
  final String title;
  final int current;
  final int total;
  final Color color;
  final String unit;

  const NutritionItem({
    Key? key,
    required this.title,
    required this.current,
    required this.total,
    required this.color,
    required this.unit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(13),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        color: Color(0xFFF6F6F6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Raleway',
              fontSize: 17,
              fontWeight: FontWeight.w400,
              color: Colors.black,
              letterSpacing: -0.54,
            ),
          ),
          SizedBox(height: 13),
          RichText(
            text: TextSpan(
              style: TextStyle(
                fontFamily: 'Raleway',
                fontSize: 21,
                fontWeight: FontWeight.w500,
                color: Colors.black,
                letterSpacing: -0.54,
              ),
              children: [
                TextSpan(text: '$current '),
                TextSpan(
                  text: '/ ${total}${unit}',
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFF5F5F5F),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 13),
          Stack(
            children: [
              Container(
                height: 7,
                width: 92,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(107),
                  color: Color(0xFFE9E9E9),
                ),
              ),
              Container(
                height: 7,
                width: (current / total) * 92 * 0.92,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(107),
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
