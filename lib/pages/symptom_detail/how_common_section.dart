import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';

class HowCommonSection extends StatelessWidget {
  const HowCommonSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'How Common',
          style: TextStyle(
            fontFamily: 'Chakra Petch',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          text: TextSpan(
            style: const TextStyle(
              fontFamily: 'Chakra Petch',
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xFF4B5563),
              height: 1.57,
            ),
            children: [
              const TextSpan(
                text:
                    'Meralgia paresthetica is a condition that causes numbness, ',
              ),
              TextSpan(
                text: 'pain',
                style: const TextStyle(color: Color(0xFF4B5563)),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    // Add navigation to pain management page
                  },
              ),
              const TextSpan(
                text:
                    ', or a burning feeling in your outer thigh. You might also hear it called Bernhardt-Roth syndrome. It happens when there\'s too much pressure on or damage to one of the nerves in your leg, specifically the lateral femoral cutaneous nerve (LFCN).',
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        // Using CustomRatingBar from the package
        RatingBar.readOnly(
          alignment: Alignment.center,
          filledIcon: Icons.person,
          emptyIcon: Icons.person_outline,
          initialRating: 3,
          maxRating: 6,
          isHalfAllowed: false,
          size: 55,
        ),
        const SizedBox(height: 12),
        const Text(
          '6 out of 10 people had this condition.',
          style: TextStyle(
            fontFamily: 'Chakra Petch',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 24),
        // Replacing the manual bar with LinearProgressIndicator
        LinearProgressIndicator(
          value: 0.6, // This represents 60%
          backgroundColor: Colors.grey[200], // Light grey background
          color: Colors.amber, // Yellow for the progress
          minHeight: 8, // Height of the bar
        ),
        const SizedBox(height: 8),
        const Center(
          child: Text(
            'Very Common',
            style: TextStyle(
              fontFamily: 'Chakra Petch',
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1F2937),
            ),
          ),
        ),
      ],
    );
  }
}
