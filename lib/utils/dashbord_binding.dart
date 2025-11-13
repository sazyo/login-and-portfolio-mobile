import 'package:get/get.dart';
import 'package:login/controller/dashbord_controller.dart';

class DashbordBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashbordController>(() => DashbordController());
  }
}
