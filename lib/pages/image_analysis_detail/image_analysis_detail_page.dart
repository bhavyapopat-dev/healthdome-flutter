import 'package:flutter/material.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:accordion/accordion.dart';
import 'package:accordion/controllers.dart';

class ImageAnalysisDetailPage extends StatefulWidget {
  const ImageAnalysisDetailPage({super.key});

  @override
  State<ImageAnalysisDetailPage> createState() =>
      _ImageAnalysisDetailPageState();
}

class _ImageAnalysisDetailPageState extends State<ImageAnalysisDetailPage> {
  final List<Map<String, dynamic>> analysisHistory = [
    {
      "_id": "66f2a2d0e36da9749698835d",
      "user": "66b34ed5030b5530928dbf32",
      "bodyPartName": "hand",
      "imageType": "Photo",
      "accuracy": "95%",
      "diagnosis":
          "The image shows a keratosis pilaris which are small, rough bumps that appear most often on the upper arms, thighs, cheeks, and buttocks.",
      "advice":
          "Keratosis pilaris is a common skin condition that is not harmful, but it can be itchy and unsightly. There is no cure for keratosis pilaris, but there are treatments that can help to improve the appearance of the bumps.",
      "description":
          "The image is a close-up of a person's hand with the keratosis pilaris, with small, white bumps visible. It is a skin condition that is not contagious and is typically harmless.",
      "fileUrl":
          "https://iwellness.s3.ap-south-1.amazonaws.com/image-analysis/1727177420905-WhatsApp%20Image%202024-08-14%20at%2012.33.24%20PM.jpeg",
    },
    {
      "_id": "66f2a2b4e36da97496988359",
      "user": "66b34ed5030b5530928dbf32",
      "bodyPartName": "Skin",
      "imageType": "Photo",
      "accuracy": "99%",
      "diagnosis": "This is a benign nevus (mole).",
      "advice":
          "Monitor for any changes in size, shape, color or texture. If you notice any changes, consult a dermatologist.",
      "description":
          "The image shows a small, brown mole on the skin. It has a smooth surface and is regular in shape. These features are consistent with a benign nevus.",
      "fileUrl":
          "https://iwellness.s3.ap-south-1.amazonaws.com/image-analysis/1727177393721-WhatsApp%20Image%202024-08-14%20at%2012.34.05%20PM.jpeg",
    },
    // More analysis data...
  ];

  Map<String, dynamic> analysisData = {};

  static const headerStyle = TextStyle(
      color: Color(0xffffffff), fontSize: 18, fontWeight: FontWeight.bold);

  static const contentStyle =
      TextStyle(fontSize: 14, fontWeight: FontWeight.normal);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    analysisData = analysisHistory.first;
  }

  @override
  Widget build(BuildContext context) {
    // Extracting accuracy percentage as a double value
    final accuracy =
        double.tryParse(analysisData['accuracy'].replaceAll('%', '')) ?? 0.0;

    return Scaffold(
      body: SingleChildScrollView(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                _buildIconButton(
                    'assets/svg/left_chevron.svg'), // Icon button retained at top
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'AI Image Analysis',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                fontFamily: 'Chakra Petch',
                letterSpacing: -0.33,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Displaying the Image
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Image.network(
                      analysisData['fileUrl'],
                      width: 220,
                      fit: BoxFit.cover,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Type: ${analysisData['imageType']}',
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        CircularPercentIndicator(
                          animation: true,
                          radius: 60.0,
                          lineWidth: 10.0,
                          percent: accuracy / 100,
                          circularStrokeCap: CircularStrokeCap.round,
                          center: Text(
                            '${accuracy.toStringAsFixed(1)}%\nAccuracy',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          progressColor: primaryAppColor,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          '${analysisData['imageType']} of: ${analysisData['bodyPartName']}',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 20),
                Accordion(
                  headerBorderColor: Colors.blueGrey,
                  headerBorderColorOpened: Colors.transparent,
                  // headerBorderWidth: 1,
                  headerBackgroundColorOpened: primaryAppColor,
                  contentBackgroundColor: Colors.white,
                  contentBorderColor: primaryAppColor,
                  contentBorderWidth: 3,
                  contentHorizontalPadding: 20,
                  scaleWhenAnimating: true,
                  openAndCloseAnimation: true,
                  headerPadding:
                      const EdgeInsets.symmetric(vertical: 7, horizontal: 15),
                  sectionOpeningHapticFeedback: SectionHapticFeedback.heavy,
                  sectionClosingHapticFeedback: SectionHapticFeedback.light,
                  children: [
                    AccordionSection(
                      isOpen: true,
                      contentVerticalPadding: 20,
                      leftIcon: const Icon(Icons.medical_information,
                          color: Colors.white),
                      header: const Text('Diagnosis', style: headerStyle),
                      content: Text(
                          analysisData['diagnosis'] ?? 'No Diagnosis provided.',
                          style: contentStyle),
                    ),
                    AccordionSection(
                      isOpen: true,
                      contentVerticalPadding: 20,
                      leftIcon: const Icon(Icons.medical_information,
                          color: Colors.white),
                      header: const Text('Advice', style: headerStyle),
                      content: Text(
                          analysisData['advice'] ?? 'No Advice provided.',
                          style: contentStyle),
                    ),
                    AccordionSection(
                      isOpen: true,
                      contentVerticalPadding: 20,
                      leftIcon: const Icon(Icons.medical_information,
                          color: Colors.white),
                      header: const Text('Description', style: headerStyle),
                      content: Text(
                          analysisData['description'] ??
                              'No Description provided.',
                          style: contentStyle),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      )),
    );
  }

  Widget _buildIconButton(String iconPath) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: const Color(0xFFE3E4E3),
      ),
      child: Center(
        child: CustomImageView(
          imagePath: iconPath,
          width: 24,
          height: 24,
        ),
      ),
    );
  }
}
