import 'package:crimes_v1/app/modules/bottom_nav_home/controllers/bottom_nav_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../home/views/home_view.dart';

class BottomNavHomeView extends GetView<BottomNavHomeController> {
  const BottomNavHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BottomNavHomeController>();
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Obx(() => IndexedStack(
        index: controller.selectedIndex.value,
        children: const [
          HomeView(),
          ChatbotView(),   // ChatBot
          FeedbackView(), // Complain
          ProfileView(),    // Case Tracking

        ],
      )),
      bottomNavigationBar: Obx(() {
        return Container(
          height: size.height * 0.1,
          constraints: const BoxConstraints(maxHeight: 80, minHeight: 60),
          padding: EdgeInsets.symmetric(
            vertical: size.height * 0.0,
            horizontal: size.width * 0.01,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                icon: Iconsax.home,
                label: 'Home',
                index: 0,
                controller: controller,
                size: size,
              ),
              _buildNavItem(
                icon: Iconsax.search_status,
                label: 'Case Tracking',
                index: 1,
                controller: controller,
                size: size,
              ),
              _buildNavItem(
                icon: Iconsax.lamp_charge,
                label: 'ChatBot',
                index: 2,
                controller: controller,
                size: size,
              ),
              _buildNavItem(
                icon: Iconsax.maximize,
                label: 'Complain',
                index: 3,
                controller: controller,
                size: size,
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
    required BottomNavHomeController controller,
    required Size size,
  }) {
    bool isSelected = controller.selectedIndex.value == index;

    return GestureDetector(
      onTap: () => controller.updateIndex(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(
          vertical: size.height * 0.01,
          horizontal: size.width * 0.03,
        ),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue[50] : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: size.width * 0.04,
              color: isSelected ? Colors.blue : Colors.grey[600],
            ),
            SizedBox(height: size.height * 0.005),
            Text(
              label,
              style: TextStyle(
                fontSize: size.width * 0.030,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? Colors.blue : Colors.grey[600],
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}