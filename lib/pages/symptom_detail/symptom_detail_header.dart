import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class SymptomDetailHeader extends StatelessWidget {
  const SymptomDetailHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const CustomImageView(
          imagePath: 'assets/images/symptom_detail_header.png',
          width: double.infinity,
          height: 400, // Adjust the height based on your needs
          fit: BoxFit.cover,
        ),
        // Buttons on top of the image (left button)
        Positioned(
          top: 20,
          left: 20, // Button on the left
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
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
        ),
        // Button on the right
        Positioned(
          top: 20,
          right: 20, // Button on the right
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
            ),
            child: Center(
              child: CustomImageView(
                imagePath: 'assets/svg/bookmark.svg',
                width: 24,
                height: 24,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        // Adding the text "Medicine Details" in the center
        Positioned(
          top: 20, // Align with the buttons
          left: 0,
          right: 0,
          child: Center(
            child: Text(
              "Disease Details",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white, // White color for visibility
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Transform.translate(
            offset: Offset(0, 75), // Shifting the card down by 75 units
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 16,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment
                    .center, // Center align content horizontally
                children: [
                  // Center align the main title and description text
                  Text(
                    'Meralgia Paresthetica',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                    textAlign: TextAlign.center, // Center align text
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Also known as Bernhardt-Roth syndrome',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF4B5563),
                    ),
                    textAlign:
                        TextAlign.center, // Center align description text
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center, // Center align tags
                    children: [
                      _buildTag('assets/svg/symp_detail_head 1.svg', 'Curable',
                          Color(0xFFCCFBF1), Color(0xFF115E59)),
                      SizedBox(width: 8),
                      _buildTag('assets/svg/symp_detail_head 2.svg',
                          'High Risk', Color(0xFFFFE4E6), Color(0xFF9F1239)),
                      SizedBox(width: 8),
                      _buildTag('assets/svg/symp_detail_head 3.svg', '48LCs',
                          Color(0xFFFEF3C7), Color(0xFF92400E)),
                    ],
                  ),
                  SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTag(
      String iconUrl, String text, Color bgColor, Color textColor) {
    return Container(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: [
            CustomImageView(
              imagePath: iconUrl,
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              text,
              style: TextStyle(
                color: textColor,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ));
  }

  Widget _buildInfoItem(String iconPath, String text) {
    return Row(
      children: [
        CustomImageView(imagePath: iconPath, width: 20, height: 20),
        SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF4B5563),
          ),
        ),
      ],
    );
  }
}
