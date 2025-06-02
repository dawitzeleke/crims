import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';

class FeedbackController extends GetxController {
  var caseNumber = ''.obs;
  var complaintDescription = ''.obs;
  var attachmentFile = Rxn<File>(); // File picker
  var courtCaseFiled = ''.obs; // Text field
  var selectedLevel1 = ''.obs;
  var selectedLevel2 = ''.obs;
  var selectedSubLevel = ''.obs;

  // Sample static existing case
  final existingCases = [
    {
      'caseNumber': 'CS/456/2025',
      'description': 'Sample complaint about delayed case processing',
      'attachment': 'doc_456.pdf',
      'courtCaseFiled': 'Court Case #12345',
    }
  ].obs;

  // Dropdown structure
  final Map<String, List<String>> dropdownStructure = {
    'DireDawa MoJ Branch': ['Diredawa Police Commission', 'DireDawa Police Station'],
    'Ethiopian Federal Police': [],
    'Addis Ababa Police Commission': ['Police Station 1', 'Police Station N'],
    'MoJ One Branch': ['Police Station N', 'Sub City Police Department'],
    'MoJ N Branch': ['Police Station 1', 'Police Station N'],
  };

  // Sub-level structure with unique values
  final Map<String, List<String>> subLevelStructure = {
    'Sub City Police Department': ['Police Station 1', 'Police Station 2', 'Police Station N'],
  };

  bool validateCaseNumber() {
    if (caseNumber.value.isEmpty) {
      Get.snackbar('Error', 'Please enter a case number',
          snackPosition: SnackPosition.TOP, backgroundColor: Colors.red);
      return false;
    }
    return true;
  }

  bool validateComplaintForm() {
    if (complaintDescription.value.isEmpty || selectedLevel1.value.isEmpty) {
      Get.snackbar('Error', 'Please fill in the description and select a category',
          snackPosition: SnackPosition.TOP, backgroundColor: Colors.red);
      return false;
    }
    return true;
  }

  Future<void> pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'jpg', 'png'],
    );
    if (result != null && result.files.single.path != null) {
      attachmentFile.value = File(result.files.single.path!);
      Get.snackbar('Success', 'File selected: ${result.files.single.name}',
          snackPosition: SnackPosition.TOP, backgroundColor: Colors.green);
    }
  }

  void submitComplaint() {
    if (validateComplaintForm()) {
      print('Complaint Submitted:');
      print('Level 1: ${selectedLevel1.value}');
      print('Level 2: ${selectedLevel2.value}');
      print('Sub-Level: ${selectedSubLevel.value}');
      print('Description: ${complaintDescription.value}');
      print('Attachment: ${attachmentFile.value?.path ?? 'None'}');
      print('Court Case Filed: ${courtCaseFiled.value}');
      Get.back();
      Get.snackbar('Success', 'Complaint submitted successfully',
          snackPosition: SnackPosition.TOP, backgroundColor: Colors.green);
    }
  }

  void clearFields() {
    caseNumber.value = '';
    complaintDescription.value = '';
    attachmentFile.value = null;
    courtCaseFiled.value = '';
    selectedLevel1.value = '';
    selectedLevel2.value = '';
    selectedSubLevel.value = '';
  }
}