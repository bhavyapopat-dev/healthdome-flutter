import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'dart:math';

class MedicationGallery extends StatelessWidget {
  final List<dynamic> galleryImages;

  const MedicationGallery({
    Key? key,
    required this.galleryImages,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Determine how many images to show before the "more" item.
    const int maxVisibleImages = 3;
    final int totalImages = galleryImages.length;
    final int visibleCount = min(totalImages, maxVisibleImages);
    final int remainingCount = totalImages - visibleCount;

    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Gallery',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              // Dynamically build gallery items for the visible images
              for (int i = 0; i < visibleCount; i++) ...[
                _buildGalleryItem(galleryImages[i]),
                SizedBox(width: 8),
              ],
              // If there are more images, show the "more" item
              if (remainingCount > 0)
                _buildMoreGalleryItem(
                  galleryImages[visibleCount],
                  remainingCount,
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGalleryItem(String imageUrl) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: CustomImageView(
        imagePath: imageUrl,
        width: 80,
        height: 80,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildMoreGalleryItem(String imageUrl, int extraCount) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Color(0xFFE5E7EB)),
      ),
      child: Stack(
        children: [
          // Use the provided image URL as the background
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CustomImageView(
              imagePath: imageUrl,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Color(0xFF1F2937).withOpacity(0.64),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          Center(
            child: Text(
              '${extraCount}+',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
