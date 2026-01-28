import 'dart:math';
import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class MedicationHeader extends StatelessWidget {
  final String title;
  final List<dynamic> tags;
  final String description;
  final String price;
  final String timeTaken;
  final String dosageFrequency;

  const MedicationHeader({
    Key? key,
    required this.title,
    required this.tags,
    required this.description,
    required this.price,
    required this.timeTaken,
    required this.dosageFrequency,
  }) : super(key: key);

  // Helper function to generate random colors
  Color _getRandomColor() {
    final random = Random();
    return Color.fromARGB(
      255,
      random.nextInt(256),
      random.nextInt(256),
      random.nextInt(256),
    );
  }

  // Assign a complementary text color based on background brightness
  Color _getTextColor(Color background) {
    // Simple luminance check
    return background.computeLuminance() > 0.5 ? Colors.black : Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    // Generate tag widgets with random colors
    List<Widget> tagWidgets = tags.map((tag) {
      final bgColor = _getRandomColor();
      final textColor = _getTextColor(bgColor);
      return _buildTag(tag, bgColor, textColor);
    }).toList();

    return Stack(
      children: [
        const CustomImageView(
          imagePath: 'assets/images/med_detail img.png',
          width: double.infinity,
          height: 400, // Adjust the height based on your needs
          fit: BoxFit.cover,
        ),
        // Buttons on top of the image (left button)
        Positioned(
          top: 20,
          left: 20,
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
          right: 20,
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
            ),
            child: Center(
              child: CustomImageView(
                imagePath: 'assets/svg/settings_icon.svg',
                width: 24,
                height: 24,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        // Title text centered on top of the image
        Positioned(
          top: 20,
          left: 0,
          right: 0,
          child: Center(
            child: Text(
              "Drug Details",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Transform.translate(
            offset: Offset(0, 75),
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: tagWidgets,
                  ),
                  SizedBox(height: 12),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF4B5563),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildInfoItem('assets/svg/med_detail head 1.svg', price),
                      _buildInfoItem(
                          'assets/svg/med_detail head 2.svg', timeTaken),
                      _buildInfoItem(
                          'assets/svg/med_detail head 3.svg', dosageFrequency),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTag(String text, Color bgColor, Color textColor) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4), // spacing between tags
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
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
