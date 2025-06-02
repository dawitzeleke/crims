import 'package:crimes_v1/app/modules/feedback/controllers/feedback_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class FeedbackView extends GetView<FeedbackController> {
  const FeedbackView({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure single instance of FeedbackController
    Get.put(FeedbackController(), permanent: true);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.04,
          vertical: size.height * 0.15,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/logos/logo.png',
                    height: size.width * 0.5,
                    width: size.width * 0.5,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.gavel,
                      size: size.width * 0.2,
                      color: Colors.green[700],
                    ),
                  ),
                ],
              ),
            ),
            Text(
              'Choose an Option',
              style: TextStyle(
                fontSize: size.width * 0.045,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: size.height * 0.005),
            Text(
              'Select how you’d like to proceed with your complaint.',
              style: TextStyle(
                fontSize: size.width * 0.035,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: size.height * 0.0),
            Expanded(
              child: ListView(
                children: [
                  _buildComplaintCard(
                    context,
                    title: 'New Complaint',
                    description: 'File a new complaint.',
                    icon: Iconsax.note_add,
                    color: Colors.green[700]!,
                    onTap: () => _showDropdownSheet(context, isExisting: false),
                    size: size,
                  ),
                  SizedBox(height: size.height * 0.02),
                  _buildComplaintCard(
                    context,
                    title: 'Existing Complaint',
                    description: 'View or update an existing complaint.',
                    icon: Iconsax.document_text,
                    color: Colors.blue[800]!,
                    onTap: () => _showExistingComplaintSheet(context),
                    size: size,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComplaintCard(BuildContext context,
      {required String title,
        required String description,
        required IconData icon,
        required Color color,
        required VoidCallback onTap,
        required Size size}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(size.width * 0.03),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 3),
              spreadRadius: 0.5,
            ),
          ],
          border: Border.all(
            color: Colors.grey.withOpacity(0.08),
            width: 0.8,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(size.width * 0.025),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: size.width * 0.06,
                color: color,
              ),
            ),
            SizedBox(width: size.width * 0.03),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: size.width * 0.04,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[900],
                    ),
                  ),
                  SizedBox(height: size.height * 0.003),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: size.width * 0.032,
                      color: Colors.grey[600],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              Iconsax.arrow_right_3,
              size: size.width * 0.045,
              color: Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }

  void _showDropdownSheet(BuildContext context, {required bool isExisting}) {
    final controller = Get.find<FeedbackController>();
    if (!isExisting) controller.clearFields();
    final size = MediaQuery.of(context).size;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.of(context).pop(), // Close when tap outside
          child: Stack(
            children: [
              GestureDetector(
                onTap: () {}, // Prevents tap from propagating to outer GestureDetector
                child: DraggableScrollableSheet(
                  initialChildSize: 0.85,
                  minChildSize: 0.4,
                  maxChildSize: 0.95,
                  builder: (BuildContext context, ScrollController scrollController) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 12,
                            offset: const Offset(0, -2),
                          ),
                        ],
                      ),
                      child: SingleChildScrollView(
                        controller: scrollController,
                        child: Padding(
                          padding: EdgeInsets.all(size.width * 0.04),
                          child: Obx(() {
                            if (controller.selectedLevel1.value.isEmpty) {
                              return _buildLevel1Dropdown(context, isExisting, size);
                            } else if (controller.selectedLevel2.value.isEmpty &&
                                (controller.dropdownStructure[controller.selectedLevel1.value]?.isNotEmpty ?? false)) {
                              return _buildLevel2Dropdown(context, isExisting, size);
                            } else if (controller.selectedSubLevel.value.isEmpty &&
                                controller.selectedLevel2.value == 'Sub City Police Department') {
                              return _buildSubLevelDropdown(context, isExisting, size);
                            } else {
                              return _buildComplaintForm(context, isExisting, size);
                            }
                          }),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLevel1Dropdown(BuildContext context, bool isExisting, Size size) {
    final controller = Get.find<FeedbackController>();
    final level1Items = controller.dropdownStructure.keys.toSet().toList(); // Ensure unique items

    // Debug print to inspect items and selected value
    print('Level1 Items: $level1Items');
    print('Selected Level1: ${controller.selectedLevel1.value}');

    // Ensure selectedLevel1 is valid
    if (controller.selectedLevel1.value.isNotEmpty &&
        !level1Items.contains(controller.selectedLevel1.value)) {
      controller.selectedLevel1.value = ''; // Reset to empty if invalid
      print('Reset selectedLevel1 to empty due to invalid value');
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Container(
            width: size.width * 0.1,
            height: 4,
            margin: EdgeInsets.only(top: size.height * 0.015),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
        SizedBox(height: size.height * 0.02),
        Text(
          isExisting ? 'Update Complaint' : 'New Complaint',
          style: TextStyle(
            fontSize: size.width * 0.05,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: size.height * 0.01),
        Text(
          'Select a main category to proceed.',
          style: TextStyle(
            fontSize: size.width * 0.035,
            color: Colors.grey,
          ),
        ),
        SizedBox(height: size.height * 0.025),
        DropdownButtonFormField<String>(
          key: ValueKey('level1_dropdown_${level1Items.hashCode}'), // Unique key to force rebuild
          decoration: InputDecoration(
            labelText: 'Main Category',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                  color: isExisting ? Colors.blue[800]! : Colors.green[700]!,
                  width: 2),
            ),
            filled: true,
            fillColor: Colors.grey[50],
          ),
          value: controller.selectedLevel1.value.isEmpty ||
              !level1Items.contains(controller.selectedLevel1.value)
              ? null
              : controller.selectedLevel1.value,
          hint: const Text('Select Main Category'),
          items: level1Items.map((String value) {
            print('Creating DropdownMenuItem for: $value'); // Debug item creation
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              controller.selectedLevel1.value = value;
              controller.selectedLevel2.value = ''; // Reset Level 2
              controller.selectedSubLevel.value = ''; // Reset Sub-Level
              print('Selected Level1 updated to: $value');
            }
          },
        ),
        SizedBox(height: size.height * 0.025),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              if (controller.selectedLevel1.value.isNotEmpty) {
                // No need to refresh; Obx will handle the rebuild
              } else {
                Get.snackbar('Error', 'Please select a main category',
                    snackPosition: SnackPosition.TOP, backgroundColor: Colors.red);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isExisting ? Colors.blue[800] : Colors.green[700],
              padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
            ),
            child: Text(
              'Next',
              style: TextStyle(
                fontSize: size.width * 0.04,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLevel2Dropdown(BuildContext context, bool isExisting, Size size) {
    final controller = Get.find<FeedbackController>();
    final level2Items = controller.dropdownStructure[controller.selectedLevel1.value]?.toSet().toList() ?? [];

    // Debug print to inspect items
    print('Level2 Items: $level2Items');
    print('Selected Level2: ${controller.selectedLevel2.value}');

    // Ensure selectedLevel2 is valid
    if (controller.selectedLevel2.value.isNotEmpty &&
        !level2Items.contains(controller.selectedLevel2.value)) {
      controller.selectedLevel2.value = ''; // Reset to empty if invalid
      print('Reset selectedLevel2 to empty due to invalid value');
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Container(
            width: size.width * 0.1,
            height: 4,
            margin: EdgeInsets.only(top: size.height * 0.015),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
        SizedBox(height: size.height * 0.02),
        Text(
          isExisting ? 'Update Complaint' : 'New Complaint',
          style: TextStyle(
            fontSize: size.width * 0.05,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: size.height * 0.01),
        Text(
          'Selected: ${controller.selectedLevel1.value}',
          style: TextStyle(
            fontSize: size.width * 0.035,
            color: Colors.grey,
          ),
        ),
        SizedBox(height: size.height * 0.025),
        DropdownButtonFormField<String>(
          key: ValueKey('level2_dropdown_${level2Items.hashCode}'), // Unique key to force rebuild
          decoration: InputDecoration(
            labelText: 'Branch/Station',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                  color: isExisting ? Colors.blue[800]! : Colors.green[700]!,
                  width: 2),
            ),
            filled: true,
            fillColor: Colors.grey[50],
          ),
          value: controller.selectedLevel2.value.isEmpty ||
              !level2Items.contains(controller.selectedLevel2.value)
              ? null
              : controller.selectedLevel2.value,
          hint: const Text('Select Branch/Station'),
          items: level2Items.map((String value) {
            print('Creating DropdownMenuItem for: $value'); // Debug item creation
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              controller.selectedLevel2.value = value;
              controller.selectedSubLevel.value = ''; // Reset Sub-Level
              print('Selected Level2 updated to: $value');
            }
          },
        ),
        SizedBox(height: size.height * 0.025),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  controller.selectedLevel1.value = '';
                  controller.selectedLevel2.value = '';
                  controller.selectedSubLevel.value = '';
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[400],
                  padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: Text(
                  'Back',
                  style: TextStyle(
                    fontSize: size.width * 0.04,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(width: size.width * 0.02),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  if (controller.selectedLevel2.value.isNotEmpty) {
                    // No need to refresh; Obx will handle the rebuild
                  } else {
                    Get.snackbar('Error', 'Please select a branch/station',
                        snackPosition: SnackPosition.TOP, backgroundColor: Colors.red);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isExisting ? Colors.blue[800] : Colors.green[700],
                  padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: Text(
                  'Next',
                  style: TextStyle(
                    fontSize: size.width * 0.04,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSubLevelDropdown(BuildContext context, bool isExisting, Size size) {
    final controller = Get.find<FeedbackController>();
    final subLevelItems = controller.subLevelStructure[controller.selectedLevel2.value]?.toSet().toList() ?? [];

    // Debug print to inspect items
    print('SubLevel Items: $subLevelItems');
    print('Selected SubLevel: ${controller.selectedSubLevel.value}');

    // Ensure selectedSubLevel is valid
    if (controller.selectedSubLevel.value.isNotEmpty &&
        !subLevelItems.contains(controller.selectedSubLevel.value)) {
      controller.selectedSubLevel.value = ''; // Reset to empty if invalid
      print('Reset selectedSubLevel to empty due to invalid value');
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Container(
            width: size.width * 0.1,
            height: 4,
            margin: EdgeInsets.only(top: size.height * 0.015),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
        SizedBox(height: size.height * 0.02),
        Text(
          isExisting ? 'Update Complaint' : 'New Complaint',
          style: TextStyle(
            fontSize: size.width * 0.05,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: size.height * 0.01),
        Text(
          'Selected: ${controller.selectedLevel1.value} > ${controller.selectedLevel2.value}',
          style: TextStyle(
            fontSize: size.width * 0.035,
            color: Colors.grey,
          ),
        ),
        SizedBox(height: size.height * 0.025),
        DropdownButtonFormField<String>(
          key: ValueKey('sublevel_dropdown_${subLevelItems.hashCode}'), // Unique key to force rebuild
          decoration: InputDecoration(
            labelText: 'Sub-Level',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                  color: isExisting ? Colors.blue[800]! : Colors.green[700]!,
                  width: 2),
            ),
            filled: true,
            fillColor: Colors.grey[50],
          ),
          value: controller.selectedSubLevel.value.isEmpty ||
              !subLevelItems.contains(controller.selectedSubLevel.value)
              ? null
              : controller.selectedSubLevel.value,
          hint: const Text('Select Sub-Level'),
          items: subLevelItems.map((String value) {
            print('Creating DropdownMenuItem for: $value'); // Debug item creation
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              controller.selectedSubLevel.value = value;
              print('Selected SubLevel updated to: $value');
            }
          },
        ),
        SizedBox(height: size.height * 0.025),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  controller.selectedLevel2.value = '';
                  controller.selectedSubLevel.value = '';
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[400],
                  padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: Text(
                  'Back',
                  style: TextStyle(
                    fontSize: size.width * 0.04,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(width: size.width * 0.02),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  if (controller.selectedSubLevel.value.isNotEmpty) {
                    // No need to refresh; Obx will handle the rebuild
                  } else {
                    Get.snackbar('Error', 'Please select a sub-level',
                        snackPosition: SnackPosition.TOP, backgroundColor: Colors.red);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isExisting ? Colors.blue[800] : Colors.green[700],
                  padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: Text(
                  'Next',
                  style: TextStyle(
                    fontSize: size.width * 0.04,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildComplaintForm(BuildContext context, bool isExisting, Size size) {
    final controller = Get.find<FeedbackController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Container(
            width: size.width * 0.1,
            height: 4,
            margin: EdgeInsets.only(top: size.height * 0.015),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
        SizedBox(height: size.height * 0.02),
        Text(
          isExisting ? 'Update Complaint' : 'File Complaint',
          style: TextStyle(
            fontSize: size.width * 0.05,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: size.height * 0.01),
        Text(
          isExisting
              ? 'Update details for case ${controller.caseNumber.value}'
              : 'Fill in the details to file a new complaint.',
          style: TextStyle(
            fontSize: size.width * 0.035,
            color: Colors.grey,
          ),
        ),
        SizedBox(height: size.height * 0.025),
        TextField(
          onChanged: (value) => controller.complaintDescription.value = value,
          maxLines: 4,
          decoration: InputDecoration(
            labelText: 'Description of the Complaint',
            hintText: 'Describe your complaint in detail',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                  color: isExisting ? Colors.blue[800]! : Colors.green[700]!, width: 2),
            ),
            filled: true,
            fillColor: Colors.grey[50],
          ),
          controller: TextEditingController(text: controller.complaintDescription.value),
        ),
        SizedBox(height: size.height * 0.02),
        Obx(() => GestureDetector(
          onTap: controller.pickFile,
          child: Container(
            padding: EdgeInsets.all(size.width * 0.03),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.grey[300]!,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[50],
            ),
            child: Row(
              children: [
                Icon(
                  Iconsax.document_upload,
                  color: isExisting ? Colors.blue[800] : Colors.green[700],
                  size: size.width * 0.06,
                ),
                SizedBox(width: size.width * 0.02),
                Expanded(
                  child: Text(
                    controller.attachmentFile.value == null
                        ? 'Select a file (PDF, DOC, JPG, PNG)'
                        : controller.attachmentFile.value!.path.split('/').last,
                    style: TextStyle(
                      fontSize: size.width * 0.035,
                      color: controller.attachmentFile.value == null
                          ? Colors.grey[600]
                          : Colors.black87,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        )),
        SizedBox(height: size.height * 0.02),
        TextField(
          onChanged: (value) => controller.courtCaseFiled.value = value,
          decoration: InputDecoration(
            labelText: 'Court Case Filed',
            hintText: 'e.g., Court Case #12345',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                  color: isExisting ? Colors.blue[800]! : Colors.green[700]!, width: 2),
            ),
            filled: true,
            fillColor: Colors.grey[50],
          ),
          controller: TextEditingController(text: controller.courtCaseFiled.value),
        ),
        SizedBox(height: size.height * 0.025),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  if (controller.selectedSubLevel.value.isNotEmpty) {
                    controller.selectedSubLevel.value = '';
                  } else if (controller.selectedLevel2.value.isNotEmpty) {
                    controller.selectedLevel2.value = '';
                  } else {
                    controller.selectedLevel1.value = '';
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[400],
                  padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: Text(
                  'Back',
                  style: TextStyle(
                    fontSize: size.width * 0.04,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(width: size.width * 0.02),
            Expanded(
              child: ElevatedButton(
                onPressed: controller.submitComplaint,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isExisting ? Colors.blue[800] : Colors.green[700],
                  padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: Text(
                  isExisting ? 'Update' : 'Submit',
                  style: TextStyle(
                    fontSize: size.width * 0.04,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _showExistingComplaintSheet(BuildContext context) {
    final controller = Get.find<FeedbackController>();
    controller.clearFields();
    final size = MediaQuery.of(context).size;

    // Add one more static case to the controller's existing cases
    controller.existingCases.add({
      'caseNumber': 'CS/789/2025',
      'description': 'Contract dispute with supplier over delayed delivery',
      'courtCaseFiled': 'Pending',
      'status': 'In Progress'
    });

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.of(context).pop(),
          child: Stack(
            children: [
              GestureDetector(
                onTap: () {},
                child: DraggableScrollableSheet(
                  initialChildSize: 0.90,
                  minChildSize: 0.4,
                  maxChildSize: 0.95,
                  builder: (BuildContext context, ScrollController scrollController) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 16,
                            offset: const Offset(0, -4),
                          ),
                        ],
                      ),
                      child: SingleChildScrollView(
                        controller: scrollController,
                        child: Padding(
                          padding: EdgeInsets.all(size.width * 0.05),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                child: Container(
                                  width: size.width * 0.12,
                                  height: 5,
                                  margin: EdgeInsets.only(top: size.height * 0.015),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                              ),
                              SizedBox(height: size.height * 0.025),
                              Text(
                                'Existing Complaints',
                                style: TextStyle(
                                  fontSize: size.width * 0.055,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black87,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              SizedBox(height: size.height * 0.015),
                              Text(
                                'Enter your case number or select an existing case below.',
                                style: TextStyle(
                                  fontSize: size.width * 0.038,
                                  color: Colors.grey[600],
                                  height: 1.4,
                                ),
                              ),
                              SizedBox(height: size.height * 0.03),
                              TextField(
                                onChanged: (value) => controller.caseNumber.value = value,
                                decoration: InputDecoration(
                                  labelText: 'Case Number',
                                  hintText: 'e.g., CS/456/2025',
                                  prefixIcon: Icon(Iconsax.document,
                                      color: Colors.blue[800], size: size.width * 0.06),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: Colors.grey[300]!),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: Colors.blue[800]!, width: 2),
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[50],
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: size.height * 0.02,
                                    horizontal: size.width * 0.04,
                                  ),
                                ),
                              ),
                              SizedBox(height: size.height * 0.03),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    if (controller.validateCaseNumber()) {
                                      Get.back();
                                      _showDropdownSheet(context, isExisting: true);
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue[800],
                                    padding: EdgeInsets.symmetric(vertical: size.height * 0.022),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    elevation: 3,
                                    shadowColor: Colors.blue[200],
                                  ),
                                  child: Text(
                                    'Submit',
                                    style: TextStyle(
                                      fontSize: size.width * 0.045,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: size.height * 0.03),
                              Text(
                                'Your Cases',
                                style: TextStyle(
                                  fontSize: size.width * 0.048,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: size.height * 0.015),
                              Obx(() => ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: controller.existingCases.length,
                                itemBuilder: (context, index) {
                                  final caseData = controller.existingCases[index];
                                  return GestureDetector(
                                    onTap: () {
                                      controller.caseNumber.value = caseData['caseNumber'] as String;
                                      controller.complaintDescription.value = caseData['description'] as String;
                                      controller.attachmentFile.value = null;
                                      controller.courtCaseFiled.value = caseData['courtCaseFiled'] as String;
                                      Get.back();
                                      _showDropdownSheet(context, isExisting: true);
                                    },
                                    child: Container(
                                      margin: EdgeInsets.symmetric(vertical: size.height * 0.01),
                                      padding: EdgeInsets.all(size.width * 0.04),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [Colors.grey[50]!, Colors.white],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: Colors.grey[200]!),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.05),
                                            blurRadius: 8,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Case: ${caseData['caseNumber']}',
                                                  style: TextStyle(
                                                    fontSize: size.width * 0.042,
                                                    fontWeight: FontWeight.w600,
                                                    color: Colors.black87,
                                                  ),
                                                ),
                                                SizedBox(height: size.height * 0.01),
                                                Text(
                                                  'Description: ${caseData['description']}',
                                                  style: TextStyle(
                                                    fontSize: size.width * 0.036,
                                                    color: Colors.grey[700],
                                                    height: 1.3,
                                                  ),
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: size.width * 0.03,
                                              vertical: size.height * 0.008,
                                            ),
                                            decoration: BoxDecoration(
                                              color: caseData['status'] == 'In Progress'
                                                  ? Colors.blue[100]
                                                  : Colors.green[100],
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              caseData['status'] ?? 'Pending',
                                              style: TextStyle(
                                                fontSize: size.width * 0.032,
                                                color: caseData['status'] == 'In Progress'
                                                    ? Colors.blue[800]
                                                    : Colors.green[800],
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              )),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}