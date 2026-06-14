import 'package:flutter/material.dart';

import '../models/skill_model.dart';

class SkillBar extends StatelessWidget {

  final SkillModel skill;

  const SkillBar({
    super.key,
    required this.skill,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Row(
          children: [

            Text(skill.title),

            const Spacer(),

            Text(
              "${(skill.value * 100).toInt()}%",
            )
          ],
        ),

        const SizedBox(height: 8),

        LinearProgressIndicator(
          value: skill.value,
          minHeight: 12,
        ),

        const SizedBox(height: 20),
      ],
    );
  }
}