import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class ActionButton extends StatelessWidget {
  final String label;
  final String iconUrl;
  final VoidCallback onPressed;

  const ActionButton({
    Key? key,
    required this.label,
    required this.iconUrl,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF1E64FA),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.06,
            ),
          ),
          SizedBox(width: 14),
          CustomImageView(
            imagePath: iconUrl,
            width: 24,
            height: 24,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
