import 'package:flutter/material.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/pages/score_detail/custom_progress_bar.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class ScoreCard extends StatelessWidget {
  final Function(MenuItem) setCurrentItem;
  final double value;
  final String message;
  final String recommendation;
  final String date;
  const ScoreCard(
      {Key? key,
      required this.setCurrentItem,
      required this.value,
      required this.message,
      required this.recommendation,
      required this.date})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CustomImageView(
                    imagePath: 'assets/svg/left_chevron.svg',
                    width: 24,
                    height: 24,
                  ),
                  const SizedBox(width: 16),
                  Text(
                    date,
                    style: TextStyle(
                      color: const Color(0xFF313A34),
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
              CustomImageView(
                imagePath: 'assets/svg/right_chevron.svg',
                width: 24,
                height: 24,
              ),
            ],
          ),
          const SizedBox(height: 20),
          CustomProgressBar(
            progress: value, // Your current progress here
            maxProgress: 100,
          ),
          const SizedBox(height: 20),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: const Color(0xFF313A34),
              fontSize: 20,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            recommendation,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: const Color(0xFF647067),
              fontSize: 16,
              fontWeight: FontWeight.w400,
              letterSpacing: -0.1,
              height: 1.625,
            ),
          ),
          const SizedBox(height: 20),
          Divider(
            color: Color(0xFFE3E4E3),
            thickness: 2,
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () {
              setCurrentItem(MenuItems.healthMetrics);
            },
            child: SizedBox(
              width: double.infinity, // Make the button full width
              height: 55,
              child: Center(
                child: Text('See AI Recommendations',
                    style: TextStyle(fontSize: 18)),
              ),
            ),
            style: ButtonStyle(
              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18.0),
                ),
              ),
              backgroundColor:
                  MaterialStateProperty.all<Color>(Color(0xFF1E64FA)),
            ),
          ),
        ],
      ),
    );
  }
}
