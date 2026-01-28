import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class ImageComparisonPage extends StatelessWidget {
  const ImageComparisonPage({super.key});

  @override
  Widget build(BuildContext context) {
    // List of image paths in assets
    final List<Map<String, String>> imagePaths = [
      {
        "imagePath": "assets/images/compare_1.jpg",
        "date": "2023-01-10",
      },
      {
        "imagePath": "assets/images/compare_2.jpg",
        "date": "2023-02-15",
      },
      {
        "imagePath": "assets/images/compare_3.jpg",
        "date": "2023-03-20",
      },
      {
        "imagePath": "assets/images/compare_4.jpg",
        "date": "2023-04-25",
      },
    ];

    return Scaffold(
      body: Column(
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
              'Image Comparison',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                fontFamily: 'Chakra Petch',
                letterSpacing: -0.33,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, // 4 images per row
                  crossAxisSpacing: 8.0, // space between images horizontally
                  mainAxisSpacing: 8.0, // space between images vertically
                ),
                itemCount: imagePaths.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      // Navigate to the full-screen image page
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FullScreenImagePage(
                            imagePath: imagePaths[index]["imagePath"] ?? "",
                          ),
                        ),
                      );
                    },
                    child: Image.asset(
                      imagePaths[index]["imagePath"] ?? "",
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),
          ),
          Center(
            child: FilledButton(
              onPressed: () {
                // Navigate to the image comparison view
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        CompareImagesPage(imagePaths: imagePaths),
                  ),
                );
              },
              child: const Text('Compare'),
            ),
          ),
          SizedBox(
            height: 10,
          ),
        ],
      ),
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

// Full-screen Image Page
class FullScreenImagePage extends StatelessWidget {
  final String imagePath;

  const FullScreenImagePage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: InteractiveViewer(
          child: Image.asset(
            imagePath,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}

// Compare Images Page
class CompareImagesPage extends StatefulWidget {
  final List<Map<String, String>> imagePaths;

  const CompareImagesPage({super.key, required this.imagePaths});

  @override
  _CompareImagesPageState createState() => _CompareImagesPageState();
}

class _CompareImagesPageState extends State<CompareImagesPage> {
  double _currentSliderValue = 0;

  @override
  Widget build(BuildContext context) {
    int currentIndex = _currentSliderValue.toInt();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text('Compare Images'),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.black,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Date Text just below the AppBar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              widget.imagePaths[currentIndex]["date"]!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          // Image and Slider side by side
          Expanded(
            child: Row(
              children: [
                // Image in the center
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Center(
                      child: Image.asset(
                        widget.imagePaths[currentIndex]["imagePath"]!,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                // Vertical Slider on the right side
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: RotatedBox(
                    quarterTurns: -1,
                    child: SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: Colors.blue,
                        inactiveTrackColor: Colors.grey,
                        thumbColor: Colors.blue,
                        overlayColor: Colors.white.withOpacity(0.2),
                      ),
                      child: Slider(
                        value: _currentSliderValue,
                        min: 0,
                        max: (widget.imagePaths.length - 1).toDouble(),
                        divisions: widget.imagePaths.length - 1,
                        onChanged: (value) {
                          setState(() {
                            _currentSliderValue = value;
                          });
                        },
                        label: widget.imagePaths[currentIndex][
                            "date"], // Optional for displaying in value indicator
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
