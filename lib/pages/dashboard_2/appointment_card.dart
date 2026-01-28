import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class AppointmentCard extends StatelessWidget {
  final String doctorName;
  // final double rating;
  // final String specialty;
  final String time;
  // final String imageUrl;

  const AppointmentCard({
    Key? key,
    required this.doctorName,
    // required this.rating,
    // required this.specialty,
    required this.time,
    // required this.imageUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CustomImageView(
            imagePath: 'assets/images/default_avatar.png',
            width: 72,
            height: 72,
            fit: BoxFit.cover,
          ),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      doctorName,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.06,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    SizedBox(width: 4),
                    SvgPicture.asset(
                      'assets/svg/verified.svg',
                      width: 20,
                      height: 20,
                    ),
                  ],
                ),
                SizedBox(height: 6),
                // Row(
                //   children: [
                //     SvgPicture.asset(
                //       'assets/svg/d2 star.svg',
                //       width: 16,
                //       height: 16,
                //     ),
                //     SizedBox(width: 4),
                //     Text(
                //       rating.toString(),
                //       style: TextStyle(
                //         fontSize: 14,
                //         fontWeight: FontWeight.w500,
                //         letterSpacing: -0.03,
                //         color: Color(0xFF1F2937),
                //       ),
                //     ),
                //     SizedBox(width: 8),
                //     Container(
                //       width: 4,
                //       height: 4,
                //       decoration: BoxDecoration(
                //         color: Color(0xFFD1D5DB),
                //         shape: BoxShape.circle,
                //       ),
                //     ),
                //     SizedBox(width: 8),
                //     Text(
                //       specialty,
                //       style: TextStyle(
                //         fontSize: 14,
                //         fontWeight: FontWeight.w500,
                //         letterSpacing: -0.03,
                //         color: Color(0xFF1F2937),
                //       ),
                //     ),
                //   ],
                // ),
                // SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.01,
                        color: Color(0xFF4B5563),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SvgPicture.asset(
            'assets/svg/right_chevron.svg',
            width: 24,
            height: 24,
          ),
        ],
      ),
    );
  }
}
