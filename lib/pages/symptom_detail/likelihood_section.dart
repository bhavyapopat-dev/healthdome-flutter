import 'package:flutter/material.dart';
import 'package:flutter_seekbar/flutter_seekbar.dart';

class LikelihoodSection extends StatelessWidget {
  const LikelihoodSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double currentValue = 50; // Fixed value for the SeekBar
    String? semanticsValue = '50%'; // Provide a fallback value

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Likelihood',
              style: TextStyle(
                fontFamily: 'Chakra Petch',
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1F2937),
              ),
            ),
            Text(
              'Very Likely',
              style: TextStyle(
                fontFamily: 'Chakra Petch',
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1E64FA),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SeekBar(
          progresseight: 8, // Height of the progress bar
          value: currentValue, // Current value
          min: 0,
          max: 100,
          progressColor: const Color(0xFF1E64FA), // Active progress color
          backgroundColor: const Color(0xFFE5E7EB), // Inactive bar color
          isCanTouch: false, // Makes it non-movable
          indicatorRadius: 12, // Adjust indicator size
          semanticsValue:
              semanticsValue ?? 'Unknown', // Fallback to 'Unknown' if null
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              '0%',
              style: TextStyle(
                fontFamily: 'Chakra Petch',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF9CA3AF),
              ),
            ),
            Text(
              '50%',
              style: TextStyle(
                fontFamily: 'Chakra Petch',
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1F2937),
              ),
            ),
            Text(
              '100%',
              style: TextStyle(
                fontFamily: 'Chakra Petch',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
