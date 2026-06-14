import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../widgets/project_card.dart';

class ProjectsSection
    extends StatelessWidget {
  const ProjectsSection({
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
            "Projects",
            style: TextStyle(
              fontSize: 48,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 60),

          Wrap(
            spacing: 30,
            runSpacing: 30,
            children: PortfolioData
                .projects
                .map(
                  (e) =>
                      SizedBox(
                    width: 500,
                    child:
                        ProjectCard(
                      project: e,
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