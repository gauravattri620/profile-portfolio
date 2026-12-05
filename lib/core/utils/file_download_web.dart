import 'package:web/web.dart' as web;

Future<void> downloadFile(String path, String fileName) async {
  final anchor = web.HTMLAnchorElement()
    ..href = path
    ..download = fileName
    ..style.display = 'none';
  web.document.body?.append(anchor);
  anchor.click();
  anchor.remove();
}
