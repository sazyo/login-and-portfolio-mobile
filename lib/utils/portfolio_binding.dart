import 'package:get/get.dart';
import 'package:login/controller/portfolio_controller.dart';

class PortfolioBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(PortfolioController());
  }
}
