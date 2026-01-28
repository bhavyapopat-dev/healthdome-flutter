import 'package:flutter/material.dart';
import 'package:iwellhub/pages/stress_management/activity_card.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class StressManagementScreen extends StatelessWidget {
  const StressManagementScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 80),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 242, 246, 247),
            borderRadius: BorderRadius.circular(40),
          ),
          child: Column(
            children: [
              Text(
                textAlign: TextAlign.center,
                'Here are AI suggestions to relief your stress.',
                style: TextStyle(
                  color: primaryAppColor,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  height: 38 / 30,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                textAlign: TextAlign.center,
                'Based on your data input, our AI suggests the following activities:',
                style: TextStyle(
                  color: const Color(0xFF736B66),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  height: 26 / 16,
                  letterSpacing: -0.05,
                ),
              ),
              const SizedBox(height: 24),
              ActivityCard(
                icon: 'assets/svg/stress_mng 1.svg',
                score: 2,
                title: 'Quick Morning Jog',
                duration: '30 min',
                stressReduction: 1,
              ),
              const SizedBox(height: 8),
              ActivityCard(
                icon: 'assets/svg/stress_mng 2.svg',
                score: 2,
                title: 'Mindful Meditation',
                duration: '15 min',
                stressReduction: 3,
              ),
              const SizedBox(height: 8),
              ActivityCard(
                icon: 'assets/svg/stress_mng 3.svg',
                score: 2,
                title: 'Mindful Eating',
                duration: '60 min',
                stressReduction: 1,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryAppColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(1000),
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 28),
                  minimumSize: const Size(double.infinity, 56),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Continue',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.05,
                      ),
                    ),
                    const SizedBox(width: 12),
                    CustomImageView(
                      imagePath: 'assets/svg/Monotone arrow right.svg',
                      width: 24,
                      height: 24,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
