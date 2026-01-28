import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class GoProButton extends StatelessWidget {
  const GoProButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.white),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Go Pro, Now!',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: -0.01,
            ),
          ),
          SizedBox(width: 8),
          CustomImageView(
            imagePath: 'assets/svg/cb_star.svg',
            width: 16,
            height: 16,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
