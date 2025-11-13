import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:login/controller/theme_controller.dart';

class SettingsScreen extends StatelessWidget {
  SettingsScreen({super.key});

  final ThemeController themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: Obx(
          () => SwitchListTile(
            title: const Text('Dark Mode'),
            value: themeController.isDarkMode.value,
            onChanged: (val) {
              themeController.toggleTheme();
            },
          ),
        ),
      ),
    );
  }
}
