import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:login/model/user_model.dart';
import 'package:login/main.dart';

class LoginController extends GetxController {
  void handleLogin(String username, String password) async {
    debugPrint('Username: $username, Password: $password');
    final dio = Dio();
    try {
      final response = await dio.post(
        'https://dummyjson.com/auth/login',
        data: {'username': username, 'password': password, 'expiresInMins': 1},
      );

      final user = User.fromJson(response.data);
      await prefs?.setString('accessToken', user.accessToken);
      Get.snackbar("Welcome", "Hello ${user.firstName}");
      Get.offAllNamed('/');

      debugPrint('Response: ${response.data}');
    } catch (e) {
      Get.snackbar("filed to logint ", "confarm from your email & password ");
      debugPrint('Error: $e');
    }
  }
}
