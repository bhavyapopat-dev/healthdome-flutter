import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class ChartHeader extends StatelessWidget {
  final String vitalName;
  final VoidCallback onSettingsPressed;

  const ChartHeader({
    Key? key,
    required this.vitalName,
    required this.onSettingsPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          // Left Chevron Icon (Optional: Implement navigation if needed)
          _buildIconButton('assets/svg/left_chevron.svg'),
          Expanded(
            child: Text(
              vitalName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                fontFamily: 'Nunito',
                letterSpacing: -0.2,
                color: Color(0xFF313A34),
              ),
            ),
          ),
          // Settings Icon Button
          GestureDetector(
            onTap: onSettingsPressed,
            child: _buildIconButton('assets/svg/settings_icon.svg'),
          ),
        ],
      ),
    );
  }

  Widget _buildIconButton(String iconPath) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: const Color(0xFFE3E4E3),
      ),
      child: Center(
        child: CustomImageView(
          imagePath: iconPath,
          width: 24,
          height: 24,
        ),
      ),
    );
  }
}
