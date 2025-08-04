import 'package:get/get.dart';

import '../controller/homeController.dart'; 

class AuthenticationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
