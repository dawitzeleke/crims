import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgetController extends GetxController {
  var showOtpField = false.obs;
  final phoneController = TextEditingController();
  final otpControllers = List.generate(6, (_) => TextEditingController());
  final otpFocusNodes = List.generate(6, (_) => FocusNode());
  var buttonText = 'Next'.obs;

  void onNext() {
    if (!showOtpField.value) {
      final phone = phoneController.text;
      if (!RegExp(r'^\+251[0-9]{9}$').hasMatch(phone)) {
        Get.snackbar('Error', 'Enter a valid phone number starting with +251 and followed by 9 digits.');
        return;
      }
      showOtpField.value = true;
      buttonText.value = 'Submit';
    } else {
      final otp = otpControllers.map((c) => c.text).join();
      print("Submitted OTP: $otp");
    }
  }

  void onOtpFieldChange(String value, int index) {
    if (value.length == 1 && index < otpControllers.length - 1) {
      otpFocusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      otpFocusNodes[index - 1].requestFocus();
    }
  }

  void showHelpToast() {
    Get.snackbar(
      'Forgot Password Help',
      'To reset your password, enter your phone number and follow the instructions.',
      snackPosition: SnackPosition.TOP,
      duration: Duration(seconds: 3),
      backgroundColor: Colors.grey[800],
      colorText: Colors.white,
    );
  }

  @override
  void onClose() {
    phoneController.dispose();
    otpControllers.forEach((controller) => controller.dispose());
    otpFocusNodes.forEach((node) => node.dispose());
    super.onClose();
  }
}

