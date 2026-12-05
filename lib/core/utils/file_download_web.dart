import 'dart:ui_web' as ui_web;

import 'package:web/web.dart' as web;

Future<void> downloadAsset(String assetPath, String fileName) async {
  final anchor = web.HTMLAnchorElement()
    ..href = ui_web.assetManager.getAssetUrl(assetPath)
    ..download = fileName
    ..style.display = 'none';
  web.document.body?.append(anchor);
  anchor.click();
  anchor.remove();
}
