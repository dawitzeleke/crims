// bottom_home_controller.dart (update existing file)
import 'package:get/get.dart';

class BottomNavHomeController extends GetxController {
  var selectedIndex = 0.obs;

  void updateIndex(int index) {
    selectedIndex.value = index;
  }
}