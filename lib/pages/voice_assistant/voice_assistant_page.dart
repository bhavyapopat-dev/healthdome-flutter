import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class VoiceAssistantPage extends StatefulWidget {
  const VoiceAssistantPage({Key? key}) : super(key: key);

  @override
  _VoiceAssistantPageState createState() => _VoiceAssistantPageState();
}

class _VoiceAssistantPageState extends State<VoiceAssistantPage> {
  final RecorderController recorderController = RecorderController();
  bool isRecording = false;

  @override
  void initState() {
    super.initState();
    recorderController
      ..androidEncoder = AndroidEncoder.aac
      ..androidOutputFormat = AndroidOutputFormat.mpeg4
      ..iosEncoder = IosEncoder.kAudioFormatMPEG4AAC
      ..sampleRate = 44100;
  }

  @override
  void dispose() {
    recorderController.dispose();
    super.dispose();
  }

  void toggleRecording() async {
    if (isRecording) {
      await recorderController.stop();
    } else {
      await recorderController.record();
    }
    setState(() => isRecording = !isRecording);
  }

  void showAttachmentOptions() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Attach',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const Divider(),
              ListTile(
                leading: Icon(Icons.image, color: Color(0xFF7062C1)),
                title: Text('Attach Image'),
                onTap: () {
                  // Handle image attachment
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: Icon(Icons.attach_file, color: Color(0xFF7062C1)),
                title: Text('Attach File'),
                onTap: () {
                  // Handle file attachment
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 40),
          child: Column(
            children: [
              // Chat Header
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: const Color(0xFFE5E5E5)),
                              ),
                              child: Center(
                                child: IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.arrow_back),
                                ),
                              ),
                            ),
                            const Spacer(),
                            const Text(
                              'Ask Tomato AI',
                              style: TextStyle(
                                color: Color(0xFF171717),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Inter',
                              ),
                            ),
                            const Spacer(), // Adds flexible space to ensure "Ask Tomato AI" is centered
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 224),

              // Audio Visualizer and Prompt Text
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (isRecording)
                      AudioWaveforms(
                        recorderController: recorderController,
                        size: Size(MediaQuery.of(context).size.width, 100),
                        waveStyle: WaveStyle(
                          waveColor: const Color(0xFF7062C1),
                          showMiddleLine: false,
                        ),
                      )
                    else
                      const AudioVisualizer(),
                    const Spacer(),
                    // Chat Input
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _CircularButton(
                          icon: Icons.close,
                          onPressed: () {
                            // Handle close button press
                          },
                        ),
                        const SizedBox(width: 20),
                        _CircularButton(
                          icon: Icons.mic,
                          onPressed: toggleRecording,
                          isActive: isRecording,
                        ),
                        const SizedBox(width: 20),
                        _CircularButton(
                          icon: Icons.image,
                          onPressed:
                              showAttachmentOptions, // Opens bottom sheet
                        ),
                      ],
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
}

// Audio Visualizer (Static Bars for when not recording)
class AudioVisualizer extends StatelessWidget {
  const AudioVisualizer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomImageView(
          imagePath: 'assets/svg/voice_assistant_bot.svg',
          width: 80,
          height: 80,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 20),
        const Text(
          'Welcome to Chat by Tomato AI',
          style: TextStyle(
            color: Color(0xFF7062C1),
            fontSize: 20,
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        const Text(
          'Get started by writing a task and Chat can do the rest. Not sure where to start? Check out the Prompt Library for inspiration.',
          style: TextStyle(
            color: Color(0xFF737373),
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.57,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    ));
  }

  double _getBarHeight(int index) {
    const List<double> heights = [
      16,
      32,
      48,
      40,
      24,
      32,
      32,
      64,
      72,
      80,
      64,
      48,
      56,
      67,
      56,
      49,
      32,
      18,
      10,
      10,
      10,
      16,
      48,
      40,
      24,
      16,
      32,
      48,
      40,
      28,
      16,
      12,
      12,
      12,
      12,
      12,
      12,
      12,
      12,
      12
    ];
    return heights[index % heights.length];
  }
}

class _AudioBar extends StatelessWidget {
  final double height;

  const _AudioBar({Key? key, required this.height}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 2,
      height: height,
      decoration: BoxDecoration(
        color: height <= 12 ? const Color(0xFFE5E5E5) : const Color(0xFF7062C1),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

// Circular Button for Input Controls (Mic, Send, Image)
class _CircularButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final bool isActive;

  const _CircularButton({
    Key? key,
    required this.icon,
    required this.onPressed,
    this.isActive = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isActive ? 64 : 56,
      height: isActive ? 64 : 56,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? const Color(0xFF7062C1) : Colors.white,
        border: isActive
            ? Border.all(color: const Color(0x291B5BFF), width: 6)
            : null,
      ),
      child: IconButton(
        icon: Icon(icon),
        color: isActive ? Colors.white : Colors.black,
        iconSize: isActive ? 32 : 24,
        onPressed: onPressed,
      ),
    );
  }
}
