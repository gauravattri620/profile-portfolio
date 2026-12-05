import 'package:url_launcher/url_launcher.dart';

Future<void> downloadFile(String path, String fileName) =>
    launchUrl(Uri.parse(path));
