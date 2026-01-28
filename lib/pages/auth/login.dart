import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/theme/custom_text_style.dart';
import 'package:iwellhub/theme/theme_helper.dart';
import 'package:iwellhub/utils/size_utils.dart';
import 'package:iwellhub/widgets/custom_elevated_button.dart';
import 'package:iwellhub/widgets/custom_icon_button.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:iwellhub/widgets/custom_text_form_field.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ignore_for_file: must_be_immutable
class SignInSignUpScreen extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;
  SignInSignUpScreen({Key? key, required this.setCurrentItem})
      : super(key: key);

  @override
  State<SignInSignUpScreen> createState() => _SignInSignUpScreenState();
}

class _SignInSignUpScreenState extends State<SignInSignUpScreen> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool isPasswordHidden = true;

  Future<void> login(BuildContext context) async {
    var payload = {
      "email": emailController.text,
      "password": passwordController.text
    };

    await APIClient.handleApiCall(
        context: context,
        apiCall: () => APIClient.post(
              APIEndpoints.login,
              payload,
            ),
        onSuccess: (responseBody) async {
          var user = responseBody['data']['user'];
          String jwtToken = responseBody['data']['token'];

          String userString = jsonEncode(user);

          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('jwt_token', jwtToken);
          await prefs.setString('user', userString);

          bool hasOnboarded = user['hasOnboarded'] ?? false;

          if (hasOnboarded) {
            widget.setCurrentItem(MenuItems.dashboard2);
          } else {
            widget.setCurrentItem(MenuItems.onboarding);
          }
        },
        logoutIfUnauthorizedOrForbidden: false,
        onError: (error) {
          print("Error: $error");
        });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: appTheme.gray100,
        resizeToAvoidBottomInset: false,
        body: Form(
          key: _formKey,
          child: Container(
            width: double.maxFinite,
            padding: EdgeInsets.all(14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomImageView(
                  imagePath: "assets/images/Subtract.png",
                  height: 32,
                  width: 34,
                ),
                SizedBox(height: 12),
                SizedBox(
                  width: double.maxFinite,
                  child: Column(
                    children: [
                      Text(
                        "Sign In To iWellHub",
                        style: theme.textTheme.headlineLarge,
                      ),
                      SizedBox(height: 28),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Email Address",
                          style: CustomTextStyles.titleSmallBlueGray900,
                        ),
                      ),
                      SizedBox(height: 8.8),
                      CustomTextFormField(
                        controller: emailController,
                        hintText: "email@example.com",
                        prefix: Container(
                          margin: EdgeInsets.fromLTRB(16, 16, 8, 16),
                          child: CustomImageView(
                            imagePath: "assets/icons/email.png",
                            height: 24,
                            width: 24,
                            fit: BoxFit.contain,
                          ),
                        ),
                        prefixConstraints: BoxConstraints(
                          maxHeight: 56,
                        ),
                        contentPadding: EdgeInsets.all(16),
                      ),
                      SizedBox(height: 24),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Password",
                          style: CustomTextStyles.titleSmallBlueGray900,
                        ),
                      ),
                      SizedBox(height: 8.8),
                      CustomTextFormField(
                        controller: passwordController,
                        hintText: "*************",
                        textInputAction: TextInputAction.done,
                        textInputType: TextInputType.visiblePassword,
                        obscureText: isPasswordHidden,
                        prefix: Container(
                          margin: EdgeInsets.fromLTRB(16, 16, 8, 16),
                          child: CustomImageView(
                            imagePath: "assets/icons/password.png",
                            height: 24,
                            width: 24,
                            fit: BoxFit.contain,
                          ),
                        ),
                        suffix: GestureDetector(
                            onTap: () {
                              setState(() {
                                isPasswordHidden = !isPasswordHidden;
                              });
                            },
                            child: Container(
                              margin: EdgeInsets.all(16),
                              child: CustomImageView(
                                imagePath: "assets/icons/visibility.png",
                                height: 24,
                                width: 24,
                                fit: BoxFit.contain,
                              ),
                            )),
                        suffixConstraints: BoxConstraints(
                          maxHeight: 56,
                        ),
                        contentPadding: EdgeInsets.all(16),
                      ),
                      SizedBox(height: 32),
                      CustomElevatedButton(
                        onPressed: () {
                          // setCurrentItem(MenuItems.onboarding);
                          login(context);
                        },
                        text: "Sign In",
                        rightIcon: Container(
                          margin: EdgeInsets.only(left: 12),
                          child: CustomImageView(
                            imagePath: "assets/icons/right_arrow.png",
                            height: 24,
                            width: 24,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      // SizedBox(height: 32),
                      // _buildOrSeparator(context),
                      // SizedBox(height: 32),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.center,
                      //   mainAxisSize: MainAxisSize.min,
                      //   children: [
                      //     CustomIconButton(
                      //       height: 56,
                      //       width: 56,
                      //       padding: EdgeInsets.all(16),
                      //       child: CustomImageView(
                      //         imagePath: "assets/icons/facebook.png",
                      //       ),
                      //     ),
                      //     SizedBox(width: 8),
                      //     CustomIconButton(
                      //       height: 56,
                      //       width: 56,
                      //       padding: EdgeInsets.all(16),
                      //       child: CustomImageView(
                      //         imagePath: "assets/icons/google.png",
                      //       ),
                      //     ),
                      //     SizedBox(width: 8),
                      //     CustomIconButton(
                      //       height: 56,
                      //       width: 56,
                      //       padding: EdgeInsets.all(16),
                      //       child: CustomImageView(
                      //         imagePath: "assets/icons/instagram.png",
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      SizedBox(height: 32),
                      GestureDetector(
                        onTap: () {
                          widget.setCurrentItem(MenuItems.register);
                        },
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "Don't have",
                                style: theme.textTheme.titleSmall,
                              ),
                              TextSpan(
                                text: " an account? ",
                                style: theme.textTheme.titleSmall,
                              ),
                              TextSpan(
                                text: "Sign Up",
                                style: CustomTextStyles
                                    .titleSmallPrimaryExtraBold
                                    .copyWith(
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.left,
                        ),
                      ),
                      SizedBox(height: 36),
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

  /// Section Widget
  Widget _buildOrSeparator(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 4),
              child: Divider(),
            ),
          ),
          SizedBox(width: 8),
          Align(
            alignment: Alignment.center,
            child: Text(
              "or".toUpperCase(),
              style: theme.textTheme.labelLarge,
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 4),
              child: Divider(),
            ),
          ),
        ],
      ),
    );
  }
}
