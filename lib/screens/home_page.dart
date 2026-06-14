import 'package:flutter/material.dart';

import '../sections/about_section.dart';
import '../sections/certifications_section.dart';
import '../sections/contact_section.dart';
import '../sections/education_section.dart';
import '../sections/experience_section.dart';
import '../sections/footer_section.dart';
import '../sections/hero_section.dart';
import '../sections/projects_section.dart';
import '../sections/skills_section.dart';
import '../widgets/custom_navbar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _onNavItemTap(String title) {
    switch (title) {
      case "About":
        _scrollToSection(_aboutKey);
        break;
      case "Experience":
        _scrollToSection(_experienceKey);
        break;
      case "Projects":
        _scrollToSection(_projectsKey);
        break;
      case "Skills":
        _scrollToSection(_skillsKey);
        break;
      case "Contact":
        _scrollToSection(_contactKey);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                const HeroSection(),
                AboutSection(key: _aboutKey),
                ExperienceSection(key: _experienceKey),
                ProjectsSection(key: _projectsKey),
                SkillsSection(key: _skillsKey),
                const CertificationsSection(),
                const EducationSection(),
                ContactSection(key: _contactKey),
                const FooterSection(),
              ],
            ),
          ),
          CustomNavbar(onNavItemTap: _onNavItemTap),
        ],
      ),
    );
  }
}