import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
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
                        'assets/logos/tytry.png',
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
                            'The Federal Supreme Court of Ethiopia',
                            style: TextStyle(
                              fontSize: size.width * 0.025,
                              color: TColors.black,
                            ),
                          ),
                          Text(
                            'የኢትዮጵያ ፌዴራል ጠቅላይ ፍ/ቤት',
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
                    IconButton(
                      icon: Icon(Iconsax.notification, size: size.width * 0.05),
                      onPressed: () {
                        // Get.to(() => NotificationView());
                      },
                    ),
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
                      'assets/logos/two.jpeg',
                    ),
                    _announcementCardWithImage(
                      context,
                      'Citizen Feedback Initiative',
                      'We invite citizens to share their thoughts on recent constitutional inquiries. Your input matters!',
                      'assets/logos/two.jpeg',
                    ),
                    _announcementCardWithImage(
                      context,
                      'New Case Procedures',
                      'New streamlined procedures are now in place for case submissions. Check out the latest updates on our platform.',
                      'assets/logos/two.jpeg',
                    ),
                    _announcementCardWithImage(
                      context,
                      'Legal Training Session',
                      'Attend our upcoming session to understand the inquiry process and deepen your legal knowledge.',
                      'assets/logos/two.jpeg',
                    ),
                    _announcementCardWithImage(
                      context,
                      'Case Updates',
                      'Stay updated with summaries and rulings of ongoing cases before the Council. Check the latest now!',
                      'assets/logos/two.jpeg',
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
      isDismissible: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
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
        );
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
                color: isSelected ? Colors.blue[800] : Colors.black87,
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check,
                size: size.width * 0.045,
                color: Colors.blue[800],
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
}