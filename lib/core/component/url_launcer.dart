import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../style/color/colors_app.dart';

class UrlLauncer {
  Future<void> launchInBrowser(Uri url, BuildContext context) async {
    try {
      if (!await launchUrl(url, mode: LaunchMode.inAppBrowserView)) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Gagal membuka file'),
              backgroundColor: ColorsApp.error,
            ),
          );
        }
        throw Exception('Could not launch $url');
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal membuka file'),
            backgroundColor: ColorsApp.error,
          ),
        );
      }
    }
  }
}
