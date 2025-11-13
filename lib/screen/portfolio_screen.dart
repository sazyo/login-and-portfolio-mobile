import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:login/Widget/text_card_widget.dart';
import '../controller/portfolio_controller.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final PortfolioController controller = Get.find<PortfolioController>();

    return Scaffold(
      //  backgroundColor: Colors.blue.shade50,
      appBar: AppBar(title: const Text('Portfolio')),
      body: Center(
        child: Obx(() {
          final user = controller.user.value;

          if (user == null) {
            return const Text(
              'no data storeg',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            );
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                CustomTextCard(title: 'Id Number', value: user.id.toString()),
                CustomTextCard(
                  title: 'First Name',
                  value: user.firstName.toString(),
                ),
                CustomTextCard(
                  title: 'Last Name',
                  value: user.lastName.toString(),
                ),
                CustomTextCard(title: 'Gender', value: user.gender.toString()),
                CustomTextCard(title: 'Email', value: user.email.toString()),
              ],
            ),
          );
        }),
      ),
    );
  }
}
