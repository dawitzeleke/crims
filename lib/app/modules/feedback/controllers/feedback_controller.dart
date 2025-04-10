import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeedbackController extends GetxController {
  var referenceNumber = ''.obs;
  var caseNumber = ''.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void submitReferenceNumber() {
    if (referenceNumber.value.isEmpty) {
      Get.snackbar('Error', 'Please enter a reference number',
          snackPosition: SnackPosition.TOP, backgroundColor: Colors.red);
    } else {
      // Handle submission logic here (e.g., API call)
      print('Reference Number Submitted: ${referenceNumber.value}');
      Get.back(); // Close the sheet
    }
  }

  void submitCaseNumber() {
    if (caseNumber.value.isEmpty) {
      Get.snackbar('Error', 'Please enter a case number',
          snackPosition: SnackPosition.TOP, backgroundColor: Colors.red);
    } else {
      // Handle submission logic here (e.g., API call)
      print('Case Number Submitted: ${caseNumber.value}');
      Get.back(); // Close the sheet
    }
  }

  void clearFields() {
    referenceNumber.value = '';
    caseNumber.value = '';
  }
}