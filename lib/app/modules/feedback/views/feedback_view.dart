import 'package:crimes_v1/app/modules/feedback/controllers/feedback_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class FeedbackView extends GetView<FeedbackController> {
  const FeedbackView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(FeedbackController()); // Ensure controller is initialized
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
                    description: 'File a new complaint against a case.',
                    icon: Iconsax.note_add,
                    color: Colors.green[700]!,
                    onTap: () => _showNewComplaintSheet(context),
                    size: size,
                  ),
                  SizedBox(height: size.height * 0.02),
                  _buildComplaintCard(
                    context,
                    title: 'Status Tracking',
                    description: 'Track or update an ongoing complaint.',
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

  void _showNewComplaintSheet(BuildContext context) {
    final controller = Get.find<FeedbackController>();
    controller.clearFields();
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
            onTap: () {
          Navigator.of(context).pop(); // Dismiss the sheet
        },
          child: DraggableScrollableSheet(
          initialChildSize: 0.6,
          minChildSize: 0.4,
          maxChildSize: 0.95,
          builder: (BuildContext context, ScrollController scrollController) {
            return
              Container(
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
                  child: Column(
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
                        'New Complaint',
                        style: TextStyle(
                          fontSize: size.width * 0.05,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: size.height * 0.01),
                      Text(
                        'Enter the case number to file a new complaint.',
                        style: TextStyle(
                          fontSize: size.width * 0.035,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(height: size.height * 0.025),
                      TextField(
                        onChanged: (value) => controller.caseNumber.value = value,
                        decoration: InputDecoration(
                          labelText: 'Case Number',
                          hintText: 'e.g., CS/123/2025',
                          prefixIcon: Icon(Iconsax.document,
                              color: Colors.green[700], size: size.width * 0.06),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.green[700]!, width: 2),
                          ),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                      ),
                      SizedBox(height: size.height * 0.025),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if (controller.validateCaseNumber()) {
                              Get.back(); // Close the current sheet
                              _showComplaintFormSheet(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green[700],
                            padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 2,
                          ),
                          child: Text(
                            'Go',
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
                ),
              ),
            );
          },
        ));
      },
    );
  }

  void _showComplaintFormSheet(BuildContext context) {
    final controller = Get.find<FeedbackController>();
    final size = MediaQuery.of(context).size;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: false,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
          Navigator.of(context).pop(); // Dismiss the sheet
        },
          child: DraggableScrollableSheet(
          initialChildSize: 0.8,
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
                  child: Column(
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
                        'File Complaint',
                        style: TextStyle(
                          fontSize: size.width * 0.05,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: size.height * 0.025),
                      TextField(
                        onChanged: (value) => controller.complainantName.value = value,
                        decoration: InputDecoration(
                          labelText: 'Complainant\'s Name',
                          hintText: 'Enter your full name',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.green[700]!, width: 2),
                          ),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                      ),
                      SizedBox(height: size.height * 0.02),
                      TextField(
                        onChanged: (value) => controller.serviceDepartment.value = value,
                        decoration: InputDecoration(
                          labelText: 'Service Department',
                          hintText: 'e.g., Customer Service',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.green[700]!, width: 2),
                          ),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                      ),
                      SizedBox(height: size.height * 0.02),
                      TextField(
                        onChanged: (value) => controller.branchInstitution.value = value,
                        decoration: InputDecoration(
                          labelText: 'Branch/Institution',
                          hintText: 'e.g., Main Branch',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.green[700]!, width: 2),
                          ),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                      ),
                      SizedBox(height: size.height * 0.02),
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
                            borderSide: BorderSide(color: Colors.green[700]!, width: 2),
                          ),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                      ),
                      SizedBox(height: size.height * 0.02),
                      TextField(
                        onChanged: (value) => controller.appendix.value = value,
                        decoration: InputDecoration(
                          labelText: 'Appendix',
                          hintText: 'Any additional information or references',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.green[700]!, width: 2),
                          ),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                      ),
                      SizedBox(height: size.height * 0.025),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: controller.submitComplaint,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green[700],
                            padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 2,
                          ),
                          child: Text(
                            'Submit',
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
                ),
              ),
            );
          },
        ));
      },
    );
  }

  void _showExistingComplaintSheet(BuildContext context) {
    final controller = Get.find<FeedbackController>();
    controller.clearFields();
    final size = MediaQuery.of(context).size;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: false,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
          Navigator.of(context).pop(); // Dismiss the sheet
        },
          child: DraggableScrollableSheet(
          initialChildSize: 0.6,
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
                  child: Column(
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
                        'Existing Complaint',
                        style: TextStyle(
                          fontSize: size.width * 0.05,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: size.height * 0.01),
                      Text(
                        'Enter your reference number to proceed.',
                        style: TextStyle(
                          fontSize: size.width * 0.035,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(height: size.height * 0.025),
                      TextField(
                        onChanged: (value) => controller.referenceNumber.value = value,
                        decoration: InputDecoration(
                          labelText: 'Reference Number',
                          hintText: 'e.g., REF123456',
                          prefixIcon: Icon(Iconsax.ticket,
                              color: Colors.blue[800], size: size.width * 0.06),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.blue[800]!, width: 2),
                          ),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                      ),
                      SizedBox(height: size.height * 0.025),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if (controller.validateReferenceNumber()) {
                              Get.back(); // Close the current sheet
                              _showCaseStatusSheet(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[800],
                            padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 2,
                          ),
                          child: Text(
                            'Go',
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
                ),
              ),
            );
          },
        ));
      },
    );
  }

  void _showCaseStatusSheet(BuildContext context) {
    final controller = Get.find<FeedbackController>();
    final size = MediaQuery.of(context).size;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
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
                  child: Column(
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
                        'Case Status',
                        style: TextStyle(
                          fontSize: size.width * 0.05,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: size.height * 0.02),
                      _buildStatusItem('Unseen', Colors.grey, size),
                      _buildStatusItem('Going On', Colors.blue, size),
                      _buildStatusItem('Decision (Appendix)', Colors.orange, size),
                      _buildStatusItem('Closed', Colors.green, size),
                      _buildStatusItem('Appeal', Colors.red, size),
                      SizedBox(height: size.height * 0.02),
                      Obx(() => Text(
                        'Satisfaction Level: ${controller.satisfactionLevel.value}/5',
                        style: TextStyle(
                          fontSize: size.width * 0.04,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      )),
                      Obx(() => Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: List.generate(5, (index) {
                          return IconButton(
                            icon: Icon(
                              index < controller.satisfactionLevel.value
                                  ? Icons.star
                                  : Icons.star_border,
                              color: Colors.amber,
                              size: size.width * 0.06,
                            ),
                            onPressed: controller.isCaseClosed.value
                                ? () => controller.setSatisfactionLevel(index + 1)
                                : null,
                          );
                        }),
                      )),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildStatusItem(String status, Color color, Size size) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
      child: Row(
        children: [
          Icon(
            Icons.circle,
            color: color,
            size: size.width * 0.04,
          ),
          SizedBox(width: size.width * 0.02),
          Text(
            status,
            style: TextStyle(
              fontSize: size.width * 0.04,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}