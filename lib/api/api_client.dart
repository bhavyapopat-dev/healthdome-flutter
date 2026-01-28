// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:iwellhub/screens/main_screen.dart';
import 'package:toastification/toastification.dart';

class APIClient {
  // static const String baseUrl = "http://82.112.235.111:60001";
  static const String baseUrl = "https://mobile.imbuesoft.com";
  // static const String baseUrl = "http://10.0.2.2:8082";

  static Future<Map<String, String>> getHeaders() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? jwtToken = prefs.getString('jwt_token');
    if (jwtToken != null) {
      return {
        "Content-Type": "application/json",
        "x-auth-token": jwtToken,
      };
    } else {
      return {
        "Content-Type": "application/json",
      };
    }
  }

  static Future<dynamic> handleApiCall({
    required BuildContext context,
    required Future<http.Response> Function() apiCall,
    Function(dynamic)? onSuccess,
    Function(String)? onError,
    Function(dynamic)? onUnauthorizedOrForbidden,
    bool showSuccessToast = true,
    bool logoutIfUnauthorizedOrForbidden = true,
  }) async {
    try {
      var response = await apiCall();
      var jsonBody = response.body;
      log("Reponse Body: $jsonBody");

      if (response.statusCode == 200 || response.statusCode == 201) {
        var responseBody = jsonDecode(response.body);
        var successMessage =
            responseBody['message'] ?? 'Action completed successfully!';

        if (showSuccessToast == true) {
          _showToast(context, successMessage, false);
        }

        if (onSuccess != null) {
          onSuccess(responseBody);
        }

        return responseBody;
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        var responseBody = jsonDecode(response.body);
        var errorMessage = responseBody['message'] ?? 'Something went wrong!';

        _showToast(context, errorMessage, true);
        if (logoutIfUnauthorizedOrForbidden == true) {
          logout(context);
        }
        if (onError != null) {
          onError(errorMessage);
        }
        if (onUnauthorizedOrForbidden != null) {
          onUnauthorizedOrForbidden(responseBody);
        }
        throw Exception('Unauthorized or forbidden');
      } else {
        var responseBody = jsonDecode(response.body);
        var errorMessage = responseBody['message'] ?? 'Something went wrong!';

        _showToast(context, errorMessage, true);

        if (onError != null) {
          onError(errorMessage);
        }

        throw Exception(errorMessage);
      }
    } catch (e) {
      print(e);
    }
  }

  static Future<http.Response> get(
    String endpoint, {
    Map<String, String>? customHeaders,
    Map<String, String>? queryParams,
  }) async {
    Uri uri = Uri.parse('$baseUrl$endpoint');

    if (queryParams != null && queryParams.isNotEmpty) {
      uri = uri.replace(queryParameters: {
        ...uri.queryParameters,
        ...queryParams,
      });
    }

    var headers = await getHeaders();

    if (customHeaders != null) {
      headers.addAll(customHeaders);
    }

    log("Request URL: $uri");
    log("Headers: $headers");

    return await http.get(uri, headers: headers);
  }

  static Future<http.Response> post(String endpoint, Map<String, dynamic> body,
      {String? pathParam, Map<String, String>? customHeaders}) async {
    var url =
        Uri.parse('$baseUrl$endpoint${pathParam != null ? '/$pathParam' : ''}');
    var headers = await getHeaders();
    if (customHeaders != null) {
      headers.addAll(customHeaders);
    }
    var jsonBody = jsonEncode(body);
    log("Headers: $headers");
    log("Request Body: $jsonBody");
    return await http.post(
      url,
      headers: headers.cast(),
      body: jsonBody,
    );
  }

  static Future<http.Response> delete(String endpoint,
      {Map<String, dynamic>? body,
      String? pathParam,
      Map<String, String>? customHeaders}) async {
    var url =
        Uri.parse('$baseUrl$endpoint${pathParam != null ? '/$pathParam' : ''}');
    var headers = await getHeaders();
    if (customHeaders != null) {
      headers.addAll(customHeaders);
    }
    var jsonBody = jsonEncode(body);
    log("Headers: $headers");
    log("Request Body: $jsonBody");
    return await http.delete(
      url,
      headers: headers.cast(),
      body: jsonBody,
    );
  }

  static Future<http.Response> patch(String endpoint, Map<String, dynamic> body,
      {String? pathParam, Map<String, String>? customHeaders}) async {
    var url =
        Uri.parse('$baseUrl$endpoint${pathParam != null ? '/$pathParam' : ''}');
    var headers = await getHeaders();
    if (customHeaders != null) {
      headers.addAll(customHeaders);
    }
    var jsonBody = jsonEncode(body);
    log("Headers: $headers");
    log("Request Body: $jsonBody");
    return await http.patch(
      url,
      headers: headers.cast(),
      body: jsonBody,
    );
  }

  static Future<http.Response> put(String endpoint, Map<String, dynamic> body,
      {String? pathParam, Map<String, String>? customHeaders}) async {
    var url =
        Uri.parse('$baseUrl$endpoint${pathParam != null ? '/$pathParam' : ''}');
    var headers = await getHeaders();
    if (customHeaders != null) {
      headers.addAll(customHeaders);
    }
    var jsonBody = jsonEncode(body);
    log("Headers: $headers");
    log("Request Body: $jsonBody");
    return await http.put(
      url,
      headers: headers.cast(),
      body: jsonBody,
    );
  }

  static void logout(BuildContext context) async {
    final mainScreenState = context.findAncestorStateOfType<MainScreenState>();
    if (mainScreenState != null) {
      mainScreenState.clearHistoryAndLogout();
    }
  }

  static void _showToast(BuildContext context, String message, bool isError) {
    toastification.show(
      context: context,
      type: isError ? ToastificationType.error : ToastificationType.success,
      style: ToastificationStyle.minimal,
      title: Text(isError ? "Error" : "Success"),
      description: Text(message),
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(
        seconds: 4,
      ),
      borderRadius: BorderRadius.circular(4.0),
      showProgressBar: false,
      closeOnClick: false,
      dragToClose: true,
      pauseOnHover: false,
    );
  }
}
