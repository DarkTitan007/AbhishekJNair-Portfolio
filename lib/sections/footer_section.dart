import 'package:flutter/material.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        vertical: 40,
      ),
      child: const Column(
        children: [
          Divider(),
          SizedBox(height: 20),
          Text(
            "Abhishek J Nair",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "Flutter Developer",
          ),
          SizedBox(height: 20),
          Text(
            "© 2026 All Rights Reserved",
          ),
        ],
      ),
    );
  }
}