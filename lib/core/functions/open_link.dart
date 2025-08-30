import 'dart:developer';

import 'package:url_launcher/url_launcher.dart';

Future<void> openLink(String url) async {
  final Uri uri = Uri.parse(url);

  try {
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
      // externalApplication = يفتح بالمتصفح أو التطبيق المناسب
    } else {
      throw 'Could not launch $url';
    }
  } catch (e) {
    log(e.toString());
  }
}
