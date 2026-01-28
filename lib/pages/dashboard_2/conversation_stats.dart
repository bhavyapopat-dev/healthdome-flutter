import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class ConversationStats extends StatelessWidget {
  final String total;
  final String left;
  const ConversationStats({Key? key, required this.total, required this.left})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          total,
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: -0.47,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'Conversation Topics',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.white,
            letterSpacing: -0.06,
          ),
        ),
        SizedBox(height: 12),
        _buildStatRow('assets/svg/cb_chat.svg', '$left left'),
        SizedBox(height: 4),
        _buildStatRow('assets/svg/cb_chart.svg', 'Slow Response'),
      ],
    );
  }

  Widget _buildStatRow(String iconUrl, String text) {
    return Row(
      children: [
        CustomImageView(
          imagePath: iconUrl,
          width: 20,
          height: 20,
          fit: BoxFit.contain,
        ),
        SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.white,
            letterSpacing: -0.03,
          ),
        ),
      ],
    );
  }
}
