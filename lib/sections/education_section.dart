import 'package:flutter/material.dart';

import '../widgets/glass_card.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 80,
        vertical: 120,
      ),
      child: Column(
        children: [
          const Text(
            "Education",
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 50),
          GlassCard(
            child: Column(
              children: const [
                Text(
                  "VIT Bhopal",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  "B.Tech Computer Science (AI & ML)",
                ),
                SizedBox(height: 8),
                Text("CGPA: 8.6"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}