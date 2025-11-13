import 'package:get/get.dart';
import 'package:login/controller/theme_controller.dart';

class ThemeBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ThemeController>(() => ThemeController());
  }
}
