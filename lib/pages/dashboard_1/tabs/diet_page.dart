import 'package:flutter/material.dart';
import 'package:iwellhub/pages/dashboard_1/header.dart';
import 'package:iwellhub/pages/dashboard_1/calorie_counter.dart';
import 'package:iwellhub/pages/dashboard_1/nutrition_breakdown.dart';
import 'package:iwellhub/pages/dashboard_1/diet_challenge.dart';

class BodyNutritionScreen extends StatelessWidget {
  const BodyNutritionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(47),
            color: Colors.white,
          ),
          constraints: BoxConstraints(maxWidth: 480),
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 20, 0, 22),
            child: Column(
              children: [
                Header(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(26, 0, 26, 21),
                  child: Text(
                    'Live Healthier & Count\nYour Everyday Calories',
                    style: TextStyle(
                      fontFamily: 'Raleway',
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                      letterSpacing: -0.54,
                    ),
                  ),
                ),
                // CalorieCounter(),
                // NutritionBreakdown(),
                // DietChallenge(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
