import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../routes/app_pages.dart';

class ProfileController extends GetxController {
  var isLoading = false.obs;
  var userData = Rxn<Map<String, dynamic>>(); // Stores user data from API
  var fullName = ''.obs;
  var email = ''.obs;

  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://user-crims.aii.et',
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
    fetchUserData();
  }

  // Fetch user data from API
  Future<void> fetchUserData() async {
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final accessToken = prefs.getString('access_token');

      if (accessToken == null || accessToken.isEmpty) {
        print('No access token found');
        showSnackBar('Error', 'Please log in again.', Colors.red);
        Get.offAllNamed(Routes.LOGIN);
        return;
      }

      final response = await _dio.get(
        '/api/user/me',
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );

      print('Response Status Code: ${response.statusCode}');
      print('Response Data: ${jsonEncode(response.data)}');

      if (response.statusCode == 200) {
        final responseBody = response.data is Map ? response.data as Map<String, dynamic> : null;
        if (responseBody != null) {
          userData.value = responseBody;
          fullName.value =
              '${responseBody['firstName'] ?? ''} ${responseBody['lastName'] ?? ''}'.trim();
          email.value = responseBody['email'] ?? '';

          // Save user data to SharedPreferences for offline access
          await prefs.setString('full_name', fullName.value);
          await prefs.setString('email', email.value);
        } else {
          showSnackBar('Error', 'Invalid user data received.', Colors.red);
        }
      } else {
        showSnackBar('Error', 'Failed to fetch user data.', Colors.red);
      }
    } on DioException catch (e) {
      print('DioException: ${e.message}');
      print('DioException Response Data: ${jsonEncode(e.response?.data)}');
      String errorMessage = 'Failed to fetch user data.';
      if (e.response?.statusCode == 401) {
        errorMessage = 'Session expired. Please log in again.';
        Get.offAllNamed(Routes.LOGIN);
      }
      showSnackBar('Error', errorMessage, Colors.red);
    } catch (e) {
      print('Unexpected Error: $e');
      showSnackBar('Error', 'An unexpected error occurred.', Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  // Update profile (firstName, lastName, email)
  Future<void> updateProfile(String firstName, String lastName, String email) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final accessToken = prefs.getString('access_token');

      if (accessToken == null || accessToken.isEmpty) {
        showSnackBar('Error', 'Please log in again.', Colors.red);
        Get.offAllNamed(Routes.LOGIN);
        return;
      }

      isLoading.value = true;
      final response = await _dio.put(
        '/api/user/me', // Assuming this endpoint supports updating user data
        data: {
          'firstName': firstName,
          'lastName': lastName,
          'email': email,
        },
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );

      if (response.statusCode == 200) {
        await fetchUserData(); // Refresh user data
        showSnackBar('Success', 'Profile updated successfully.', Colors.green);
      } else {
        showSnackBar('Error', 'Failed to update profile.', Colors.red);
      }
    } on DioException catch (e) {
      String errorMessage = 'Failed to update profile.';
      if (e.response?.statusCode == 401) {
        errorMessage = 'Session expired. Please log in again.';
        Get.offAllNamed(Routes.LOGIN);
      }
      showSnackBar('Error', errorMessage, Colors.red);
    } catch (e) {
      showSnackBar('Error', 'An unexpected error occurred.', Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  // Logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    await prefs.remove('refresh_token');
    await prefs.remove('full_name');
    await prefs.remove('email');
    Get.offAllNamed(Routes.LOGIN);
    showSnackBar('Success', 'Logged out successfully.', Colors.green);
  }

  void showSnackBar(String title, String message, Color backgroundColor) {
    print('Attempting to show snackbar: $title - $message');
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
}