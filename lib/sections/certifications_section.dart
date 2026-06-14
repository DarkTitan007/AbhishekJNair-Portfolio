import 'package:flutter/material.dart';

import '../widgets/glass_card.dart';

class CertificationsSection extends StatelessWidget {
  const CertificationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final certifications = [
      "AWS Cloud Practitioner Essentials",
      "AWS Deep Racer 2022",
      "AWS Partner Accreditation (Technical)",
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 80,
        vertical: 120,
      ),
      child: Column(
        children: [
          const Text(
            "Certifications",
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 50),
          Wrap(
            spacing: 25,
            runSpacing: 25,
            children: certifications
                .map(
                  (e) => SizedBox(
                    width: 350,
                    child: GlassCard(
                      child: Text(
                        e,
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}