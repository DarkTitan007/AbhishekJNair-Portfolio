import 'package:flutter/material.dart';

class AnimatedCounter extends StatelessWidget {
  final String value;
  final String title;

  const AnimatedCounter({
    super.key,
    required this.value,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 42,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Text(title),
      ],
    );
  }
}