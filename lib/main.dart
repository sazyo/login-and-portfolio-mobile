import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:login/middlewares/auth_middleware.dart';
import 'package:login/middlewares/chick_token.dart';
import 'package:login/screen/dashbord-screen.dart';
import 'package:login/screen/login_screen.dart';
import 'package:login/screen/portfolio_screen.dart';
import 'package:login/screen/settings_screen%20.dart';
import 'package:login/utils/dashbord_binding.dart';
import 'package:login/utils/loginBinding.dart';
import 'package:login/utils/portfolio_binding.dart';
import 'package:login/utils/theme_binding.dart';
import 'package:shared_preferences/shared_preferences.dart';

SharedPreferences? prefs;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  prefs = await SharedPreferences.getInstance();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      darkTheme: ThemeData.dark(),
      initialRoute: "/login",
      getPages: [
        GetPage(
          name: "/login",
          page: () => Loginscreen(),
          binding: LoginBinding(),
          middlewares: [AuthMiddleware()],
        ),
        GetPage(
          name: "/",
          page: () => Dashbord(),
          binding: DashbordBinding(),
          middlewares: [ChickToken()],
        ),
        GetPage(
          name: "/Portfolio",
          page: () => PortfolioScreen(),
          binding: PortfolioBinding(),
          middlewares: [ChickToken()],
        ),
        GetPage(
          name: "/settings",
          page: () => SettingsScreen(),
          binding: ThemeBinding(),
          middlewares: [ChickToken()],
        ),
      ],
    );
  }
}
