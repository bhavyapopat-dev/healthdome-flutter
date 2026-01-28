import 'package:flutter/material.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:body_part_selector/body_part_selector.dart';

class BrowseSymptomsScreen extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;
  const BrowseSymptomsScreen({Key? key, required this.setCurrentItem})
      : super(key: key);

  @override
  _BrowseSymptomsScreenState createState() => _BrowseSymptomsScreenState();
}

class _BrowseSymptomsScreenState extends State<BrowseSymptomsScreen> {
  BodyParts _bodyParts =
      const BodyParts(leftLowerArm: true, rightLowerArm: true);
  double _progressValue = 0.5; // Initial progress value (50%)

  // Method to increase progress
  void _increaseProgress() {
    setState(() {
      _progressValue += 0.1;
      if (_progressValue > 1.0) {
        _progressValue = 1.0; // Ensure it doesn't exceed 100%
      }
    });
  }

  // Method to decrease progress
  void _decreaseProgress() {
    setState(() {
      _progressValue -= 0.1;
      if (_progressValue < 0.0) {
        _progressValue = 0.0; // Ensure it doesn't go below 0%
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryAppColor),
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF1F5F9),
        body: Container(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SymptomIcon(iconUrl: 'assets/svg/left_chevron.svg'),
                    const SizedBox(width: 12),
                    const Expanded(child: TitleText(text: 'Browse Symptoms')),
                    const SizedBox(width: 12),
                    const SymptomIcon(iconUrl: 'assets/icons/settings.png'),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                SizedBox(
                  height: 550,
                  child: Stack(
                    children: [
                      // The main container with BodyPartSelectorTurnable
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(36),
                        ),
                        child: BodyPartSelectorTurnable(
                          mirrored: false,
                          selectedColor: const Color(0xFFF43F5E),
                          selectedOutlineColor: Colors.white,
                          unselectedColor: const Color(0xFFCBD5E1),
                          bodyParts: _bodyParts,
                          onSelectionUpdated: (p) =>
                              setState(() => _bodyParts = p),
                        ),
                      ),

                      // Overlay the buttons at the bottom left in a vertical column
                      Positioned(
                        bottom:
                            80.0, // Increased margin from the bottom (adjustable)
                        left: 16.0, // Margin from the left (adjustable)
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment
                              .start, // Align buttons to the left
                          children: [
                            GestureDetector(
                              onTap: () {
                                widget.setCurrentItem(MenuItems.symptomDetail);
                              },
                              child: const SymptomIcon(
                                  iconUrl: 'assets/svg/brain.svg'),
                            ),

                            SizedBox(height: 12), // Space between buttons
                            const SymptomIcon(
                                iconUrl: 'assets/svg/chart_icon.svg'),
                            SizedBox(height: 12), // Space between buttons
                            const SymptomIcon(
                                iconUrl: 'assets/svg/settings_icon.svg'),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 120.0, // Adjustable margin from the top
                        right: 16.0, // Adjustable margin from the right
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment
                              .center, // Center items horizontally
                          children: [
                            // Top Symptom Icon - Increases progress
                            GestureDetector(
                              onTap: _increaseProgress,
                              child: const SymptomIcon(
                                  iconUrl: 'assets/svg/plus_icon.svg'),
                            ),
                            SizedBox(height: 12), // Space between icons

                            // Middle Vertical Progress Bar (center aligned)
                            RotatedBox(
                              quarterTurns:
                                  3, // Rotate the progress bar to make it vertical
                              child: Container(
                                height:
                                    10, // Height of the vertical progress bar (thickness)
                                width:
                                    200, // Width of the vertical progress bar (length)
                                child: LinearProgressIndicator(
                                  value:
                                      _progressValue, // Bind the progress value
                                  backgroundColor:
                                      Colors.grey[300], // Background color
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    primaryAppColor, // Color of the progress bar
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 12), // Space between icons

                            // Bottom Symptom Icon - Decreases progress
                            GestureDetector(
                              onTap: _decreaseProgress,
                              child: const SymptomIcon(
                                  iconUrl: 'assets/svg/minus_icon.svg'),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SymptomIcon extends StatelessWidget {
  final String iconUrl;

  const SymptomIcon({Key? key, required this.iconUrl}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFFDDE4EE),
      ),
      child: Center(
        child: CustomImageView(
          imagePath: iconUrl,
          width: 24,
          height: 24,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class TitleText extends StatelessWidget {
  final String text;

  const TitleText({Key? key, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF1E293B),
        fontSize: 20,
        fontWeight: FontWeight.w800,
        fontFamily: 'Plus Jakarta Sans',
        letterSpacing: -0.16,
      ),
      textAlign: TextAlign.center,
    );
  }
}
