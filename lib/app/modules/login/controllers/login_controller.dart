import 'dart:convert';
import 'package:crimes_v1/app/utils/constants/config.dart';
import 'package:crimes_v1/app/utils/validators/phone_validator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  var emailError = ''.obs;
  TextEditingController emailController = TextEditingController();
  var passwordError = ''.obs;
  TextEditingController passwordController = TextEditingController();
  var isPasswordHidden = true.obs;
  var isLoading = false.obs;

  final Dio _dio = Dio(BaseOptions(
    baseUrl: Config.baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {'Content-Type': 'application/json'},
    followRedirects: true,
    maxRedirects: 5,
    validateStatus: (status) {
      return status != null && (status >= 200 && status < 300 || status == 301);
    },
  ));

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  // Validate form inputs
  bool _validateForm() {
    bool hasErrors = false;

    // Email or phone validation
    final identifier = emailController.text.trim();
    if (!GetUtils.isEmail(identifier) && !isEthiopianPhoneNumber(identifier)) {
      emailError.value = 'Enter a valid email or Ethiopian phone number';
      hasErrors = true;
    } else {
      emailError.value = '';
    }

    // Password Validation
    if (passwordController.text.isEmpty) {
      passwordError.value = 'Password is required';
      hasErrors = true;
    } else {
      passwordError.value = '';
    }

    return !hasErrors;
  }

  // API call to login
  Future<void> login() async {
    if (!_validateForm()) {
      _showSnackBar(
        'Error',
        'Please fix the form errors before submitting.',
        Colors.red,
      );
      return;
    }

    isLoading.value = true;
    try {
      print(emailController.text);
      final response = await _dio.post(
        '/auth/customer/login',
        data: {
          'identifier': emailController.text.trim(),
          'password': passwordController.text.trim(),
        },
      );

      // Log the response for debugging
      print('Response Status Code: ${response.statusCode}');
      print('Response Data: ${jsonEncode(response.data)}');
      print('Response Headers: ${response.headers}');

      final responseBody = response.data is Map ? response.data as Map<String, dynamic> : null;

      if (response.statusCode == 200 || response.statusCode == 201) {
        final accessToken = responseBody?['access'];
        final refreshToken = responseBody?['refresh'];

        if (accessToken != null && refreshToken != null) {
          // Save tokens in SharedPreferences
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('access_token', accessToken);
          await prefs.setString('refresh_token', refreshToken);

          print('Showing success snackbar'); // Debug
          _showSnackBar(
            'Success',
            'Login successful!',
            Colors.green,
          );
          // Delay navigation to ensure snackbar is visible
          await Future.delayed(const Duration(seconds: 3));
          Get.offAllNamed(Routes.BOTTOM_NAV_HOME); // Adjust route as needed
        } else {
          print('Showing error snackbar: Missing tokens'); // Debug
          _showSnackBar(
            'Error',
            'Invalid response from server. Missing tokens.',
            Colors.red,
          );
        }
      } else {
        final errorMessage = responseBody != null && responseBody.containsKey('message')
            ? responseBody['message'].toString()
            : 'Login failed. Please try again.';
        print('Showing error snackbar: $errorMessage'); // Debug
        _showSnackBar('Error', errorMessage, Colors.red);
      }
    } on DioException catch (e) {
      // Log the error for debugging
      print('DioException: ${e.message}');
      print('DioException Response Data: ${jsonEncode(e.response?.data)}');
      print('DioException Response Headers: ${e.response?.headers}');

      String errorMessage = 'Failed to connect to the server.';
      if (e.response?.data != null) {
        final errorData = e.response!.data is Map ? e.response!.data as Map<String, dynamic> : null;
        errorMessage = errorData != null && errorData.containsKey('message')
            ? errorData['message'].toString()
            : 'Invalid credentials or server error.';
        if (e.response?.statusCode == 401) {
          errorMessage = 'Invalid email or password.';
        }
      }
      print('Showing Dio error snackbar: $errorMessage'); // Debug
      _showSnackBar('Error', errorMessage, Colors.red);
    } catch (e) {
      print('Unexpected Error: $e');
      print('Showing unexpected error snackbar'); // Debug
      _showSnackBar('Error', 'An unexpected error occurred.', Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  // Check if a valid token exists in SharedPreferences
  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final accessToken = prefs.getString('access_token');

    if (accessToken != null && accessToken.isNotEmpty) {
      print('Valid token found, navigating to home');
      Get.offAllNamed(Routes.BOTTOM_NAV_HOME); // Adjust route as needed
    }
  }

  void _showSnackBar(String title, String message, Color backgroundColor) {
    print('Attempting to show snackbar: $title - $message'); // Debug
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: backgroundColor,
      colorText: Colors.white,
      duration: const Duration(seconds: 4),
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
      isDismissible: true,
      animationDuration: const Duration(milliseconds: 300),
    );
  }

  void showHelpToast() {
    print('Showing help snackbar'); // Debug
    Get.snackbar(
      'Login Help',
      'Enter a valid email and password to log in. If you forgot your password, use the "Forgot Password" option.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.grey[800],
      colorText: Colors.white,
      duration: const Duration(seconds: 4),
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
      isDismissible: true,
      animationDuration: const Duration(milliseconds: 300),
    );
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}