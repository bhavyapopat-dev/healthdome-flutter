import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class MedicationCard extends StatelessWidget {
  final String medicationName;
  final String dosage;
  final String schedule;
  final String duration;
  final String endDate;
  final int remainingCapsulesCount;
  final bool hasAutoRefill;

  const MedicationCard({
    Key? key,
    required this.medicationName,
    required this.dosage,
    required this.schedule,
    required this.duration,
    required this.endDate,
    required this.remainingCapsulesCount,
    required this.hasAutoRefill,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 6),
            blurRadius: 10,
            color: const Color(0xFF111A14).withOpacity(0.1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    CustomImageView(
                      imagePath: 'assets/svg/medication_icon.svg',
                      width: 48,
                      height: 48,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        medicationName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.18,
                          color: Color(0xFF313A34),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              CustomImageView(
                imagePath: 'assets/svg/more.svg',
                width: 24,
                height: 24,
              ),
            ],
          ),
          const Divider(
            height: 32,
            color: Color(0xFFE3E4E3),
          ),
          MedicationInfoRow(
            iconPath: 'assets/svg/med_history 1.svg',
            title: dosage,
            subtitle: schedule,
          ),
          const SizedBox(height: 16),
          MedicationInfoRow(
            iconPath: 'assets/svg/med_history 2.svg',
            title: duration,
            subtitle: endDate,
          ),
          const Divider(
            height: 32,
            color: Color(0xFFE3E4E3),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$remainingCapsulesCount Capsules Left',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.08,
                  color: Color(0xFF313A34),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: const Text(
                  'Auto-Refill',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.05,
                    color: Color(0xFF313A34),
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

class MedicationInfoRow extends StatelessWidget {
  final String iconPath;
  final String title;
  final String subtitle;

  const MedicationInfoRow({
    Key? key,
    required this.iconPath,
    required this.title,
    required this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomImageView(
          imagePath: iconPath,
          width: 24,
          height: 24,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.08,
                  color: Color(0xFF647067),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.13,
                  color: Color(0xFF313A34),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
