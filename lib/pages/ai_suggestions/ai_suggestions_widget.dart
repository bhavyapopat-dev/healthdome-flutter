import 'package:flutter/material.dart';
import 'package:iwellhub/pages/ai_suggestions/suggestion_card.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class AISuggestionsWidget extends StatelessWidget {
  const AISuggestionsWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
      ),
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color(0xFFDDE4EE),
                  ),
                  child: Center(
                    child: CustomImageView(
                      imagePath: 'assets/svg/left_chevron.svg',
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'AI Suggestions',
                  style: TextStyle(
                    fontFamily: 'Plus Jakarta Sans',
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF1E293B),
                    letterSpacing: -0.45,
                  ),
                ),
                CustomImageView(
                  imagePath: 'assets/svg/09  question square.svg',
                  width: 32,
                  height: 32,
                  fit: BoxFit.contain,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Here you can see our suggestions that can improve your overall wellness & score.',
              style: TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF475569),
                height: 1.625,
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF94A3B8),
                      letterSpacing: -0.06,
                    ),
                    children: [
                      TextSpan(text: 'All Suggestions '),
                      TextSpan(
                        text: '(4)',
                        style: TextStyle(color: const Color(0xFF94A3B8)),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Text(
                      'Most Important',
                      style: TextStyle(
                        fontFamily: 'Plus Jakarta Sans',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF475569),
                        letterSpacing: -0.04,
                      ),
                    ),
                    const SizedBox(width: 6),
                    CustomImageView(
                      imagePath: 'assets/svg/Monotone filter.svg',
                      width: 20,
                      height: 20,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            SuggestionCard(
              imageSrc: 'assets/images/Frame.png',
              title: 'Nutrition Guidance',
              scoreIncrease: 10,
              tags: ['Diet', 'Keto', 'Fasting'],
              duration: '120-480min',
            ),
            const SizedBox(height: 8),
            SuggestionCard(
              imageSrc: 'assets/images/Frame (1).png',
              title: 'Physical Activities & Exercises',
              scoreIncrease: 12,
              tags: ['Jogging', 'Yoga', 'Swimming'],
              duration: '15-60min',
            ),
            const SizedBox(height: 8),
            SuggestionCard(
              imageSrc: 'assets/images/Frame (2).png',
              title: 'Mindfulness & Relaxation',
              scoreIncrease: 15,
              tags: ['Breathing', 'Relax'],
              duration: '25-30min',
            ),
            const SizedBox(height: 8),
            SuggestionCard(
              imageSrc: 'assets/images/Frame (3).png',
              title: 'Resources & Workshop',
              scoreIncrease: 8,
              tags: ['Courses', 'Short Videos'],
              duration: '25-30min',
            ),
          ],
        ),
      ),
    ));
  }
}
