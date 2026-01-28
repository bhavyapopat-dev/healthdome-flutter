import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.message, color: Color(0xFF4B5563)),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search Conversations...',
                border: InputBorder.none,
                hintStyle: TextStyle(
                  color: Color(0xFF4B5563),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.06,
                  fontFamily: 'Chakra Petch',
                ),
              ),
            ),
          ),
          Icon(Icons.search, color: Color(0xFF4B5563))
        ],
      ),
    );
  }
}
