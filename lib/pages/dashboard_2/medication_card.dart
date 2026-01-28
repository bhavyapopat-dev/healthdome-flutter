import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class MedicationCard extends StatelessWidget {
  final String name;
  // final String description;
  final String dosage;
  final String details;

  const MedicationCard({
    Key? key,
    required this.name,
    // required this.description,
    required this.dosage,
    required this.details,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomImageView(
                imagePath: 'assets/svg/medication 2.svg',
                width: 48,
                height: 48,
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                        letterSpacing: -0.03,
                      ),
                    ),
                    // SizedBox(height: 4),
                    // Text(
                    //   description,
                    //   style: TextStyle(
                    //     fontSize: 14,
                    //     fontWeight: FontWeight.w500,
                    //     color: Color(0xFF1F2937),
                    //     letterSpacing: -0.03,
                    //   ),
                    // ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          dosage,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1E64FA),
                            letterSpacing: -0.01,
                          ),
                        ),
                        SizedBox(width: 4),
                        CustomImageView(
                          imagePath: 'assets/svg/right_chevron.svg',
                          width: 16,
                          height: 16,
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      details,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF4B5563),
                        letterSpacing: -0.01,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text('Skipped'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFF3F4F6),
                    foregroundColor: Color(0xFF4B5563),
                    textStyle: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    minimumSize: Size(double.infinity, 32),
                  ),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text('Taken'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFEDE9FE),
                    foregroundColor: Color(0xFF1E64FA),
                    textStyle: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    minimumSize: Size(double.infinity, 32),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
