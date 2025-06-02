import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../../notification/views/notification_view.dart';
import '../controllers/home_controller.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the HomeController
    Get.put(HomeController());
    final controller = Get.find<HomeController>();
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
          child: Column(
            children: [
              Container(
                color: TColors.white,
                padding: EdgeInsets.only(
                  top: size.height * 0.07,
                  bottom: size.height * 0.03,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipOval(
                      child: Image.asset(
                        'assets/logos/logo.png',
                        height: size.width * 0.09,
                        width: size.width * 0.09,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: size.width * 0.015),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ministry of Justice, Ethiopia',
                            style: TextStyle(
                              fontSize: size.width * 0.025,
                              color: TColors.black,
                            ),
                          ),
                          Text(
                            'ፍትህ ሚኒስቴር, ኢትዮጵያ',
                            style: TextStyle(
                              fontFamily: 'NokiaPureheadline',
                              fontSize: size.width * 0.03,
                              fontWeight: FontWeight.w600,
                              color: TColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Iconsax.global,
                        color: Colors.black,
                        size: size.width * 0.05,
                      ),
                      onPressed: () => _showLanguageSelection(context, size),
                    ),
                    // IconButton(
                    //   icon: Icon(Iconsax.notification, size: size.width * 0.05),
                    //   onPressed: () {
                    //     Get.to(() => NotificationView());
                    //   },
                    // ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: size.width * 0.012,
                  right: size.width * 0.025,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Iconsax.archive_minus,
                            color: TColors.black, size: size.width * 0.04),
                        SizedBox(width: size.width * 0.02),
                        Text(
                          'Announcements',
                          style: TextStyle(
                            fontSize: size.width * 0.035,
                            fontWeight: FontWeight.bold,
                            color: TColors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: size.height * 0.015),
              SizedBox(
                height: size.height * 0.25,
                child: PageView(
                  controller: controller.announcementsPageController,
                  onPageChanged: (index) {
                    controller.currentPage.value = index;
                    controller.autoScrollTimer.cancel();
                    controller.startAutoScroll();
                  },
                  children: [
                    _announcementCardWithImage(
                      context,
                      'Public Hearing Scheduled',
                      'A public hearing is scheduled for the upcoming case on constitutional interpretation. Join us to stay informed.',
                      'assets/logos/newjustisssceaewfas.jpg',
                    ),
                    _announcementCardWithImage(
                      context,
                      'Citizen Feedback Initiative',
                      'We invite citizens to share their thoughts on recent constitutional inquiries. Your input matters!',
                      'assets/logos/newjustisssceaewfas.jpg',
                    ),
                    _announcementCardWithImage(
                      context,
                      'New Case Procedures',
                      'New streamlined procedures are now in place for case submissions. Check out the latest updates on our platform.',
                      'assets/logos/newjustisssceaewfas.jpg',
                    ),
                    _announcementCardWithImage(
                      context,
                      'Legal Training Session',
                      'Attend our upcoming session to understand the inquiry process and deepen your legal knowledge.',
                      'assets/logos/newjustisssceaewfas.jpg',
                    ),
                    _announcementCardWithImage(
                      context,
                      'Case Updates',
                      'Stay updated with summaries and rulings of ongoing cases before the Council. Check the latest now!',
                      'assets/logos/newjustisssceaewfas.jpg',
                    ),
                  ],
                ),
              ),
              SizedBox(height: size.height * 0.02),
              Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  controller.announcements.length,
                      (dotIndex) => GestureDetector(
                    onTap: () => controller.announcementsPageController
                        .jumpToPage(dotIndex),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: EdgeInsets.only(right: size.width * 0.015),
                      height: size.height * 0.01,
                      width: controller.currentPage.value == dotIndex
                          ? size.width * 0.06
                          : size.width * 0.025,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: controller.currentPage.value == dotIndex
                            ? Colors.black
                            : Colors.grey.withOpacity(0.3),
                      ),
                    ),
                  ),
                ),
              )),
              SizedBox(height: size.height * 0.025),

              // Case Tracking Section
              Padding(
                padding: EdgeInsets.only(
                  left: size.width * 0.012,
                  right: size.width * 0.025,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Iconsax.search_status,
                            color: TColors.black, size: size.width * 0.04),
                        SizedBox(width: size.width * 0.02),
                        Text(
                          'Case Tracking',
                          style: TextStyle(
                            fontSize: size.width * 0.035,
                            fontWeight: FontWeight.bold,
                            color: TColors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: size.height * 0.015),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 15,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Obx(() => DropdownButtonFormField<String>(
                      value: controller.selectedOption.value.isEmpty
                          ? null
                          : controller.selectedOption.value,
                      onChanged: controller.onOptionSelected,
                      items: const [
                        DropdownMenuItem(
                            value: 'Crime Record Number',
                            child: Text('Crime Record Number')),
                        DropdownMenuItem(
                            value: 'Investigation Number',
                            child: Text('Investigation Number')),
                        DropdownMenuItem(
                            value: 'Court Case Number',
                            child: Text('Court Case Number')),
                        DropdownMenuItem(
                            value: 'Appeal Case Number',
                            child: Text('Appeal Case Number')),
                      ],
                      decoration: InputDecoration(
                        labelText: 'Select Search Type',
                        labelStyle: TextStyle(color: Colors.grey.shade600),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                              color: Colors.grey.shade400, width: 1.5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                          BorderSide(color: TColors.primary, width: 2),
                        ),
                      ),
                    )),
                    SizedBox(height: size.height * 0.02),
                    Obx(() {
                      if (controller.selectedOption.value.isEmpty) {
                        return Container();
                      }
                      return TextField(
                        controller: controller.inputController,
                        keyboardType: controller.selectedOption.value ==
                            'Unique Case Number'
                            ? TextInputType.number
                            : TextInputType.text,
                        decoration: InputDecoration(
                          labelText: controller.selectedOption.value,
                          hintText: controller.selectedOption.value ==
                              'Unique Case Number'
                              ? 'Enter Unique Case No'
                              : 'Enter ${controller.selectedOption.value}',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                    }),
                    SizedBox(height: size.height * 0.02),
                    Obx(() {
                      if (controller.isLoading.value) {
                        return Center(
                            child: CircularProgressIndicator(
                                color: TColors.primary));
                      } else if (controller.showResult.value &&
                          controller.results.isNotEmpty) {
                        final result = controller.results[0];
                        final appointmentDetails = result['appointmentDetails'];

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Divider(),
                            _buildRow('Case Number:', result['caseNumber']),
                            _buildRow('Plaintiff:', result['plaintiff']),
                            _buildRow('Defendant:', result['defendant']),
                            _buildRow('Bench:', result['bench']),
                            _buildRow('Who Won:', result['whoWon']),
                            _buildRow('Date Resolved:', result['dateResolved']),
                            _buildRow(
                                'Decision Compared:', result['decisionCompared']),
                            SizedBox(height: size.height * 0.03),
                            if (appointmentDetails != null &&
                                appointmentDetails.isNotEmpty)
                              const Text(
                                'Appointment Details:',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 20),
                              ),
                            if (appointmentDetails != null &&
                                appointmentDetails.isNotEmpty)
                              ...appointmentDetails.map<Widget>((appointment) {
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      _buildRow(
                                          'Court Hearing:', appointment['count']),
                                      _buildRow('Reason:', appointment['reason']),
                                      _buildRow('Date:', appointment['date']),
                                      _buildRow('Session:', appointment['time']),
                                      const Divider(),
                                    ],
                                  ),
                                );
                              }).toList(),
                            SizedBox(height: size.height * 0.02),
                          ],
                        );
                      } else {
                        return Container();
                      }
                    }),
                    Obx(() => controller.selectedOption.value.isEmpty
                        ? Container()
                        : SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: controller.showResult.value
                            ? controller.resetSearch
                            : controller.onSearch,
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          backgroundColor: TColors.primary,
                        ),
                        child: Text(
                          controller.showResult.value ? 'Cancel' : 'Search',
                          style: const TextStyle(
                              fontSize: 16, color: Colors.white),
                        ),
                      ),
                    )),
                  ],
                ),
              ),
              SizedBox(height: size.height * 0.025),
            ],
          ),
        ),
      ),
    );
  }

  void _showLanguageSelection(BuildContext context, Size size) {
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
          initialChildSize: 0.45,
          minChildSize: 0.2,
          maxChildSize: 0.5,
          builder: (BuildContext context, ScrollController scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 12,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(vertical: size.height * 0.015),
                    width: size.width * 0.1,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      size.width * 0.04,
                      0,
                      size.width * 0.04,
                      size.height * 0.015,
                    ),
                    child: Text(
                      'Select Language',
                      style: TextStyle(
                        fontSize: size.width * 0.045,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.04,
                        vertical: size.height * 0.005,
                      ),
                      itemCount: _languages.length,
                      itemBuilder: (context, index) {
                        return _buildLanguageTile(
                          language: _languages[index]['name']!,
                          locale: _languages[index]['locale']!,
                          size: size,
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ));
      },
    );
  }

  final List<Map<String, String>> _languages = [
    {'name': 'Amharic', 'locale': 'am'},
    {'name': 'Afaan Oromo', 'locale': 'om'},
    {'name': 'Tigrigna', 'locale': 'ti'},
    {'name': 'Somali', 'locale': 'so'},
    {'name': 'English', 'locale': 'en'},
  ];

  Widget _buildLanguageTile({
    required String language,
    required String locale,
    required Size size,
  }) {
    bool isSelected = Get.locale?.languageCode == locale;

    return GestureDetector(
      onTap: () {
        Get.updateLocale(Locale(locale));
        Get.back();
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: size.height * 0.005),
        padding: EdgeInsets.symmetric(
          vertical: size.height * 0.015,
          horizontal: size.width * 0.03,
        ),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue[50] : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.blue[300]! : Colors.grey[200]!,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              language,
              style: TextStyle(
                fontSize: size.width * 0.035,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? TColors.primary : Colors.black87,
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check,
                size: size.width * 0.045,
                color: TColors.primary,
              ),
          ],
        ),
      ),
    );
  }

  Widget _announcementCardWithImage(
      BuildContext context, String title, String description, String imageUrl) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.75,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              imageUrl,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [
                    TColors.primary.withOpacity(0.7),
                    Colors.transparent,
                  ],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                    softWrap: true,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
              flex: 2,
              child:
              Text(label, style: TextStyle(fontWeight: FontWeight.w600))),
          Expanded(
              flex: 3, child: Text(value ?? 'N/A', textAlign: TextAlign.left)),
        ],
      ),
    );
  }
}