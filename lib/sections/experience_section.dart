import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../widgets/timeline_tile_widget.dart';

class ExperienceSection
    extends StatelessWidget {
  const ExperienceSection({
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
            "Experience",
            style: TextStyle(
              fontSize: 48,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 60),

          ...PortfolioData
              .experiences
              .map(
            (e) =>
                TimelineTileWidget(
              item: e,
            ),
          )
        ],
      ),
    );
  }
}