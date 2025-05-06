import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeedbackController extends GetxController {
  var referenceNumber = ''.obs;
  var caseNumber = ''.obs;
  var complainantName = ''.obs;
  var serviceDepartment = ''.obs;
  var branchInstitution = ''.obs;
  var complaintDescription = ''.obs;
  var appendix = ''.obs;
  var satisfactionLevel = 0.obs;
  var isCaseClosed = false.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
  }

  bool validateReferenceNumber() {
    if (referenceNumber.value.isEmpty) {
      Get.snackbar('Error', 'Please enter a reference number',
          snackPosition: SnackPosition.TOP, backgroundColor: Colors.red);
      return false;
    }
    print('Reference Number Validated: ${referenceNumber.value}');
    // Simulate case status (e.g., closed for demo)
    isCaseClosed.value = true; // Set to true to enable rating for demo
    return true;
  }

  bool validateCaseNumber() {
    if (caseNumber.value.isEmpty) {
      Get.snackbar('Error', 'Please enter a case number',
          snackPosition: SnackPosition.TOP, backgroundColor: Colors.red);
      return false;
    }
    print('Case Number Validated: ${caseNumber.value}');
    return true;
  }

  void submitComplaint() {
    if (complainantName.value.isEmpty ||
        serviceDepartment.value.isEmpty ||
        branchInstitution.value.isEmpty ||
        complaintDescription.value.isEmpty) {
      Get.snackbar('Error', 'Please fill in all required fields',
          snackPosition: SnackPosition.TOP, backgroundColor: Colors.red);
    } else {
      // Handle submission logic here (e.g., API call)
      print('Complaint Submitted:');
      print('Complainant Name: ${complainantName.value}');
      print('Service Department: ${serviceDepartment.value}');
      print('Branch/Institution: ${branchInstitution.value}');
      print('Description: ${complaintDescription.value}');
      print('Appendix: ${appendix.value}');
      Get.back(); // Close the sheet
      Get.snackbar('Success', 'Complaint submitted successfully',
          snackPosition: SnackPosition.TOP, backgroundColor: Colors.green);
    }
  }

  void setSatisfactionLevel(int level) {
    satisfactionLevel.value = level;
    print('Satisfaction Level Set: $level');
  }

  void clearFields() {
    referenceNumber.value = '';
    caseNumber.value = '';
    complainantName.value = '';
    serviceDepartment.value = '';
    branchInstitution.value = '';
    complaintDescription.value = '';
    appendix.value = '';
    satisfactionLevel.value = 0;
    isCaseClosed.value = false;
  }
}