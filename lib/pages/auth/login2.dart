import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class Login2 extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;
  const Login2({Key? key, required this.setCurrentItem}) : super(key: key);

  @override
  State<Login2> createState() => _Login2State();
}

class _Login2State extends State<Login2> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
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

          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('jwt_token', jwtToken);
          await prefs.setString('user', jsonEncode(user));

          bool hasOnboarded = user['hasOnboarded'] ?? false;
          if (hasOnboarded) {
            widget.setCurrentItem(MenuItems.dashboard2);
          } else {
            widget.setCurrentItem(MenuItems.onboarding);
          }
        },
        logoutIfUnauthorizedOrForbidden: false,
        onUnauthorizedOrForbidden: (responseBody) async {
          String message = responseBody['message'];
          bool hasVerificaionMessage =
              message == "Please verify your mobile number";
          bool userIsVerified = responseBody['is_verified'] ?? false;

          if (hasVerificaionMessage && !userIsVerified) {
            sendOtp();
          }
        });
  }

  Future<void> sendOtp() async {
    var payload = {
      "email": emailController.text,
      "password": passwordController.text
    };
    await APIClient.handleApiCall(
        context: context,
        apiCall: () => APIClient.post(APIEndpoints.sendMobileOTP, payload),
        onSuccess: (responseBody) async {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('otp_userId', responseBody['userId']);
          widget.setCurrentItem(MenuItems.verifyOtp);
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B71FE),
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'iWellHealth',
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Welcome back! Please enter your details.',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.65,
            minChildSize: 0.65,
            maxChildSize: 0.82,
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Form(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerRight,
                            child: GestureDetector(
                              onTap: () {
                                widget.setCurrentItem(MenuItems.register);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF6F6F6),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Text(
                                  'Sign Up',
                                  style: TextStyle(
                                    color: Color(0xFF3B71FE),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: emailController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color(0xFFF6F6F6),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                              hintText: 'Email Address',
                              hintStyle: const TextStyle(
                                color: Color(0xFF515151),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 18),
                          TextFormField(
                            controller: passwordController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color(0xFFF6F6F6),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                              hintText: 'Password',
                              hintStyle: const TextStyle(
                                color: Color(0xFF515151),
                                fontWeight: FontWeight.w400,
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  isPasswordHidden
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: Colors.grey.shade600,
                                ),
                                onPressed: () {
                                  setState(() {
                                    isPasswordHidden = !isPasswordHidden;
                                  });
                                },
                              ),
                            ),
                            obscureText: isPasswordHidden,
                          ),
                          const SizedBox(height: 14),
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              'Forgot Password',
                              style: TextStyle(
                                color: Color(0xFF3B71FE),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () => login(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF3B71FE),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 70,
                                  vertical: 20,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Text(
                                    'Sign In',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
