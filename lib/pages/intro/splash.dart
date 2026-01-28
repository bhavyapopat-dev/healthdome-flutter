import 'package:flutter/material.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/theme/theme_helper.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;
  const SplashScreen({Key? key, required this.setCurrentItem})
      : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? jwtToken = prefs.getString('jwt_token');

    MenuItem navigateTo = MenuItems.loading;

    if (jwtToken == null) {
      navigateTo = MenuItems.login;
    }
    await Future.delayed(Duration(seconds: 1), () {
      widget.setCurrentItem(navigateTo);
    });

    // await Future.delayed(Duration(seconds: 1), () {
    //   widget.setCurrentItem(MenuItems.loading);
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.maxFinite,
        padding: EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 4),
            _buildMainContent(context),
          ],
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildMainContent(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 36),
      child: Column(
        children: [
          SizedBox(
            width: double.maxFinite,
            child: Column(
              children: [
                SizedBox(
                  width: 132,
                  child: Column(
                    children: [
                      CustomImageView(
                        imagePath: "assets/images/Subtract.png",
                        height: 74,
                        width: double.maxFinite,
                        margin: EdgeInsets.symmetric(horizontal: 26),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Text("iWellHub", style: theme.textTheme.headlineLarge),
                SizedBox(height: 10),
                Text(
                  "Your Intelligent AI Health & Wellness Companion for Everyone.",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge!.copyWith(
                    height: 1.60,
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
