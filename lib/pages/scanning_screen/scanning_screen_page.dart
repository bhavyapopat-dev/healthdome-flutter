import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/utils/size_utils.dart';
import 'package:iwellhub/widgets/custom_icon_button.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class CameraScreen extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;

  const CameraScreen({super.key, required this.setCurrentItem});

  @override
  _CameraScreenState createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with SingleTickerProviderStateMixin {
  CameraController? _cameraController;
  List<CameraDescription>? cameras;
  bool _isCameraInitialized = false;
  bool _isRecording = false;
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _initializeCamera();

    // Initialize the animation controller for the scanning animation
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3), // Duration for the scan animation
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0, end: 1).animate(_animationController);
  }

  Future<void> _initializeCamera() async {
    cameras = await availableCameras();
    _cameraController = CameraController(
      cameras![0], // Use the rear camera
      ResolutionPreset.high,
      enableAudio: false, // Set to false if you only need photos
    );

    try {
      await _cameraController!.initialize();
      setState(() {
        _isCameraInitialized = true;
      });
    } catch (e) {
      print('Error initializing camera: $e');
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _capturePhoto() async {
    if (_cameraController != null && _cameraController!.value.isInitialized) {
      try {
        XFile file = await _cameraController!.takePicture();
        print('Picture saved to: ${file.path}');
        // You can now save the file or do something with it
      } catch (e) {
        print('Error capturing photo: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isCameraInitialized
          ? Stack(
              children: [
                // Full-screen CameraPreview with LayoutBuilder
                LayoutBuilder(
                  builder: (context, constraints) {
                    return SizedBox(
                      width: constraints.maxWidth,
                      height: constraints.maxHeight,
                      child: CameraPreview(_cameraController!),
                    );
                  },
                ),

                // Scanning overlay animation
                Positioned.fill(
                  child: CustomPaint(
                    painter: ScannerOverlay(animation: _animation),
                  ),
                ),

                // Top Row with two buttons (space between)
                Positioned(
                  top: 40, // Top margin
                  left: 20,
                  right: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildInfoCard(
                        iconUrl: 'assets/svg/scanner_screen_top L.svg',
                        value: '78',
                        unit: '%pill',
                      ),
                      _buildInfoCard(
                        iconUrl: 'assets/svg/scanner_screen_top R.svg',
                        value: '25',
                        unit: 'mg',
                      ),
                    ],
                  ),
                ),

                // Bottom Row with three buttons (space between)
                Positioned(
                  bottom: 30, // Bottom margin
                  left: 64,
                  right: 64,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CustomIconButton(
                        height: 60.h,
                        color: Colors.white,
                        width: 60.h,
                        padding: EdgeInsets.all(16.h),
                        child: CustomImageView(
                          imagePath: "assets/icons/settings.png",
                        ),
                      ),
                      CustomIconButton(
                        color: Colors.white,
                        height: 90.h,
                        width: 90.h,
                        padding: EdgeInsets.all(20.h),
                        alignment: Alignment.center,
                        child: CustomImageView(
                          height: 30,
                          width: 30,
                          imagePath: "assets/svg/camera_icon.svg",
                        ),
                      ),
                      CustomIconButton(
                        onTap: () {
                          widget.setCurrentItem(MenuItems.medichart);
                        },
                        color: Colors.white,
                        height: 60.h,
                        width: 60.h,
                        padding: EdgeInsets.all(6.h),
                        child: CustomImageView(
                          imagePath: 'assets/svg/news_menu_icon.svg',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )
          : Center(child: CircularProgressIndicator()),
    );
  }

  Widget _buildInfoCard({
    required String iconUrl,
    required String value,
    required String unit,
  }) {
    return Container(
      width: 60,
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(3, 7, 18, 0.05),
            blurRadius: 32,
            offset: Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomImageView(
            imagePath: iconUrl,
            width: 48,
            height: 48,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: Color(0xFF1F2937),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                  letterSpacing: -0.16,
                ),
              ),
              Text(
                unit,
                style: TextStyle(
                  color: Color(0xFF4B5563),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 1,
                  letterSpacing: -0.03,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ScannerOverlay extends CustomPainter {
  final Animation<double> animation;

  ScannerOverlay({required this.animation}) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    // Set the white color and thick stroke for the corners
    final Paint paint = Paint()
      ..color = Colors.white.withOpacity(0.8) // White color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8.0;

    // Define the horizontal and vertical margins separately
    final double horizontalMargin = 95.0;
    final double verticalMargin = 170.0;

    // Define the corner length
    final double cornerLength = 40.0;

    // Top-left corner
    canvas.drawLine(
        Offset(horizontalMargin, verticalMargin),
        Offset(horizontalMargin + cornerLength, verticalMargin),
        paint); // Horizontal
    canvas.drawLine(
        Offset(horizontalMargin, verticalMargin),
        Offset(horizontalMargin, verticalMargin + cornerLength),
        paint); // Vertical

    // Top-right corner
    canvas.drawLine(
        Offset(size.width - horizontalMargin, verticalMargin),
        Offset(size.width - horizontalMargin - cornerLength, verticalMargin),
        paint); // Horizontal
    canvas.drawLine(
        Offset(size.width - horizontalMargin, verticalMargin),
        Offset(size.width - horizontalMargin, verticalMargin + cornerLength),
        paint); // Vertical

    // Bottom-left corner
    canvas.drawLine(
        Offset(horizontalMargin, size.height - verticalMargin),
        Offset(horizontalMargin + cornerLength, size.height - verticalMargin),
        paint); // Horizontal
    canvas.drawLine(
        Offset(horizontalMargin, size.height - verticalMargin),
        Offset(horizontalMargin, size.height - verticalMargin - cornerLength),
        paint); // Vertical

    // Bottom-right corner
    canvas.drawLine(
        Offset(size.width - horizontalMargin, size.height - verticalMargin),
        Offset(size.width - horizontalMargin - cornerLength,
            size.height - verticalMargin),
        paint); // Horizontal
    canvas.drawLine(
        Offset(size.width - horizontalMargin, size.height - verticalMargin),
        Offset(size.width - horizontalMargin,
            size.height - verticalMargin - cornerLength),
        paint); // Vertical

    // Calculate the position of the scanning line
    final double scanLineY =
        animation.value * (size.height - 2 * verticalMargin) + verticalMargin;

    // Draw the scanning line within the rectangle bounds
    final Offset start = Offset(horizontalMargin - 25, scanLineY);
    final Offset end = Offset(size.width + 25 - horizontalMargin, scanLineY);
    canvas.drawLine(start, end, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
