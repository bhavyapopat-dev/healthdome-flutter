import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class RiskLevelDisplay extends StatelessWidget {
  const RiskLevelDisplay({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Risk Level',
          style: TextStyle(
            fontFamily: 'Chakra Petch',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey[200]),
              child: Center(
                child: CustomImageView(
                  imagePath: 'assets/svg/symp_detail risk 1.svg',
                  width: 24,
                  height: 24,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const Text(
              '87.5',
              style: TextStyle(
                fontFamily: 'Chakra Petch',
                fontSize: 72,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1F2937),
              ),
            ),
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey[200]),
              child: Center(
                child: CustomImageView(
                  imagePath: 'assets/svg/symp_detail risk 2.svg',
                  width: 24,
                  height: 24,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        LinearProgressIndicator(
          minHeight: 10,
          value: 0.875,
          backgroundColor: Colors.grey[200],
          semanticsLabel: 'Linear progress indicator',
        ),
        const SizedBox(height: 16),
        const Text(
          'Very High',
          style: TextStyle(
            fontFamily: 'Chakra Petch',
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1F2937),
          ),
        ),
      ],
    );
  }
}
