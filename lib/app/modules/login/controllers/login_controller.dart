import 'dart:convert';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  var isPasswordHidden = true.obs;
  var isLoading = false.obs;
  var isEmailValid = true.obs;
  var isEmailEmpty = false.obs;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://user-crims.aii.et',
    connectTimeout: const Duration(seconds: 15), // Increased timeout
    receiveTimeout: const Duration(seconds: 15),
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json', // Ensure server returns JSON
    },
    validateStatus: (status) => true, // Allow all status codes to be handled
  ));

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  // Validate email
  void validateEmail() {
    final email = emailController.text.trim();
    if (email.isEmpty) {
      isEmailEmpty.value = true;
      isEmailValid.value = false;
    } else {
      isEmailValid.value = GetUtils.isEmail(email);
      isEmailEmpty.value = false;
    }
  }

  // Login method
  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    // Validate inputs
    if (email.isEmpty || password.isEmpty) {
      _showSnackBar('Error', 'Please enter both email and password.', ContentType.failure);
      return;
    }

    validateEmail();
    if (!isEmailValid.value) {
      _showSnackBar('Error', 'Please enter a valid email address.', ContentType.failure);
      return;
    }

    isLoading.value = true;

    try {
      final response = await _dio.post(
        '/api/user/token',
        data: {
          'email': email,
          'password': password,
        },
      );

      print('Login response status: ${response.statusCode}');
      print('Login raw response: ${response.data}');

      // Ensure response.data is a Map
      dynamic responseBody = response.data;
      if (responseBody is String) {
        try {
          responseBody = jsonDecode(responseBody);
        } catch (e) {
          print('Failed to parse login response as JSON: $e');
          _showSnackBar('Error', 'Invalid server response format.', ContentType.failure);
          return;
        }
      }

      if (response.statusCode == 200 && responseBody is Map<String, dynamic>) {
        final accessToken = responseBody['access'];
        final refreshToken = responseBody['refresh'];

        if (accessToken != null && refreshToken != null) {
          // Store tokens in SharedPreferences
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('access_token', accessToken);
          await prefs.setString('refresh_token', refreshToken);
          await prefs.setString('email', email);

          _showSnackBar('Success', 'Login successful!', ContentType.success);
          Get.offAllNamed(Routes.BOTTOM_NAV_HOME);
        } else {
          _showSnackBar('Error', 'Invalid response: Tokens missing.', ContentType.failure);
        }
      } else {
        String errorMessage = 'Login failed. Please try again.';
        if (responseBody is Map<String, dynamic>) {
          errorMessage = responseBody['message']?.toString() ??
              responseBody['detail']?.toString() ??
              errorMessage;
        } else if (responseBody is String) {
          errorMessage = responseBody;
        }
        _showSnackBar('Error', errorMessage, ContentType.failure);
      }
    } on DioException catch (e) {
      print('Login DioException:');
      print('Error type: ${e.type}');
      print('Status code: ${e.response?.statusCode}');
      print('Response data: ${e.response?.data}');
      print('Error message: ${e.message}');

      String errorMessage = 'Something went wrong. Please try again.';
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout) {
        errorMessage = 'Connection timeout. Please check your internet connection.';
      } else if (e.type == DioExceptionType.connectionError) {
        errorMessage = 'Network error. Unable to reach the server.';
      } else if (e.response != null) {
        dynamic errorData = e.response!.data;
        if (errorData is String) {
          try {
            errorData = jsonDecode(errorData);
          } catch (_) {
            errorMessage = errorData;
          }
        }
        if (errorData is Map<String, dynamic>) {
          errorMessage = errorData['message']?.toString() ??
              errorData['detail']?.toString() ??
              'Login failed with status ${e.response!.statusCode}.';
        } else {
          errorMessage = errorData?.toString() ?? errorMessage;
        }
      } else if (e.type == DioExceptionType.badCertificate) {
        errorMessage = 'SSL certificate error. Please contact support.';
      }
      _showSnackBar('Error', errorMessage, ContentType.failure);
    } catch (e) {
      print('Login unexpected error: $e');
      _showSnackBar('Error', 'An unexpected error occurred: $e', ContentType.failure);
    } finally {
      isLoading.value = false;
    }
  }

  // Check if a valid token exists in SharedPreferences
  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final accessToken = prefs.getString('access_token');

    if (accessToken != null) {
      Get.offAllNamed(Routes.BOTTOM_NAV_HOME);
    }
  }

  // Helper method to show snackbar notifications
  void _showSnackBar(String title, String message, ContentType type) {
    final snackBar = SnackBar(
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      content: AwesomeSnackbarContent(
        title: title,
        message: message,
        contentType: type,
        titleTextStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        messageTextStyle: TextStyle(
          fontSize: 12,
          color: Colors.white,
        ),
      ),
    );

    ScaffoldMessenger.of(Get.context!)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  void showHelpToast() {
    Get.snackbar(
      'Login Help',
      'Enter a valid email and password to log in. If you forgot your password, use the "Forgot Password" option.',
      snackPosition: SnackPosition.TOP,
      duration: Duration(seconds: 3),
      backgroundColor: Colors.grey[800],
      colorText: Colors.white,
    );
  }

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}