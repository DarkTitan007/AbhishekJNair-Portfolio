import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 80,
        vertical: 120,
      ),
      child: Column(
        children: [

          const Text(
            "About Me",
            style: TextStyle(
              fontSize: 48,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 40),

          SizedBox(
            width: 900,
            child: Text(
              "Results-driven Flutter Developer with 3+ years of experience building scalable cross-platform applications. Expertise in Flutter, Firebase, REST APIs, Clean Architecture, Riverpod, Bloc and Python.",
              textAlign:
                  TextAlign.center,
              style:
                  const TextStyle(
                fontSize: 18,
                height: 1.8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}