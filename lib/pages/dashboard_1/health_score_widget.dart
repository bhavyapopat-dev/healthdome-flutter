import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class HealthScoreWidget extends StatelessWidget {
  final String value;
  const HealthScoreWidget({Key? key, required this.value}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      padding: EdgeInsets.all(13),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        color: Color(0xFFD9FCDB),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  _buildCircularIcon('assets/svg/heart-tick.svg'),
                  SizedBox(width: 9),
                  Text(
                    'Health Score',
                    style: TextStyle(
                      fontFamily: 'Raleway',
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 9, vertical: 9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(107),
                  color: Color(0xFF365039),
                ),
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontFamily: 'Raleway',
                      fontSize: 13,
                      color: Colors.white,
                    ),
                    children: [
                      TextSpan(text: 'You are '),
                      TextSpan(
                        text: int.parse(value) >= 50 ? 'Good!' : "Bad!",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 13),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Keep your body healthy !',
                  style: TextStyle(
                    fontFamily: 'Raleway',
                    fontSize: 21,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              Text(
                '$value%',
                style: TextStyle(
                  fontFamily: 'Raleway',
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 13),
          Expanded(
            child: SegmentedProgressBar(
                progress: int.parse(value) / 100, segments: 3),
          ),

          // Row(
          //   children: [
          //     Expanded(child: _buildProgressBar(Color(0xFF5DDA79))),
          //     SizedBox(width: 4),
          //     Expanded(child: _buildProgressBar(Color(0xFF5DDA79))),
          //     SizedBox(width: 4),
          //     Expanded(
          //       child: Stack(
          //         children: [
          //           Container(
          //             height: 29,
          //             decoration: BoxDecoration(
          //               borderRadius: BorderRadius.circular(13),
          //               color: Color(0xFFBEECC1),
          //             ),
          //           ),
          //           Container(
          //             height: 29,
          //             width: 67,
          //             decoration: BoxDecoration(
          //               borderRadius: BorderRadius.circular(13),
          //               color: Color(0xFF5DDA79),
          //             ),
          //           ),
          //         ],
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget _buildCircularIcon(String imageUrl) {
    return Container(
      width: 43,
      height: 43,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(107),
        color: Colors.white,
      ),
      child: Center(
        child: CustomImageView(
          imagePath: imageUrl,
          width: 17,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget _buildProgressBar(Color color) {
    return Container(
      height: 29,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(13),
        color: color,
      ),
    );
  }
}

class SegmentedProgressBar extends StatelessWidget {
  final double progress; // 0 to 1 (e.g., 0.94 for 94%)
  final int segments; // Number of segments

  SegmentedProgressBar({required this.progress, this.segments = 4});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(segments, (index) {
        final segmentProgress = progress * segments;
        final isFullSegment = index < segmentProgress.floor();
        final isPartialSegment = index == segmentProgress.floor();
        final partialWidth = (segmentProgress - segmentProgress.floor()) *
            100; // Percent width for partial fill

        return Expanded(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 2.0),
            height: 25.0,
            child: Stack(
              children: [
                // Background segment (unfilled)
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFBEECC1),
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                ),
                // Filled or partially filled segment
                if (isFullSegment || isPartialSegment)
                  FractionallySizedBox(
                    widthFactor: isFullSegment ? 1.0 : partialWidth / 100,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xFF5DDA79),
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
