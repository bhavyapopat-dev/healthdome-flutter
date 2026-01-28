import 'package:flutter/material.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/theme/app_decoration.dart';
import 'package:iwellhub/theme/custom_text_style.dart';
import 'package:iwellhub/theme/theme_helper.dart';
import 'package:iwellhub/utils/size_utils.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:iwellhub/widgets/custom_search_view.dart';
import 'package:iwellhub/widgets/symptom_tags_section_item.dart';
import 'package:another_stepper/dto/stepper_data.dart';
import 'package:another_stepper/widgets/another_stepper.dart';
import '../../../widgets/custom_icon_button.dart';

class AiSymptomCheckerScreen extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;
  AiSymptomCheckerScreen({Key? key, required this.setCurrentItem})
      : super(key: key);

  @override
  _AiSymptomCheckerScreenState createState() => _AiSymptomCheckerScreenState();
}

class _AiSymptomCheckerScreenState extends State<AiSymptomCheckerScreen> {
  TextEditingController searchtwoController = TextEditingController();

  // Move the symptoms list here so it can be dynamically updated
  List<String> symptoms = ['Headache', 'Fever', 'Nausea', 'Cough', 'Fatigue'];

  // List of selected symptoms to display as tags
  List<String> selectedSymptoms = [];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: SizedBox(
          width: double.maxFinite,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.only(top: 40.h),
                    child: Column(
                      children: [
                        SizedBox(height: 20.h),
                        Container(
                          width: double.maxFinite,
                          margin: EdgeInsets.symmetric(horizontal: 16.h),
                          child: Column(
                            children: [
                              SizedBox(
                                width: double.maxFinite,
                                child: Column(
                                  children: [
                                    Text(
                                      "What are your symptoms?",
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: theme.textTheme.headlineLarge
                                          ?.copyWith(
                                        height: 1.27,
                                      ),
                                    ),
                                    SizedBox(height: 34.h),
                                    CustomSearchView(
                                      hintText: "Search for a symptom",
                                      suggestionList: symptoms,
                                      onAddSymptom: (symptom) {
                                        setState(() {
                                          if (!selectedSymptoms
                                              .contains(symptom)) {
                                            selectedSymptoms.add(symptom);
                                            searchtwoController.clear();
                                          }
                                        });
                                      },
                                    ),
                                    SizedBox(height: 34.h),
                                    Text(
                                      "My Symptoms",
                                      style: theme.textTheme.titleSmall,
                                    ),
                                    SizedBox(height: 12.h),
                                    _buildSymptomTagsSection(context),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Spacer to push the following content to the bottom
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Symptom checker finding score",
                      style: theme.textTheme.titleSmall,
                    ),
                    SizedBox(height: 12.h),
                    Container(
                      height: 8.h,
                      width: 342.h,
                      decoration: BoxDecoration(
                        color: appTheme.blueGray700,
                        borderRadius: BorderRadius.circular(3.h),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(3.h),
                        child: LinearProgressIndicator(
                          value: 0.4,
                          backgroundColor: appTheme.blueGray700,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            theme.colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 14.h),
                    Text(
                      "More score means you will get accurate results",
                      style: theme.textTheme.bodyMedium,
                    ),
                    SizedBox(height: 60.h),
                    Container(
                      width: double.maxFinite,
                      margin: EdgeInsets.symmetric(horizontal: 34.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomIconButton(
                            height: 64.h,
                            width: 64.h,
                            padding: EdgeInsets.all(16.h),
                            child: CustomImageView(
                              imagePath: "assets/icons/settings.png",
                            ),
                          ),
                          CustomIconButton(
                            height: 80.h,
                            width: 80.h,
                            padding: EdgeInsets.all(20.h),
                            alignment: Alignment.center,
                            child: CustomImageView(
                              height: 30,
                              width: 30,
                              imagePath: "assets/icons/search.png",
                            ),
                          ),
                          CustomIconButton(
                            onTap: () {
                              widget.setCurrentItem(MenuItems.browseSymptoms);
                            },
                            height: 64.h,
                            width: 64.h,
                            padding: EdgeInsets.all(16.h),
                            child: CustomImageView(
                              imagePath: "assets/icons/reports.png",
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
        ),
      ),
    );
  }

  Widget _buildStepperSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.symmetric(horizontal: 36.h),
      child: AnotherStepper(
        iconHeight: 56,
        iconWidth: 46,
        stepperDirection: Axis.horizontal,
        activeIndex: 0,
        barThickness: 2,
        inverted: true,
        stepperList: [
          StepperData(
            iconWidget: SizedBox(
              width: 46.h,
              child: Column(
                children: [
                  Container(
                    width: double.maxFinite,
                    margin: EdgeInsets.symmetric(horizontal: 10.h),
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 8.h,
                          width: 8.h,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.secondaryContainer,
                            borderRadius: BorderRadius.circular(3.h),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          "Step 1",
                          style: CustomTextStyles.titleMediumBlueGray900,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          StepperData(
            iconWidget: SizedBox(
              width: 50.h,
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(6.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: theme.colorScheme.onPrimaryContainer,
                        width: 1.h,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 8.h,
                          width: 8.h,
                          decoration: BoxDecoration(
                            color: appTheme.blueGray700,
                            borderRadius: BorderRadius.circular(3.h),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          "Step 2",
                          style: CustomTextStyles.titleMediumBlueGray900,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSymptomTagsSection(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.symmetric(horizontal: 18.h),
      child: Wrap(
        runSpacing: 8.h,
        spacing: 8.h,
        children: selectedSymptoms.map((symptom) {
          return InputChip(
            label: Text(symptom),
            onDeleted: () {
              setState(() {
                selectedSymptoms
                    .remove(symptom); // Remove the symptom when 'X' is pressed
              });
            },
          );
        }).toList(),
      ),
    );
  }
}
