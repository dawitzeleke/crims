import 'package:get/get.dart';

import '../controllers/otpsignup_controller.dart';

class OtpsignupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OtpsignupController>(
      () => OtpsignupController(),
    );
  }
}
