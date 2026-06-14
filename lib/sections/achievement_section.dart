import 'package:flutter/material.dart';

import '../widgets/animated_counter.dart';

class AchievementSection extends StatelessWidget {
  const AchievementSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 100,
      ),
      child: Wrap(
        spacing: 60,
        runSpacing: 40,
        alignment: WrapAlignment.center,
        children: const [
          AnimatedCounter(
            value: "10M+",
            title: "Downloads Impact",
          ),
          AnimatedCounter(
            value: "500K+",
            title: "Monthly Active Users",
          ),
          AnimatedCounter(
            value: "99.5%",
            title: "App Stability",
          ),
          AnimatedCounter(
            value: "20+",
            title: "API Integrations",
          ),
        ],
      ),
    );
  }
}