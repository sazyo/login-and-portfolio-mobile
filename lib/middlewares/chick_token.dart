import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:login/main.dart';

class ChickToken extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final token = prefs?.getString("accessToken");

    if (token == null || JwtDecoder.isExpired(token)) {
      Get.snackbar(
        "Sory",
        "Session ended",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
      prefs?.clear();
      return const RouteSettings(name: '/login');
    }

    return null;
  }
}
