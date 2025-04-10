import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constants/colors.dart';
import '../controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // PageView with background parallax effect
          PageView.builder(
            controller: controller.pageController,
            onPageChanged: controller.onPageChanged,
            itemCount: controller.onboardingPages.length,
            itemBuilder: (context, index) {
              final page = controller.onboardingPages[index];
              return Stack(
                children: [
                  // Background Image with Parallax effect
                  Positioned.fill(
                    child: Image.asset(
                      page.imageAsset,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.7),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Text content with fade-in animation
                  Positioned(
                    bottom: 70,
                    left: 20,
                    right: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Animated Title
                        Obx(() => AnimatedOpacity(
                          opacity: controller.currentPage.value == index ? 1.0 : 0.0,
                          duration: Duration(milliseconds: 500),
                          child: Text(
                            page.title,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  blurRadius: 10.0,
                                  color: Colors.black.withOpacity(0.5),
                                  offset: Offset(2, 2),
                                ),
                              ],
                            ),
                          ),
                        )),
                        SizedBox(height: 10),
                        // Subtitle
                        Obx(() => AnimatedOpacity(
                          opacity: controller.currentPage.value == index ? 1.0 : 0.0,
                          duration: Duration(milliseconds: 700),
                          child: Text(
                            page.subtitle,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.9),
                              shadows: [
                                Shadow(
                                  blurRadius: 10.0,
                                  color: Colors.black.withOpacity(0.5),
                                  offset: Offset(2, 2),
                                ),
                              ],
                            ),
                          ),
                        )),
                        SizedBox(height: 30),
                        // Page Indicator and Next/Done button with scale effect
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Interactive Page Indicator
                            Obx(() => Row(
                              children: List.generate(
                                controller.onboardingPages.length,
                                    (dotIndex) => GestureDetector(
                                  onTap: () => controller.pageController.jumpToPage(dotIndex),
                                  child: AnimatedContainer(
                                    duration: Duration(milliseconds: 300),
                                    margin: const EdgeInsets.only(right: 6),
                                    height: 8,
                                    width: controller.currentPage.value == dotIndex ? 24 : 10,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: controller.currentPage.value == dotIndex
                                          ? Colors.white
                                          : Colors.white.withOpacity(0.3),
                                    ),
                                  ),
                                ),
                              ),
                            )),
                            // Next/Done button with scale animation
                            Obx(() => Transform.scale(
                              scale: controller.isLastPage.value ? 1.2 : 1.0,
                              child: GestureDetector(
                                onTap: () {
                                  if (controller.isLastPage.value) {
                                    controller.completeOnboarding();
                                  } else {
                                    controller.pageController.nextPage(
                                      duration: Duration(milliseconds: 300),
                                      curve: Curves.easeInOut,
                                    );
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: LinearGradient(
                                      colors: [
                                        TColors.primary.withOpacity(0.9),
                                        TColors.secondary.withOpacity(0.9),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.3),
                                        blurRadius: 10,
                                        offset: Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    controller.isLastPage.value
                                        ? Icons.check
                                        : Icons.arrow_forward,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                              ),
                            )),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
          // Top-right Skip Button with fade-in effect
          Positioned(
            top: 60,
            right: 20,
            child: Obx(() => AnimatedOpacity(
              opacity: controller.currentPage.value < controller.onboardingPages.length - 1 ? 1.0 : 0.0,
              duration: Duration(milliseconds: 500),
              child: GestureDetector(
                onTap: controller.completeOnboarding,
                child: Text(
                  "Skip",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            )),
          ),
        ],
      ),
    );
  }
}
