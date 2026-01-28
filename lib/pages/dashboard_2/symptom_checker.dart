import 'package:flutter/material.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class SymptomChecker extends StatelessWidget {
  final Function(MenuItem) setCurrentItem;
  const SymptomChecker({Key? key, required this.setCurrentItem})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxWidth: 343),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'AI Symptom Checker',
                style: TextStyle(
                  fontFamily: 'Chakra Petch',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.06,
                  color: Color(0xFF1F2937),
                ),
              ),
              CustomImageView(
                imagePath: 'assets/svg/more.svg',
                width: 24,
                height: 24,
                fit: BoxFit.contain,
              ),
            ],
          ),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color(0xFF1F2937),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '8+',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.33,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Active Symptoms',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              letterSpacing: -0.06,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setCurrentItem(MenuItems.symptoms);
                      },
                      child: CustomImageView(
                        imagePath:
                            'assets/svg/Solid arrow diagonal top right.svg',
                        width: 32,
                        height: 32,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                SymptomSearch(),
                SizedBox(height: 12),
                CommonSymptoms(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SymptomSearch extends StatelessWidget {
  const SymptomSearch({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF374151),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Search symptoms...',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.06,
              color: Colors.white,
            ),
          ),
          CustomImageView(
            imagePath: 'assets/svg/Solid search.svg',
            width: 24,
            height: 24,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}

class CommonSymptoms extends StatelessWidget {
  const CommonSymptoms({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Most Common',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.01,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 8),
        Wrap(
          spacing: 4,
          runSpacing: 4,
          children: [
            _buildSymptomChip('Fever'),
            _buildSymptomChip('Coughing'),
            _buildSymptomChip('Nausea'),
            _buildSymptomChip('Stomachache'),
          ],
        ),
      ],
    );
  }

  Widget _buildSymptomChip(
    String label,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: Color(0xFF374151),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          SizedBox(width: 4),
          CustomImageView(
            imagePath: 'assets/svg/01 close x.svg',
            width: 16,
            height: 16,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
