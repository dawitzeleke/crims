import 'dart:convert';
import 'package:crimes_v1/app/modules/Otpsignup/views/otpsignup_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';

import '../../../utils/constants/config.dart';

class SignupController extends GetxController {
  var emailError = ''.obs;
  TextEditingController emailController = TextEditingController();
  var phoneError = ''.obs;
  TextEditingController phoneController = TextEditingController();
  final fullNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();

  var firstNameError = ''.obs;
  var lastNameError = ''.obs;
  var passwordError = ''.obs;
  var confirmPasswordError = ''.obs;
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;
  var isLoading = false.obs; // Loading state

  final Dio _dio = Dio(BaseOptions(
    baseUrl: Config.baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {'Content-Type': 'application/json'},
  ));

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }

  // API call to submit form data
  Future<void> signUp() async {
    if (!_validateForm()) return;

    isLoading.value = true;
    try {
      final response = await _dio.post(
        '/api/customer-accounts',
        data: {
          'first_name': fullNameController.text.trim(),
          'last_name': lastNameController.text.trim(),
          'email': emailController.text.trim(),
          'phone_number': phoneController.text.trim(),
          'password': passwordController.text.trim(),
          'confirm_password': confirmPasswordController.text.trim(),
        },
      );

      final responseBody = response.data;
      print('Response: $responseBody');

      if (response.statusCode == 201 && responseBody['message'] == 'Customer account created successfully.') {
        _showSnackBar('Success', 'Account created successfully. Redirecting to OTP...', Colors.green);
        Get.to(() => OtpsignupView(), arguments: {"phone_number": phoneController.text.trim()});
      } else {
        _showSnackBar('Error', responseBody['message'] ?? 'Signup failed. Please try again.', Colors.red);
      }
    } on DioException catch (e) {
      final errorMessage = e.response?.data?['message'] ?? 'Something went wrong. Please try again.';
      _showSnackBar('Error', errorMessage, Colors.red);
    } catch (e) {
      _showSnackBar('Error', 'An unexpected error occurred.', Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  bool _validateForm() {
    bool hasErrors = false;

    if (fullNameController.text.trim().isEmpty) {
      firstNameError.value = 'First Name is required';
      hasErrors = true;
    } else {
      firstNameError.value = '';
    }

    if (lastNameController.text.trim().isEmpty) {
      lastNameError.value = 'Last Name is required';
      hasErrors = true;
    } else {
      lastNameError.value = '';
    }

    if (emailController.text.isEmpty || !GetUtils.isEmail(emailController.text)) {
      emailError.value = 'Invalid email address';
      hasErrors = true;
    } else {
      emailError.value = '';
    }

    final phoneRegex = RegExp(r'^(?:\+251|251|0)(9\d{8})$');
    if (phoneController.text.isEmpty || !phoneRegex.hasMatch(phoneController.text)) {
      phoneError.value = 'Invalid phone number';
      hasErrors = true;
    } else {
      phoneError.value = '';
    }

    final passwordRegex = RegExp(r'^(?=.*[A-Z])(?=.*[0-9])(?=.*[!@#\$%^&*\(\)_+\-=\[\]{};:\",<>\.\?/`~|]).{8,}$');
    if (passwordController.text.isEmpty || !passwordRegex.hasMatch(passwordController.text)) {
      passwordError.value = 'Password must contain at least 8 characters, one uppercase letter, one number, and one special character';
      hasErrors = true;
    } else {
      passwordError.value = '';
    }

    if (confirmPasswordController.text != passwordController.text) {
      confirmPasswordError.value = 'Passwords do not match';
      hasErrors = true;
    } else {
      confirmPasswordError.value = '';
    }

    return !hasErrors;
  }

  void _showSnackBar(String title, String message, Color backgroundColor) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: backgroundColor,
      colorText: Colors.white,
    );
  }

  @override
  void onClose() {
    fullNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  void showHelpToast() {
    Get.snackbar(
      'Signup Help',
      'Enter a valid phone number, full name, and password to create an account.',
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 3),
      backgroundColor: Colors.grey[800],
      colorText: Colors.white,
    );
  }
}
