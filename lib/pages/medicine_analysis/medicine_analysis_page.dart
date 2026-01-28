import 'package:flutter/material.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/pages/medicine_analysis/pill_info_card.dart';
import 'package:iwellhub/pages/medicine_analysis/pill_attribute.dart';
import 'package:iwellhub/pages/medicine_analysis/action_button.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class MedicineAnalysisPage extends StatelessWidget {
  final Function(MenuItem) setCurrentItem;
  const MedicineAnalysisPage({Key? key, required this.setCurrentItem})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          constraints: BoxConstraints(maxWidth: 480),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
          ),
          padding: EdgeInsets.symmetric(vertical: 32, horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomImageView(
                imagePath: 'assets/images/med_analysis.png',
                fit: BoxFit.contain,
              ),
              SizedBox(height: 24),
              PillInfoCard(
                name: 'Amoxiciline',
                description: 'Successfully analyzed with AI/ML',
              ),
              SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  PillAttribute(
                    iconUrl: 'assets/svg/med_analysis 1.svg',
                    label: 'High Dosage',
                  ),
                  PillAttribute(
                    iconUrl: 'assets/svg/med_analysis 2.svg',
                    label: 'Antibiotic',
                  ),
                  PillAttribute(
                    iconUrl: 'assets/svg/med_analysis 3.svg',
                    label: '2x Daily',
                  ),
                ],
              ),
              SizedBox(height: 32),
              ActionButton(
                label: 'See Details',
                iconUrl: 'assets/svg/Monotone arrow right.svg',
                onPressed: () {
                  // Handle button press
                  setCurrentItem(MenuItems.medicineDetail);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
