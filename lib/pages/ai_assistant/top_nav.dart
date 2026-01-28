import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class TopNav extends StatelessWidget {
  const TopNav({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildIconButton('assets/svg/leftChevron_white.svg'),
        const Expanded(
          child: Text(
            'AI Health Assistant',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              fontFamily: 'Nunito',
              letterSpacing: -0.2,
              color: Colors.white,
            ),
          ),
        ),
        _buildIconButton('assets/svg/settings_white.svg'),
      ],
    );
  }

  Widget _buildIconButton(String iconPath) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: const Color(0xFF374151),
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
