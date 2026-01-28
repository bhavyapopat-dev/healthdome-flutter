import 'package:flutter/material.dart';
import 'package:iwellhub/pages/health_risks/disease_risk_card.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class HealthRisksPage extends StatelessWidget {
  const HealthRisksPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          color: const Color(0xFFF1F5F9),
        ),
        padding: const EdgeInsets.fromLTRB(
            16, 13, 16, 0), // Removed bottom padding for better scroll handling
        child: SingleChildScrollView(
          // Wrap the Column in SingleChildScrollView to handle overflow
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color(0xFFDDE4EE),
                    ),
                    child: Center(
                      child: CustomImageView(
                        imagePath: 'assets/svg/left_chevron.svg',
                        width: 24,
                        height: 24,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Blood Pressure Risks',
                      style: TextStyle(
                        color: const Color(0xFF1E293B),
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.16,
                        fontFamily: 'Plus Jakarta Sans',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 39),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Disease Risks',
                    style: TextStyle(
                      color: const Color(0xFF1E293B),
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.06,
                      fontFamily: 'Plus Jakarta Sans',
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        'Highest Risk',
                        style: TextStyle(
                          color: const Color(0xFF475569),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.04,
                          fontFamily: 'Plus Jakarta Sans',
                        ),
                      ),
                      const SizedBox(width: 6),
                      CustomImageView(
                        imagePath: 'assets/svg/Monotone filter.svg',
                        width: 20,
                        height: 20,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              DiseaseRiskCard(
                iconUrl: 'assets/svg/risk_heart.svg',
                title: 'Heart Failure',
                subtitle: 'Possible complications',
                riskPercentage: 100,
              ),
              const SizedBox(height: 8),
              DiseaseRiskCard(
                iconUrl: 'assets/svg/risk_kidney.svg',
                title: 'Kidney Disease',
                subtitle: 'High intake of sodium.',
                riskPercentage: 75,
              ),
              const SizedBox(height: 8),
              DiseaseRiskCard(
                iconUrl: 'assets/svg/risk_liver.svg',
                title: 'Liver Failure',
                subtitle: 'Increased blood pressure.',
                riskPercentage: 50,
              ),
              const SizedBox(height: 8),
              DiseaseRiskCard(
                iconUrl: 'assets/svg/risk_bone.svg',
                title: 'Bone Disease',
                subtitle: 'Damage blood vessels',
                riskPercentage: 10,
              ),
              const SizedBox(height: 8), // Adding some bottom space
            ],
          ),
        ),
      ),
    );
  }
}
