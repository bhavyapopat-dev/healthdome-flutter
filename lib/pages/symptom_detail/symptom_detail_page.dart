import 'package:flutter/material.dart';
import 'package:iwellhub/pages/symptom_detail/action_buttons.dart';
import 'package:iwellhub/pages/symptom_detail/how_common_section.dart';
import 'package:iwellhub/pages/symptom_detail/image_gallery.dart';
import 'package:iwellhub/pages/symptom_detail/likelihood_section.dart';
import 'package:iwellhub/pages/symptom_detail/pain_level_section.dart';
import 'package:iwellhub/pages/symptom_detail/risk_factor_section.dart';
import 'package:iwellhub/pages/symptom_detail/risk_level_display.dart';
import 'package:iwellhub/pages/symptom_detail/symptom_detail_header.dart';
import 'package:iwellhub/pages/symptom_detail/symptoms_section.dart';

class SymptomDetailPage extends StatefulWidget {
  const SymptomDetailPage({Key? key}) : super(key: key);

  @override
  _SymptomDetailPageState createState() => _SymptomDetailPageState();
}

class _SymptomDetailPageState extends State<SymptomDetailPage> {
  int selectedTabIndex =
      0; // Keeps track of the selected tab (0 = Overview, 1 = AI Insight)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header remains at the top
            SymptomDetailHeader(),
            // Translate content upwards to create overlap with header
            Transform.translate(
              offset: Offset(0, 75), // Adjust this value for overlap
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Custom segmented-style tab buttons
                  SizedBox(
                    height: 30,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16),
                    height: 50,
                    decoration: BoxDecoration(
                      color: Color(0xFFE5E7EB),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        // Overview Tab
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedTabIndex =
                                    0; // Set selected tab index to 0 for Overview
                              });
                            },
                            child: Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: selectedTabIndex == 0
                                    ? Color(0xFFF3F4F6)
                                    : Color(0xFFE5E7EB),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Details',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // AI Insight Tab
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedTabIndex =
                                    1; // Set selected tab index to 1 for AI Insight
                              });
                            },
                            child: Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: selectedTabIndex == 1
                                    ? Color(0xFFF3F4F6)
                                    : Color(0xFFE5E7EB),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Treatment',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Conditional content based on the selected tab
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    child: selectedTabIndex == 0
                        ? Column(
                            children: [
                              // Design elements here
                              const RiskLevelDisplay(),
                              const Divider(height: 64),
                              const ImageGallery(),
                              const Divider(height: 64),
                              const SymptomsSection(),
                              const Divider(height: 64),
                              const PainLevelSection(),
                              const Divider(height: 64),
                              const LikelihoodSection(),
                              const Divider(height: 64),
                              const HowCommonSection(),
                              const Divider(height: 64),
                              const RiskFactorSection(),
                              const SizedBox(height: 32),
                              const SymptomActionButtons(),
                            ],
                          )
                        : Center(
                            child: Text(
                              'Treatment Content Coming Soon',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
