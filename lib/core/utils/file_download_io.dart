import 'dart:io';
import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> downloadAsset(String assetPath, String fileName) async {
  final bytes = await rootBundle.load(assetPath);

  if (Platform.isAndroid || Platform.isIOS) {
    final file = await _write(await getTemporaryDirectory(), fileName, bytes);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        sharePositionOrigin: _screenCenter(),
      ),
    );
    return;
  }

  final directory =
      await getDownloadsDirectory() ?? await getApplicationDocumentsDirectory();
  final file = await _write(directory, fileName, bytes);
  await launchUrl(Uri.file(file.path));
}

Future<File> _write(Directory directory, String fileName, ByteData bytes) =>
    File('${directory.path}${Platform.pathSeparator}$fileName').writeAsBytes(
      bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes),
      flush: true,
    );

Rect _screenCenter() {
  final view = PlatformDispatcher.instance.implicitView;
  if (view == null) return Rect.zero;
  final size = view.physicalSize / view.devicePixelRatio;
  return Rect.fromCenter(center: size.center(Offset.zero), width: 1, height: 1);
}
