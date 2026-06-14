import 'package:url_launcher/url_launcher.dart';

class ResumeHelper {
  static Future<void> downloadResume() async {
    await launchUrl(
      Uri.parse('/resume.pdf'),
      mode: LaunchMode.externalApplication,
    );
  }
}