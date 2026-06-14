import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/utils/contact_helper.dart';
import '../core/utils/resume_helper.dart';
import '../widgets/achievement_card.dart';
import '../widgets/glass_button.dart';
import '../widgets/social_icon.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width =
        MediaQuery.of(context).size.width;

    final mobile = width < 900;

    return Container(
      constraints: const BoxConstraints(
        minHeight: 1000,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xff050505),
            Color(0xff101010),
            Color(0xff1B1B1B),
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 80,
          vertical: 140,
        ),
        child: Column(
          children: [

            mobile
                ? _mobileLayout()
                : _desktopLayout(),

            const SizedBox(height: 120),

            Wrap(
              spacing: 25,
              runSpacing: 25,
              alignment: WrapAlignment.center,
              children: const [
                AchievementCard(
                  title: "Downloads Impact",
                  value: "10M+",
                ),
                AchievementCard(
                  title: "Monthly Users",
                  value: "500K+",
                ),
                AchievementCard(
                  title: "App Stability",
                  value: "99.5%",
                ),
                AchievementCard(
                  title: "API Integrations",
                  value: "20+",
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _desktopLayout() {
    return Row(
      children: [
        Expanded(
          child: _content(),
        ),
        Expanded(
          child: Image.asset(
            "assets/images/developer.png",
            height: 600,
          ),
        ),
      ],
    );
  }

  Widget _mobileLayout() {
    return Column(
      children: [
        Image.asset(
          "assets/images/developer.png",
          height: 350,
        ),
        const SizedBox(height: 40),
        _content(),
      ],
    );
  }

  Widget _content() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [

        const Text(
          "Hello, I'm",
          style: TextStyle(fontSize: 22),
        ),

        const SizedBox(height: 20),

        const Text(
          "Abhishek J Nair",
          style: TextStyle(
            fontSize: 72,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        AnimatedTextKit(
          repeatForever: true,
          animatedTexts: [
            TypewriterAnimatedText(
              "Flutter Developer",
              textStyle: const TextStyle(
                fontSize: 32,
                color: Color(0xff00E5FF),
              ),
            ),
            TypewriterAnimatedText(
              "Mobile Engineer",
              textStyle: const TextStyle(
                fontSize: 32,
                color: Color(0xff00E5FF),
              ),
            ),
            TypewriterAnimatedText(
              "Flutter Web Expert",
              textStyle: const TextStyle(
                fontSize: 32,
                color: Color(0xff00E5FF),
              ),
            ),
          ],
        ),

        const SizedBox(height: 25),

        const SizedBox(
          width: 600,
          child: Text(
            "Results-driven Flutter Developer with 3+ years of experience building scalable, high-performance applications impacting millions of users.",
            style: TextStyle(
              fontSize: 18,
              height: 1.8,
            ),
          ),
        ),

        const SizedBox(height: 40),

        Row(
          children: [

            GlassButton(
  text: "Download Resume",
  onTap: ResumeHelper.downloadResume,
),

            const SizedBox(width: 20),

            GlassButton(
  text: "Contact Me",
  onTap: ContactHelper.goToContact,
),
          ],
        ),

        const SizedBox(height: 40),

        const Row(
          children: [
            SocialIcon(
              icon: FontAwesomeIcons.github,
              url:
                  "https://github.com/DarkTitan007",
            ),
            SizedBox(width: 15),
            SocialIcon(
              icon: FontAwesomeIcons.linkedin,
              url:
                  "https://www.linkedin.com/in/abhishek-j-nair-23991b227/",
            ),
            SizedBox(width: 15),
            SocialIcon(
              icon: FontAwesomeIcons.envelope,
              url:
                  "https://mail.google.com/mail/?view=cm&fs=1&to=abhisheknair366@gmail.com",
            ),
          ],
        )
      ],
    );
  }
}