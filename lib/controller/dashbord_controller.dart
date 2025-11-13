import 'package:get/get.dart';
import 'package:login/main.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class DashbordController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _checkTokenOnStart();
  }

  void _checkTokenOnStart() async {
    final token = prefs?.getString("accessToken");
    if (token == null) {
      Get.offAllNamed('/login');
    } else {
      if (JwtDecoder.isExpired(token)) {
        await prefs?.clear();
        Get.offAllNamed('/login');
      }
    }
  }

  Future<void> logout() async {
    await prefs?.clear();
    Get.offAllNamed('/login');
  }
}
