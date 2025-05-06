import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get_storage/get_storage.dart';

import '../../../utils/constants/image_strings.dart';

class OnboardingController extends GetxController {
  var pageController = PageController();
  var currentPage = 0.obs;
  var isLastPage = false.obs;

  final GetStorage storage = GetStorage();

  List<OnboardingModel> onboardingPages = [
    OnboardingModel('assets/logos/newjustice.jpg', 'Your Title Goes Here', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vestibulum porta ipsum.'),
    OnboardingModel('assets/logos/justismizan.jpg', 'Second Title', 'Another short description for the second page goes here.'),
    OnboardingModel('assets/logos/newjustisssceaewfas.jpg', 'Final Title', 'Final description for the third page, this could be longer or shorter.'),
  ];


  void onPageChanged(int index) {
    currentPage.value = index;
    isLastPage.value = index == onboardingPages.length - 1;
  }

  void completeOnboarding() {
    storage.write('onboarding_completed', true); // Store onboarding completion status
    Get.offNamed('/language'); // Navigate to login screen
  }
}

class OnboardingModel {
  final String imageAsset;
  final String title;
  final String subtitle;

  OnboardingModel(this.imageAsset, this.title, this.subtitle);
}
