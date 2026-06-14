import '../models/project_model.dart';
import '../models/skill_model.dart';
import '../models/experience_model.dart';

class PortfolioData {

  static List<ExperienceModel> experiences = [

    ExperienceModel(
      role:
          "Associate Software Engineer",
      duration:
          "Aug 2023 - Present",
      points: [
        "10M+ Downloads",
        "500K+ MAU",
        "20+ API Integrations",
        "99.5% Stability",
        "25% Lower Latency",
      ],
    ),

    ExperienceModel(
      role: "Consultant",
      duration:
          "Feb 2023 - Aug 2023",
      points: [
        "Payment Gateway Flow",
        "18% Fewer Failures",
        "Improved Engagement",
      ],
    ),
  ];

  static List<ProjectModel> projects = [

    ProjectModel(
      title: "ILTakeCare",
      image:
          "assets/images/iltakecare.png",
      description:
          "Insurance platform with 10M+ downloads and 500K+ MAU.",
      tech: [
        "Flutter",
        "Firebase",
        "Analytics",
        "REST APIs",
      ],
    ),

    ProjectModel(
      title: "Watch Store",
      image:
          "assets/images/watch.png",
      description:
          "E-commerce application built using Flutter.",
      tech: [
        "Riverpod",
        "REST API",
        "Bloc",
      ],
    ),
  ];

  static List<SkillModel> skills = [

    SkillModel(
      title: "Flutter",
      value: .95,
    ),

    SkillModel(
      title: "Dart",
      value: .95,
    ),

    SkillModel(
      title: "Firebase",
      value: .90,
    ),

    SkillModel(
      title: "Riverpod",
      value: .95,
    ),

    SkillModel(
      title: "Bloc",
      value: .90,
    ),

    SkillModel(
      title: "REST APIs",
      value: .95,
    ),

    SkillModel(
      title: "Python",
      value: .85,
    ),
  ];
}