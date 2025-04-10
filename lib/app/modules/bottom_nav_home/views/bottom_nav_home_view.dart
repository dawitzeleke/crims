import 'package:crimes_v1/app/modules/bottom_nav_home/controllers/bottom_nav_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';
import '../../chatbot/views/chatbot_view.dart';
import '../../feedback/views/feedback_view.dart';
import '../../home/views/home_view.dart';
import '../../profile/views/profile_view.dart';

class BottomNavHomeView extends GetView<BottomNavHomeController> {
  const BottomNavHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BottomNavHomeController>();
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Obx(() => IndexedStack(
        index: controller.selectedIndex.value,
        children: [
          HomeView(),
          FeedbackView(),
          ChatbotView(),
          ProfileView(),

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
                icon: Iconsax.stickynote4,
                label: 'Compliant',
                index: 1,
                controller: controller,
                size: size,
              ),
              _buildNavItem(
                icon: Iconsax.airdrop,
                label: 'ChatBot',
                index: 2,
                controller: controller,
                size: size,
              ),
              _buildNavItem(
                icon: Iconsax.user_tag,
                label: 'Profile',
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
    VoidCallback? onTap,
  }) {
    bool isSelected = controller.selectedIndex.value == index;

    return GestureDetector(
      onTap: onTap ?? () => controller.updateIndex(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        transform: Matrix4.identity()..scale(isSelected ? 1.05 : 1.0),
        padding: EdgeInsets.symmetric(
          vertical: size.height * 0.015,
          horizontal: size.width * 0.02,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  icon,
                  size: (size.width * 0.06).clamp(20, 28),
                  color: isSelected ? TColors.primary : Colors.grey[700],
                ),
                if (isSelected)
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: TColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: size.height * 0.005),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: (size.width * 0.029).clamp(10, 14),
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? TColors.primary : Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}