import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/theme/app_decoration.dart';
import 'package:iwellhub/theme/custom_text_style.dart';
import 'package:iwellhub/theme/theme_helper.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoadingQuoteScreen extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;

  const LoadingQuoteScreen({Key? key, required this.setCurrentItem})
      : super(key: key);

  @override
  _LoadingQuoteScreenState createState() => _LoadingQuoteScreenState();
}

class _LoadingQuoteScreenState extends State<LoadingQuoteScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _progressAnimation;
  Timer? _timer;
  int _currentQuoteIndex = 0;
  late MenuItem redirectTo;
  bool _dataFetchStarted = false;
  bool _dataFetched = false;

  // List of quotes and authors
  final List<Map<String, String>> _quotes = [
    {
      "quote": "Health is the complete harmony of the body and soul.",
      "author": "Aristotle"
    },
    {
      "quote": "Take care of your body. It's the only place you have to live.",
      "author": "Jim Rohn"
    },
    {
      "quote": "Your body hears everything your mind says.",
      "author": "Naomi Judd"
    },
    {"quote": "To keep the body in good health is a duty.", "author": "Buddha"},
    {
      "quote": "Happiness is the highest form of health.",
      "author": "Dalai Lama"
    },
  ];

  @override
  void initState() {
    super.initState();

    // Initialize the AnimationController with total duration covering fast and slow parts
    _controller = AnimationController(
      duration: const Duration(seconds: 8), // Adjusted for pause at 90%
      vsync: this,
    );

    // Define the TweenSequence for different animation segments
    _progressAnimation = TweenSequence<double>([
      // Fast progression from 0% to 50%
      TweenSequenceItem<double>(
        tween: Tween<double>(begin: 0.0, end: 0.5)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 50, // 50% of the animation duration
      ),
      // Slow progression from 50% to 90%
      TweenSequenceItem<double>(
        tween: Tween<double>(begin: 0.5, end: 0.9)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 50, // Remaining 50% of the animation duration
      ),
    ]).animate(_controller);

    // Listen to animation value changes
    _controller.addListener(() {
      setState(() {}); // Update UI on each tick

      // Check if progress has reached or exceeded 90%
      if (_progressAnimation.value >= 0.9 && !_dataFetchStarted) {
        _dataFetchStarted = true;
        _controller.stop(); // Pause the animation at 90%
      }
    });

    // Start the animation
    _controller.forward();

    // Start fetching data immediately
    fetchDashboardData();

    // Timer to change quotes every 2.5 seconds
    _timer = Timer.periodic(const Duration(milliseconds: 2500), (Timer timer) {
      setState(() {
        _currentQuoteIndex = (_currentQuoteIndex + 1) % _quotes.length;
      });
    });
  }

  /// Fetches dashboard data using APIClient.handleApiCall
  Future<void> fetchDashboardData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(APIEndpoints.dashboard),
      onSuccess: (responseBody) async {
        // Check if new data is valid
        if (responseBody != null) {
          // Retrieve the existing dashboard data for comparison
          String? existingData = prefs.getString('dashboard_data');
          String newData = jsonEncode(responseBody);

          // Only update if the new data is different
          if (existingData != newData) {
            await prefs.setString('dashboard_data', newData);
          }
        }

        // Determine redirect screen based on user data
        await determineRedirectScreen();

        // Data fetching is complete
        _dataFetched = true;

        // Resume the animation to complete to 100%
        _controller
            .animateTo(1.0,
                duration: const Duration(seconds: 1), curve: Curves.easeInOut)
            .then((_) {
          redirectToScreen(); // Redirect after completion
        });
      },
      onError: (error) async {
        // Print error for debugging
        print("Error fetching dashboard data: $error");

        // Show error snackbar to inform the user
        showErrorSnackbar(
            "Failed to load new dashboard data. Using cached data for now.");

        // Determine redirect screen based on user data
        await determineRedirectScreen();

        // Proceed with existing dashboard data without alteration
        _dataFetched = true;
        _controller
            .animateTo(1.0,
                duration: const Duration(seconds: 1), curve: Curves.easeInOut)
            .then((_) {
          redirectToScreen(); // Redirect after completion
        });
      },
      showSuccessToast: false,
    );
  }

  /// Determines the screen to redirect based on user data
  Future<void> determineRedirectScreen() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.getString('user') != null &&
        prefs.getString('jwt_token') != null) {
      Map<String, dynamic> userData = jsonDecode(prefs.getString('user')!);
      bool hasOnboarded = userData['hasOnboarded'] ?? true;
      if (hasOnboarded) {
        redirectTo = MenuItems.dashboard2;
      } else {
        redirectTo = MenuItems.onboarding;
      }
    } else {
      redirectTo = MenuItems.login;
    }
  }

  /// Displays an error snackbar with a given message.
  void showErrorSnackbar(String message) {
    final snackBar = SnackBar(
      backgroundColor: Colors.redAccent,
      content: Text(message),
    );
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel(); // Cancel the timer when disposing
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        backgroundColor: appTheme.blue50,
        body: Container(
          width: double.maxFinite,
          height: MediaQuery.sizeOf(context).height,
          decoration: BoxDecoration(
            color: appTheme.blue50,
            image: const DecorationImage(
              image: AssetImage("assets/images/loading_screen.png"),
              fit: BoxFit.fill,
            ),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 104,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Spacer(),
                Container(
                  width: double.maxFinite,
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    children: [
                      const CustomImageView(
                        imagePath: "assets/images/Subtract.png",
                      ),
                      const SizedBox(height: 32),

                      // AnimatedSwitcher to transition between quotes
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 500),
                        child: Column(
                          key: ValueKey<int>(
                              _currentQuoteIndex), // Unique key for each quote change
                          children: [
                            Text(
                              _quotes[_currentQuoteIndex]["quote"]!,
                              key: ValueKey(
                                  _quotes[_currentQuoteIndex]["quote"]),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineLarge!
                                  .copyWith(height: 1.27),
                            ),
                            const SizedBox(height: 30),
                            Text(
                              "— ${_quotes[_currentQuoteIndex]["author"]}"
                                  .toUpperCase(),
                              style: CustomTextStyles.titleSmallPrimary,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 160),
                      Container(
                        width: double.maxFinite,
                        margin: const EdgeInsets.symmetric(horizontal: 42),
                        decoration: BoxDecoration(
                          color: appTheme.whiteA700.withOpacity(0.32),
                          borderRadius: BorderRadiusStyle.roundedBorder2,
                        ),
                        child: Stack(
                          children: [
                            // Background white bar
                            Container(
                              height: 10,
                              decoration: BoxDecoration(
                                color: appTheme.whiteA700.withOpacity(0.32),
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                            // Animated blue progress bar
                            LayoutBuilder(
                              builder: (context, constraints) {
                                return Container(
                                  height: 10,
                                  width: constraints.maxWidth *
                                      _progressAnimation.value,
                                  decoration: BoxDecoration(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    borderRadius: BorderRadius.circular(3),
                                    boxShadow: [
                                      BoxShadow(
                                        color: appTheme.whiteA700
                                            .withOpacity(0.25),
                                        spreadRadius: 2,
                                        blurRadius: 2,
                                        offset: const Offset(0, 0),
                                      ),
                                    ],
                                  ),
                                );
                              },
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
      ),
    );
  }

  /// Navigates to the designated screen based on redirectTo
  void redirectToScreen() {
    widget.setCurrentItem(redirectTo);
  }
}
