import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class PillAttribute extends StatelessWidget {
  final String iconUrl;
  final String label;

  const PillAttribute({
    Key? key,
    required this.iconUrl,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomImageView(
          imagePath: iconUrl,
          width: 56,
          height: 56,
          fit: BoxFit.contain,
        ),
        SizedBox(height: 12),
        Text(
          label,
          style: TextStyle(
            color: Color(0xFF4B5563),
            fontSize: 14,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.03,
          ),
        ),
      ],
    );
  }
}
