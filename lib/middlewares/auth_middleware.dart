import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:login/main.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final token = prefs?.getString("accessToken");

    if (token != null) {
      return RouteSettings(name: "/");
    }
    return null;
  }
}
