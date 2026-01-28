import 'package:flutter/material.dart';

class PainLevelSection extends StatelessWidget {
  const PainLevelSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Pain Level',
              style: TextStyle(
                fontFamily: 'Chakra Petch',
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1F2937),
              ),
            ),
            Text(
              'Low',
              style: TextStyle(
                fontFamily: 'Chakra Petch',
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFFF43F5E),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7),
            color: const Color(0xFFE5E7EB),
          ),
          child: Row(
            children: List.generate(
              5,
              (index) => Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(7),
                    color: index == 0
                        ? const Color(0xFFF3F4F6)
                        : const Color(0xFFE5E7EB),
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 13, horizontal: 14),
                  child: Text(
                    '${index + 1}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Chakra Petch',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: index == 0
                          ? const Color(0xFF1F2937)
                          : const Color(0xFF4B5563),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: const Color(0xFFFFE4E6),
            border: Border.all(color: const Color(0xFFF43F5E)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                textAlign: TextAlign.center,
                'Risk is higher if you are',
                style: TextStyle(
                  fontFamily: 'Chakra Petch',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F2937),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                alignment: WrapAlignment.center, // Center-align the tags
                spacing: 8,
                runSpacing: 8,
                children: [
                  'Overweight',
                  'Pregnant',
                  'Age 30-60',
                  'Frail',
                  'Have Diabetes',
                  'HIV',
                ]
                    .map((text) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: const Color(0xFFFECDD3),
                          ),
                          child: Text(
                            text,
                            style: const TextStyle(
                              fontFamily: 'Chakra Petch',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFF43F5E),
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
