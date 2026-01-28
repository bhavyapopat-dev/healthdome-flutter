import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class SymptomActionButtons extends StatelessWidget {
  const SymptomActionButtons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextButton(
          onPressed: () {
            // Add navigation to learn more page
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Learn about Meralgia Paresthetica',
                style: TextStyle(
                  fontFamily: 'Chakra Petch',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E64FA),
                ),
              ),
              const SizedBox(width: 8),
              CustomImageView(
                  imagePath: 'assets/svg/Solid arrow right.svg',
                  width: 20,
                  height: 20),
            ],
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            // Add action for consulting Turing Chatbot
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFEDE9FE),
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Consult Turing Chatbot',
                style: TextStyle(
                  fontFamily: 'Chakra Petch',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E64FA),
                ),
              ),
              const SizedBox(width: 14),
              CustomImageView(
                  imagePath: 'assets/svg/robot_icon.svg',
                  width: 24,
                  height: 24),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            // Add action for re-taking the test
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1E64FA),
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Re-take Test',
                style: TextStyle(
                  fontFamily: 'Chakra Petch',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 14),
              CustomImageView(
                  imagePath: 'assets/svg/repeat_icon.svg',
                  width: 24,
                  height: 24),
            ],
          ),
        ),
        SizedBox(
          height: 95,
        )
      ],
    );
  }
}
