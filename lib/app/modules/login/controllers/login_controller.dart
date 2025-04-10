// import 'dart:io';
// import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../../../routes/app_pages.dart';
// import '../../../utils/constants/config.dart';
// import '../../home/controllers/home_controller.dart';
// import '../../home/views/home_view.dart';
//
// class LoginController extends GetxController {
//   var isPasswordHidden = true.obs;
//   final phoneController = TextEditingController();
//   final passwordController = TextEditingController();
//   var showPasswordField = false.obs; // Track whether the password field is shown
//   var isPhoneValid = true.obs; // Track phone validation status
//   var isPhoneEmpty = false.obs; // Track if phone number is empty
//   var isLoading = false.obs; // Track loading state
//
//
//   final Dio _dio = Dio();
//
//
//   void togglePasswordVisibility() {
//     isPasswordHidden.value = !isPasswordHidden.value;
//   }
//
//   // Validate phone number for Ethiopian format
//   void validatePhoneNumber() {
//     final phone = phoneController.text;
//
//     // Check if phone number is empty
//     if (phone.isEmpty) {
//       isPhoneEmpty.value = true;
//       isPhoneValid.value = false;
//     } else {
//       // Regular expression for validating Ethiopian phone numbers
//       final phoneRegex = RegExp(r'^(?:\+251|0)?9\d{8}$'); // Matches +2519 or 0912345678 format
//       isPhoneValid.value = phoneRegex.hasMatch(phone);
//       isPhoneEmpty.value = false;
//     }
//   }
//
//   Future<void> login() async {
//     final phone = phoneController.text.trim();
//     final password = passwordController.text.trim();
//
//     if (phone.isEmpty || password.isEmpty) {
//       _showSnackBar('Error', 'Please enter both phone number and password.', ContentType.failure);
//       return;
//     }
//
//     try {
//       isLoading.value = true;
//
//       // Make the API request to the provided endpoint
//       final response = await _dio.post(
//         '${Config.baseUrl}/api/customer-accounts/login', // Update API endpoint
//         data: {
//           'phone_number': phone, // Use 'phone_number' as per the new API
//           'password': password,
//         },
//       );
//
//       final data = response.data;
//       final token = data['token'];
//       final customer = data['customer'];
//
//       if (token != null && customer != null) {
//         // Store the token and customer details in SharedPreferences
//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString('token', token);
//         await prefs.setString('customer_id', customer['customer_id']);
//         await prefs.setString('full_name', customer['full_name']);
//         await prefs.setString('phone_number', customer['phone_number']);
//
//         _showSnackBar('Success', 'Login successful!', ContentType.success);
//
//         // Navigate to the home page
//         Get.offAllNamed(Routes.HOME);
//       } else {
//         _showSnackBar('Error', 'Invalid credentials or incomplete data received.', ContentType.failure);
//       }
//     } on DioException catch (e) {
//       final errorMessage = e.response?.data['message'] ?? 'Login failed. Please try again.';
//       _showSnackBar('Error', errorMessage, ContentType.failure);
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//
//
//   void _showSnackBar(String title, String message, ContentType type) {
//     final snackBar = SnackBar(
//       /// Set properties for best effect
//       elevation: 0,
//       behavior: SnackBarBehavior.floating,
//       backgroundColor: Colors.transparent,
//       //margin: const EdgeInsets.only(top: 50, left: 16, right: 16), // Moves snackbar to the top
//       content: AwesomeSnackbarContent(
//         title: title,
//         message: message,
//
//         /// Change contentType for different variants
//         contentType: type,
//
//         /// Customize the text style for title and message
//         titleTextStyle: TextStyle(
//           fontSize: 14, // Set the font size for title (smaller)
//           fontWeight: FontWeight.bold, // Optional: Adjust weight for title
//           color: Colors.white, // Title color (can be changed)
//         ),
//         messageTextStyle: TextStyle(
//           fontSize: 12, // Set the font size for the message (smaller)
//           color: Colors.white, // Message color (can be changed)
//         ),
//       ),
//     );
//
//     ScaffoldMessenger.of(Get.context!)
//       ..hideCurrentSnackBar()
//       ..showSnackBar(snackBar);
//   }
//
//
//
//   // Check if a valid token exists in SharedPreferences
//   Future<void> checkLoginStatus() async {
//     final prefs = await SharedPreferences.getInstance();
//     final token = prefs.getString('token');
//
//     if (token != null) {
//       // Navigate directly to home if token exists
//       Get.offAllNamed(Routes.HOME);
//     }
//   }
//
//   void testinside() {
//     Get.put(HomeController()); // Register HomeController before navigation
//     Get.to(HomeView());
//   }
//
//
//
//   void showHelpToast() {
//     Get.snackbar(
//       'Login Help',
//       'To log in, enter your phone number and password. If you forgot your password, use the "Forget Password" option.',
//       snackPosition: SnackPosition.TOP,
//       duration: Duration(seconds: 3),
//       backgroundColor: Colors.grey[800],
//       colorText: Colors.white,
//     );
//   }
//
//   @override
//   void onInit() {
//     super.onInit();
//     //checkLoginStatus();
//   }
//
//
//   @override
//   void onClose() {
//     phoneController.dispose();
//     passwordController.dispose();
//     super.onClose();
//   }
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  var isPasswordHidden = true.obs;
  var isLoading = false.obs;
  var isPhoneValid = true.obs;

  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  final Map<String, Map<String, String>> roleCredentials = {
    'director': {
      'phone': '0912345678',
      'password': 'Director@123',
      'route': Routes.BOTTOM_NAV_HOME,
    },
  };

  // Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  // Validate Ethiopian phone number format
  void validatePhoneNumber() {
    final phone = phoneController.text.trim();
    isPhoneValid.value = RegExp(r'^(?:\+251|0)?9\d{8}$').hasMatch(phone);
  }

  // Login method with static credentials
  Future<void> login() async {
    final phone = phoneController.text.trim();
    final password = passwordController.text.trim();

    // Check if fields are empty
    if (phone.isEmpty || password.isEmpty) {
      _showSnackBar('Error', 'Please enter both phone number and password.', ContentType.failure);
      return;
    }

    // Validate phone number format
    validatePhoneNumber();
    if (!isPhoneValid.value) {
      _showSnackBar('Error', 'Please enter a valid Ethiopian phone number.', ContentType.failure);
      return;
    }

    isLoading.value = true;

    try {
      bool authenticated = false;
      String? route;

      for (var role in roleCredentials.keys) {
        if (phone == roleCredentials[role]!['phone'] &&
            password == roleCredentials[role]!['password']) {
          authenticated = true;
          route = roleCredentials[role]!['route'];
          break;
        }
      }

      if (authenticated && route != null) {
        _showSnackBar('Success', 'Login successful!', ContentType.success);
        Get.offAllNamed(route);
      } else {
        _showSnackBar('Error', 'Invalid phone number or password', ContentType.failure);
      }
    } catch (e) {
      _showSnackBar('Error', 'An error occurred. Please try again.', ContentType.failure);
    } finally {
      isLoading.value = false;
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

  // Test method
  void testinside() {
    Get.toNamed(Routes.BOTTOM_NAV_HOME);
  }

  @override
  void onClose() {
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
