import 'dart:convert';
import 'package:crimes_v1/app/utils/constants/config.dart';
import 'package:crimes_v1/app/utils/validators/phone_validator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';

class SignupController extends GetxController {
  var emailError = ''.obs;
  TextEditingController emailController = TextEditingController();
  var phoneError = ''.obs;
  TextEditingController phoneController = TextEditingController();
  TextEditingController nationalIdController = TextEditingController();
  var firstNameError = ''.obs;
  TextEditingController firstNameController = TextEditingController();
  var middleNameError = ''.obs;
  TextEditingController middleNameController = TextEditingController();
  var lastNameError = ''.obs;
  TextEditingController lastNameController = TextEditingController();
  var passwordError = ''.obs;
  var confirmPasswordError = ''.obs;
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;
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

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }

  // API call to submit form data
  Future<void> signUp() async {
    if (!_validateForm()) {
      _showSnackBar(
        'Error',
        'Please fix the form errors before submitting.',
        Colors.red,
      );
      return;
    }

    final email = emailController.text.trim();
    final phone = phoneController.text.trim();
    final nationalId = nationalIdController.text.trim();
    final fullName = [
      firstNameController.text.trim(),
      middleNameController.text.trim(),
      lastNameController.text.trim(),
    ].where((name) => name.isNotEmpty).join(' ');

    isLoading.value = true;
    try {
      final response = await _dio.post(
        '/auth/customer/register',
        data: {
          'full_name': fullName,
          'password': passwordController.text.trim(),
          if (email.isNotEmpty) 'email': email,
          if (phone.isNotEmpty) 'phone': phone,
          if (nationalId.isNotEmpty) 'national_id': nationalId,
        },
      );

      // Log the full response for debugging
      print('Response Status Code: ${response.statusCode}');
      print('Response Data: ${jsonEncode(response.data)}');
      print('Response Headers: ${response.headers}');

      // Check if response.data is a Map and handle accordingly
      final responseBody = response.data is Map ? response.data as Map<String, dynamic> : null;

      if (response.statusCode == 201 || response.statusCode == 200) {
        print('Showing success snackbar'); // Debug
        _showSnackBar(
          'Success',
          'Account created successfully.',
          Colors.green,
        );
        // Delay navigation to ensure snackbar is visible
        await Future.delayed(const Duration(seconds: 3));
        Get.offAllNamed('/login'); // Adjust the route as needed
      } else if (response.statusCode == 301) {
        final redirectUrl = response.headers['location']?.first;
        print('Redirect URL: $redirectUrl');
        print('Showing redirect snackbar'); // Debug
        _showSnackBar(
          'Error',
          'The server redirected the request to $redirectUrl. Please contact support.',
          Colors.red,
        );
      } else {
        final errorMessage = responseBody != null && responseBody.containsKey('message')
            ? _formatMessage(responseBody['message'])
            : 'Signup failed. Please try again.';
        print('Showing error snackbar: $errorMessage'); // Debug
        _showSnackBar('Error', errorMessage, Colors.red);
      }
    } on DioException catch (e) {
      // Log the error for debugging
      print('DioException: ${e.message}');
      print('DioException Response Data: ${jsonEncode(e.response?.data)}');
      print('DioException Response Headers: ${e.response?.headers}');

      // Safely extract error message
      String errorMessage = 'Something went wrong. Please try again.';
      if (e.response?.statusCode == 301) {
        final redirectUrl = e.response?.headers['location']?.first;
        print('Redirect URL: $redirectUrl');
        print('Showing redirect error snackbar'); // Debug
        errorMessage = 'The server redirected the request to $redirectUrl. Please contact support.';
      } else if (e.response?.data != null) {
        final errorData = e.response!.data is Map ? e.response!.data as Map<String, dynamic> : null;
        errorMessage = errorData != null && errorData.containsKey('message')
            ? _formatMessage(errorData['message'])
            : 'Failed to connect to the server.';
        print('Showing Dio error snackbar: $errorMessage'); // Debug
      }
      _showSnackBar('Error', errorMessage, Colors.red);
    } catch (e) {
      // Log unexpected errors
      print('Unexpected Error: $e');
      print('Showing unexpected error snackbar'); // Debug
      _showSnackBar('Error', 'An unexpected error occurred.', Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  // The API returns validation errors as a list of messages
  String _formatMessage(dynamic message) =>
      message is List ? message.join('\n') : message.toString();

  // Email and phone are each optional, but at least one is required
  bool validateContact() {
    final email = emailController.text.trim();
    final phone = phoneController.text.trim();

    emailError.value = email.isNotEmpty && !GetUtils.isEmail(email)
        ? 'Invalid email address'
        : '';
    phoneError.value = phone.isNotEmpty && !isEthiopianPhoneNumber(phone)
        ? 'Enter a valid Ethiopian phone number'
        : '';
    if (email.isEmpty && phone.isEmpty) {
      emailError.value = 'Enter an email or a phone number';
    }

    return emailError.value.isEmpty && phoneError.value.isEmpty;
  }

  bool _validateForm() {
    bool hasErrors = false;

    // First Name Validation
    if (firstNameController.text.trim().isEmpty) {
      firstNameError.value = 'First Name is required';
      hasErrors = true;
    } else {
      firstNameError.value = '';
    }

    // Middle Name is optional, no validation required
    middleNameError.value = '';

    // Last Name Validation
    if (lastNameController.text.trim().isEmpty) {
      lastNameError.value = 'Last Name is required';
      hasErrors = true;
    } else {
      lastNameError.value = '';
    }

    // Email / Phone Validation
    if (!validateContact()) {
      hasErrors = true;
    }

    // Password Validation
    final passwordRegex = RegExp(r'^(?=.*[A-Z])(?=.*[0-9])(?=.*[!@#\$%^&*\(\)_+\-=\[\]{};:\",<>\.\?/`~|]).{8,}$');
    if (passwordController.text.isEmpty || !passwordRegex.hasMatch(passwordController.text)) {
      passwordError.value = 'Password must contain at least 8 characters, one uppercase letter, one number, and one special character';
      hasErrors = true;
    } else {
      passwordError.value = '';
    }

    // Confirm Password Validation
    if (confirmPasswordController.text != passwordController.text) {
      confirmPasswordError.value = 'Passwords do not match';
      hasErrors = true;
    } else {
      confirmPasswordError.value = '';
    }

    return !hasErrors;
  }

  void _showSnackBar(String title, String message, Color backgroundColor) {
    print('Attempting to show snackbar: $title - $message'); // Debug
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: backgroundColor,
      colorText: Colors.white,
      duration: const Duration(seconds: 4), // Increased duration
      margin: const EdgeInsets.all(16), // Add margin for better visibility
      borderRadius: 8, // Rounded corners
      isDismissible: true, // Allow user to dismiss
      animationDuration: const Duration(milliseconds: 300), // Smooth animation
    );
  }

  @override
  void onClose() {
    firstNameController.dispose();
    middleNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    nationalIdController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  void showHelpToast() {
    print('Showing help snackbar'); // Debug
    Get.snackbar(
      'Signup Help',
      'Enter your first name, last name, password, and an email or phone number to create an account. Middle name and national ID are optional.',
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
}