import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_strings.dart';

class LinkLauncher {
  static Future<void> openUrl(String url) async {
    final uri = Uri.parse(url);
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched) debugPrint('${AppStrings.debugCouldNotLaunch} $url');
  }

  static Future<void> openEmail(String email, {String subject = AppStrings.projectInquirySubject}) async {
    final uri = Uri(scheme: 'mailto', path: email, queryParameters: {'subject': subject});
    final launched = await launchUrl(uri);
    if (!launched) debugPrint('${AppStrings.debugCouldNotOpenEmailClient} $email');
  }
}
