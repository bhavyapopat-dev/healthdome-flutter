import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SymptomsSection extends StatelessWidget {
  const SymptomsSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Symptoms',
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
        const SizedBox(height: 16),
        const Text(
          'Pain, tingling, numbness, or burning in the outside of your thigh\nSensitivity to light touch rather than to firm pressure\nHigh sensitivity to heat\nPain may be worse after you\'ve been walking or standing for a time',
          style: TextStyle(
            fontFamily: 'Chakra Petch',
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Color(0xFF4B5563),
            height: 1.57,
          ),
        ),
      ],
    );
  }
}
