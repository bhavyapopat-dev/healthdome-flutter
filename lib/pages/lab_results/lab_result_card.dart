import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

enum ResultStatus {
  inRange,
  belowRange,
  aboveRange,
}

class LabResultCard extends StatelessWidget {
  final String title;
  final String date;
  final String value;
  final String unit;
  final ResultStatus status;

  const LabResultCard({
    Key? key,
    required this.title,
    required this.date,
    required this.value,
    required this.unit,
    required this.status,
  }) : super(key: key);

  String getStatusText(ResultStatus status) {
    switch (status) {
      case ResultStatus.inRange:
        return 'In-Range';
      case ResultStatus.belowRange:
        return 'Below Range';
      case ResultStatus.aboveRange:
        return 'Above Range';
    }
  }

  String getStatusImagePath(ResultStatus status) {
    switch (status) {
      case ResultStatus.inRange:
        return 'assets/images/result_inrange.png';
      case ResultStatus.belowRange:
        return 'assets/images/result_less.png';
      case ResultStatus.aboveRange:
        return 'assets/images/result_more.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF111A14).withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CustomImageView(
                    imagePath: 'assets/svg/lab_icon_purple.svg',
                    width: 20,
                    height: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.13,
                    ),
                  ),
                ],
              ),
              Text(
                date,
                style: const TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.08,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.45,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    unit,
                    style: const TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF647067),
                      letterSpacing: -0.13,
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: 96,
                child: Column(
                  children: [
                    Text(getStatusText(status)),
                    CustomImageView(
                      imagePath: getStatusImagePath(status),
                    )
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
