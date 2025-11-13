import 'package:get/get.dart';
import 'package:login/controller/login_screenController.dart';

class LoginBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(LoginController());
  }
}
