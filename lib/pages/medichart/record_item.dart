import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class RecordItem extends StatelessWidget {
  final String icon;
  final String title;
  final String count;

  const RecordItem({
    Key? key,
    required this.icon,
    required this.title,
    required this.count,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          CustomImageView(imagePath: icon, width: 32, height: 32),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF313A34),
              ),
            ),
          ),
          Text(
            count,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFFA2A9A4),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.chevron_right,
            size: 24,
            color: Color(0xFF647067),
          ),
        ],
      ),
    );
  }
}
