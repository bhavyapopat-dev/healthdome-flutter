import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class RangeDisplay extends StatelessWidget {
  final Map<String, dynamic> range;
  final Map<String, dynamic> measurementPeriod;
  final String unit;

  const RangeDisplay({
    Key? key,
    required this.range,
    required this.measurementPeriod,
    required this.unit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Range',
          style: TextStyle(
            color: Color(0xFF313A34),
            fontSize: 16,
            fontWeight: FontWeight.w800,
            fontFamily: 'Nunito',
            letterSpacing: -0.13,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            CustomImageView(
              imagePath: 'assets/svg/test_tube.svg', // Ensure the asset exists
              width: 45,
              height: 45,
            ),
            const SizedBox(width: 8),
            Text(
              '${range['min']} - ${range['max']}',
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w800,
                color: Color(0xFF313A34),
                letterSpacing: -0.65,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              unit,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFF647067),
                letterSpacing: -0.18,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          '${measurementPeriod['start']} - ${measurementPeriod['end']}',
          style: const TextStyle(
            color: Color(0xFF647067),
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.08,
          ),
        ),
      ],
    );
  }
}
