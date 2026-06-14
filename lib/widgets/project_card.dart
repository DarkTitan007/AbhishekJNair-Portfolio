import 'package:flutter/material.dart';

import '../models/project_model.dart';
import 'glass_card.dart';

class ProjectCard
    extends StatefulWidget {

  final ProjectModel project;

  const ProjectCard({
    super.key,
    required this.project,
  });

  @override
  State<ProjectCard> createState() =>
      _ProjectCardState();
}

class _ProjectCardState
    extends State<ProjectCard> {

  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) =>
          setState(() => hover = true),
      onExit: (_) =>
          setState(() => hover = false),
      child: AnimatedContainer(
        duration:
            const Duration(
          milliseconds: 250,
        ),
        transform: hover
            ? (Matrix4.identity()
              ..translate(
                0.0,
                -10.0,
              ))
            : Matrix4.identity(),
        child: GlassCard(
          child: Column(
            children: [

              Image.asset(
                widget.project.image,
                height: 220,
              ),

              const SizedBox(
                  height: 20),

              Text(
                widget.project.title,
                style:
                    const TextStyle(
                  fontSize: 26,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                  height: 10),

              Text(
                widget.project
                    .description,
              ),

              const SizedBox(
                  height: 20),

              Wrap(
                spacing: 10,
                children: widget
                    .project.tech
                    .map(
                      (e) => Chip(
                        label:
                            Text(e),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}