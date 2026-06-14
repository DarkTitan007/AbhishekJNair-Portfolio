import 'package:abhishek_portfolio/core/utils/scroll_helper.dart';
import 'package:abhishek_portfolio/core/utils/section_keys.dart';


class ContactHelper {
  static Future<void> goToContact() async {
    await ScrollHelper.scrollTo(
      SectionKeys.contact,
    );
  }
}