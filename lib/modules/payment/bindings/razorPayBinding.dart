import 'package:get/get.dart';

import '../controller/razorpayController.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RazorpayController>(() => RazorpayController());
  }
}
