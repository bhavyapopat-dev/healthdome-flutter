import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class FileCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final int fileCount;
  final String fileSize;

  const FileCard({
    Key? key,
    required this.iconPath,
    required this.title,
    required this.fileCount,
    required this.fileSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 165,
      height: 170,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2F3C33).withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomImageView(
                imagePath: iconPath,
                width: 48,
                height: 48,
              ),
              CustomImageView(
                imagePath: 'assets/svg/more.svg',
                width: 20,
                height: 20,
              ),
            ],
          ),
          const SizedBox(height: 40),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Nunito',
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Color(0xFF313A34),
              letterSpacing: -0.13,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                '$fileCount files',
                style: const TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF647067),
                  letterSpacing: -0.05,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE3E4E3),
                  borderRadius: BorderRadius.circular(1.5),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                fileSize,
                style: const TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF647067),
                  letterSpacing: -0.05,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
