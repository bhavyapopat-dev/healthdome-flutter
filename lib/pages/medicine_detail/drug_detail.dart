import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class DrugDetail extends StatelessWidget {
  final String detail;
  final String importantNoteTitle;
  final String importantNoteMessage;

  const DrugDetail({
    Key? key,
    required this.detail,
    required this.importantNoteTitle,
    required this.importantNoteMessage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Drug Detail',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          SizedBox(height: 8),
          Text(
            detail,
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF4B5563),
            ),
          ),
          SizedBox(height: 24),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Color(0xFFFFE4E6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Color(0xFFF43F5E)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CustomImageView(
                            imagePath: 'assets/svg/error_icon.svg',
                            width: 20,
                            height: 20,
                          ),
                          SizedBox(width: 8),
                          Text(
                            importantNoteTitle,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Text(
                        importantNoteMessage,
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF374151),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
