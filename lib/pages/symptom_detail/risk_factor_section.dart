import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class RiskFactorSection extends StatelessWidget {
  const RiskFactorSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Risk Factor',
          style: TextStyle(
            fontFamily: 'Chakra Petch',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: const Color(0xFFF3F4F6),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Medium',
                style: TextStyle(
                  fontFamily: 'Chakra Petch',
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4B5563),
                ),
              ),
              const SizedBox(width: 4, height: 12),
              CustomImageView(
                  imagePath: 'assets/svg/error_icon.svg',
                  width: 24,
                  height: 24),
            ],
          ),
        ),
        const SizedBox(height: 16),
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
                    'Nerves travel throughout your body, carrying messages to and from your ',
              ),
              TextSpan(
                text: 'brain',
                style: const TextStyle(color: Color(0xFF4B5563)),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    // Add navigation to brain information page
                  },
              ),
              const TextSpan(
                text:
                    '. A certain set of nerves, called the sensory nerves, gather and send signals to your brain about your ',
              ),
              TextSpan(
                text: 'skin',
                style: const TextStyle(color: Color(0xFF4B5563)),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    // Add navigation to skin information page
                  },
              ),
              const TextSpan(
                text:
                    ", muscles, and other tissues.\n\nIf you have meralgia paresthetica, a large sensory nerve in your outer thigh doesn't have enough room to pass through your hip bone or joints. This may be due to swelling, trauma, or increased pressure.",
              ),
            ],
          ),
        ),
      ],
    );
  }
}
