import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class ImageGallery extends StatelessWidget {
  const ImageGallery({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Gallery',
          style: TextStyle(
            fontFamily: 'Chakra Petch',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            CustomImageView(
                imagePath: 'assets/images/symptom_gallery 1.png',
                width: 80,
                height: 80),
            const SizedBox(width: 8),
            CustomImageView(
                imagePath: 'assets/images/symptom_gallery 2.png',
                width: 80,
                height: 80),
            const SizedBox(width: 8),
            CustomImageView(
                imagePath: 'assets/images/symptom_gallery 3.png',
                width: 80,
                height: 80),
            const SizedBox(width: 8),
            Stack(
              children: [
                CustomImageView(
                    imagePath: 'assets/images/symptom_gallery 4.png',
                    width: 80,
                    height: 80),
                Container(
                  width: 80,
                  height: 80,
                  color: const Color(0xA31F2937),
                  alignment: Alignment.center,
                  child: const Text(
                    '15+',
                    style: TextStyle(
                      fontFamily: 'Chakra Petch',
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
