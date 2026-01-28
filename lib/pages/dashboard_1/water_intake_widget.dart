import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class WaterIntakeWidget extends StatelessWidget {
  final String value;
  final String unit;
  const WaterIntakeWidget({Key? key, required this.value, required this.unit})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 134,
      height: 204,
      padding: EdgeInsets.all(13),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        color: Color(0xFFBCE7F0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCircularIcon('assets/svg/coffee.svg'),
              CustomImageView(
                imagePath: 'assets/svg/more.svg',
                width: 17,
                fit: BoxFit.contain,
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSmallCircularIcon('assets/svg/add.svg'),
              CustomImageView(
                imagePath: 'assets/svg/Water Bottle Illustration.svg',
              ),
              _buildSmallCircularIcon('assets/svg/minus.svg'),
            ],
          ),
          SizedBox(height: 8),
          Text(
            'Water Intake',
            style: TextStyle(
              fontFamily: 'Raleway',
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
          RichText(
            text: TextSpan(
              style: TextStyle(
                fontFamily: 'Raleway',
                fontSize: 13,
                color: Colors.black,
              ),
              children: [
                TextSpan(
                  text: '$value $unit',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(text: ' / '),
                TextSpan(
                  text: '2.5 L',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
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

  Widget _buildSmallCircularIcon(String imageUrl) {
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(107),
        color: Color(0xFF91C1CB),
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
