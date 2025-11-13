import 'package:flutter/material.dart';

class CustomTextCard extends StatelessWidget {
  final String title;
  final String value;

  const CustomTextCard({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 5,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Text(
              '$title: ',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(child: Text(value, style: const TextStyle(fontSize: 18))),
          ],
        ),
      ),
    );
  }
}
