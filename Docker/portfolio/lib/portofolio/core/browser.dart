import 'package:web/web.dart' as web;

const _key = 'ario.theme';
Future<bool> readDark() async =>
    web.window.localStorage.getItem(_key) == 'dark';
Future<void> writeDark(bool dark) async {
  web.document.documentElement?.setAttribute(
    'data-theme',
    dark ? 'dark' : 'light',
  );
  web.window.localStorage.setItem(_key, dark ? 'dark' : 'light');
}

Future<bool> openLink(Uri uri, {bool download = false}) async {
  final link = web.HTMLAnchorElement()
    ..href = uri.toString()
    ..rel = 'noopener noreferrer';
  if (download) {
    link.download = uri.pathSegments.last;
  } else if (uri.scheme != 'mailto') {
    link.target = '_blank';
  }
  link.click();
  return true;
}
