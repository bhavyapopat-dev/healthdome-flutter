import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class ProductSection extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;
  final String? overlayImageUrl;
  final double imageWidth;
  final bool showBottomImage;
  final bool showOverlayImage;

  const ProductSection({
    Key? key,
    required this.title,
    required this.description,
    required this.imageUrl,
    this.overlayImageUrl,
    this.imageWidth = double.infinity,
    this.showBottomImage = false,
    this.showOverlayImage = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 2),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment
                .center, // Align to start for multi-line support
            children: [
              // const Text(
              //   'NEW',
              //   style: TextStyle(
              //     color: Color(0xFFFF6D00),
              //     fontSize: 12,
              //     fontWeight: FontWeight.w600,
              //     fontFamily: 'Mukta',
              //   ),
              // ),
              // const SizedBox(width: 20),
              Expanded(
                // Allows the title to take up remaining space and wrap
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF181B22),
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Mukta',
                  ),
                  softWrap: true, // Ensures text wraps
                  // Optionally, you can set maxLines or overflow behavior
                  // maxLines: 2,
                  // overflow: TextOverflow.ellipsis,
                ),
              ),
              CustomImageView(
                imagePath: 'assets/images/product_verified_badge.png',
                width: 86,
                height: 86,
              )
            ],
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: const TextStyle(
              color: Color(0xFF181B22),
              fontSize: 12,
              fontFamily: 'Mukta',
            ),
          ),
          if (showBottomImage) ...[
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CustomImageView(
                imagePath: imageUrl,
                width: imageWidth,
                height: 150,
                fit: BoxFit.contain,
              ),
            ),
          ],
          if (showOverlayImage) ...[
            const SizedBox(height: 17),
            Stack(
              children: [
                CustomImageView(
                  imagePath: imageUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                if (overlayImageUrl != null)
                  Positioned.fill(
                    child: Center(
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF9DB3FF).withOpacity(0.44),
                              blurRadius: 27,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CustomImageView(
                          imagePath: overlayImageUrl!,
                          width: 68,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
