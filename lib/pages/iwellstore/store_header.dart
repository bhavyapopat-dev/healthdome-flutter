import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class StoreHeader extends StatelessWidget {
  const StoreHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "iWellHealth Innovations",
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic),
            ),
            CustomImageView(
              imagePath:
                  'https://cdn.builder.io/api/v1/image/assets/TEMP/103ed9a9be8198d84e7355ba57d86a4a324a323a246a0e260f0ae8d3f7bf7e54',
              width: 137,
              fit: BoxFit.contain,
            ),
          ],
        ),
        Text(
          "From around the world!",
          style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic),
        ),
      ],
    );
  }
}
