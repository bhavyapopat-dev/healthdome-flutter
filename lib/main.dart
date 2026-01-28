import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:iwellhub/screens/main_screen.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:iwellhub/utils/globals.dart' as globals;

// Entry point for the overlay
@pragma("vm:entry-point")
void overlayMain() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: OverlaySidePanel(),
  ));
}

class OverlaySidePanel extends StatefulWidget {
  @override
  _OverlaySidePanelState createState() => _OverlaySidePanelState();
}

class _OverlaySidePanelState extends State<OverlaySidePanel> {
  bool isPanelOpen = false;

  void togglePanel() {
    setState(() {
      isPanelOpen = !isPanelOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent, // Transparent background when panel is closed
      child: Stack(
        children: [
          // Sidebar panel on the right side
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            right: isPanelOpen ? 0 : -200, // Adjust panel width when hidden
            top: 0,
            bottom: 0,
            child: Container(
              width: 55, // Panel width

              color: Color.fromARGB(50, 0, 0, 0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(Icons.home, color: Colors.white, size: 36),
                    onPressed: () {
                      // Handle icon click

                      print("Home clicked");
                    },
                  ),
                  SizedBox(height: 20), // Space between icons
                  IconButton(
                    icon: Icon(Icons.settings, color: Colors.white, size: 36),
                    onPressed: () {
                      // Handle icon click
                      print("Settings clicked");
                    },
                  ),
                  // Add more icons as needed
                ],
              ),
            ),
          ),
          // Always-visible drag handle on the right side
          AnimatedPositioned(
            duration: const Duration(milliseconds: 120),
            right: isPanelOpen ? 55 : 0, // Ensure handle is always visible
            top: MediaQuery.of(context).size.height / 2 -
                50, // Centered vertically
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                if (details.delta.dx < 0 && !isPanelOpen) {
                  // Drag left to open
                  togglePanel();
                } else if (details.delta.dx > 0 && isPanelOpen) {
                  // Drag right to close
                  togglePanel();
                }
              },
              child: Container(
                width: 20, // Handle width
                height: 100, // Handle height
                color: Color.fromARGB(50, 0, 0, 0),
                child: Center(
                  child: Icon(
                    isPanelOpen
                        ? Icons.arrow_forward_ios
                        : Icons.arrow_back_ios,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> main() async {
  SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
  WidgetsFlutterBinding.ensureInitialized();
  PackageInfo packageInfo = await PackageInfo.fromPlatform();
  // String appName = packageInfo.appName;
  // String packageName = packageInfo.packageName;
  String version = packageInfo.version;
  // String buildNumber = packageInfo.buildNumber;
  globals.appVersion = version;

  bool isGranted = await FlutterOverlayWindow.isPermissionGranted();
  if (!isGranted) {
    isGranted = await FlutterOverlayWindow.requestPermission() ?? false;
  }
  if (isGranted) {
    // await FlutterOverlayWindow.showOverlay(
    //   width: 200,
    //   alignment: OverlayAlignment.centerRight,
    // );
  }

  runApp(const MyApp());
}

Future<void> requestStoragePermission(Permission permission) async {
  AndroidDeviceInfo build = await DeviceInfoPlugin().androidInfo;
  if (build.version.sdkInt >= 30) {
    var request = await Permission.manageExternalStorage.request();
    if (request.isDenied) {
      requestStoragePermission(permission);
    }
  } else {
    if (await permission.isDenied) {
      var request = await permission.request();
      if (request.isDenied) {
        requestStoragePermission(permission);
      }
    }
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(1.0)),
          child: child as Widget,
        );
      },
      title: 'AI Health App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.light().copyWith(
          primary: primaryAppColor,
        ),
        primaryColor: primaryAppColor,
        primaryColorLight: primaryAppColorLight,
      ),
      home: const MainScreen(),
    );
  }
}
