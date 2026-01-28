import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class Header extends StatelessWidget {
  const Header({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.network(
            'https://cdn.builder.io/api/v1/image/assets/TEMP/af3963445c35cf7cb9f5c1dd204f9c912646425565a78d26f41e07d509acf596?placeholderIfAbsent=true&apiKey=6006fa967efd420d89dfa62f94ea6f54',
            width: 60,
            height: 60,
            fit: BoxFit.contain,
          ),
          Text(
            'Body Nutrition',
            style: TextStyle(
              fontFamily: 'Raleway',
              fontSize: 17,
              fontWeight: FontWeight.w400,
              letterSpacing: -0.54,
            ),
          ),
          Container(
            width: 60,
            height: 61,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(107),
              color: Color(0xFFF6F6F6),
            ),
            child: Center(
              child: CustomImageView(
                imagePath: 'assets/svg/scanner.svg',
                width: 25,
                height: 26,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
