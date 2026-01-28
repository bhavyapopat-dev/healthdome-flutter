import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class HemoglobinWidget extends StatelessWidget {
  final String value;
  final String unit;
  final String condition;
  const HemoglobinWidget(
      {Key? key,
      required this.value,
      required this.unit,
      required this.condition})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 182,
      height: 165,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        color: Color(0xFFF6F6F6),
      ),
      child: Padding(
        padding: EdgeInsets.all(13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildCircularIcon('assets/svg/notification-circle.svg'),
                SizedBox(width: 9),
                Text(
                  'Hemoglobin',
                  style: TextStyle(
                    fontFamily: 'Raleway',
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: 13),
            Row(
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontFamily: 'Raleway',
                    fontSize: 43,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 9),
                Text(
                  unit,
                  style: TextStyle(
                    fontFamily: 'Raleway',
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF5F5F5F),
                  ),
                ),
              ],
            ),
            Spacer(),
            Text(
              condition,
              style: TextStyle(
                fontFamily: 'Raleway',
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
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
}
