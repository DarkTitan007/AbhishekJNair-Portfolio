import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../widgets/skill_bar.dart';

class SkillsSection
    extends StatelessWidget {
  const SkillsSection({
    super.key,
  });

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
            "Skills",
            style: TextStyle(
              fontSize: 48,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 50),

          SizedBox(
            width: 900,
            child: Column(
              children:
                  PortfolioData.skills
                      .map(
                        (e) =>
                            SkillBar(
                          skill: e,
                        ),
                      )
                      .toList(),
            ),
          )
        ],
      ),
    );
  }
}