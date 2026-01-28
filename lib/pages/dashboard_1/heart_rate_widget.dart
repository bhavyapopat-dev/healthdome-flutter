import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class HeartRateWidget extends StatelessWidget {
  final String value;
  final String unit;
  const HeartRateWidget({Key? key, required this.value, required this.unit})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 228,
      height: 204,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        color: Color(0xFFD0F5AB),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(13, 13, 13, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _buildCircularIcon('assets/svg/health.svg'),
                    SizedBox(width: 9),
                    Text(
                      'Heart Rate',
                      style: TextStyle(
                        fontFamily: 'Raleway',
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                CustomImageView(
                  imagePath: 'assets/svg/more.svg',
                  width: 18,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),
          SizedBox(height: 13),
          CustomImageView(
            imagePath: 'assets/svg/Vector 6.svg',
            width: 228,
            fit: BoxFit.contain,
          ),
          Spacer(),
          Padding(
            padding: EdgeInsets.fromLTRB(13, 0, 13, 13),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontFamily: 'Raleway',
                    fontSize: 43,
                    fontWeight: FontWeight.w500,
                  ),
                ),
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
          ),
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
}
