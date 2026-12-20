import 'dart:io';

import 'package:flutter/services.dart';

const _channel = MethodChannel('portofolio/links');
bool get _mobile => Platform.isAndroid || Platform.isIOS;
File? get _desktopPreferences {
  final env = Platform.environment;
  final root = Platform.isWindows
      ? env['APPDATA']
      : env['XDG_CONFIG_HOME'] ??
            (env['HOME'] == null ? null : '${env['HOME']}/.config');
  return root == null ? null : File('$root/portfolio-ario/theme');
}

Future<bool> readDark() async {
  if (_mobile) return await _channel.invokeMethod<bool>('readDark') ?? false;
  final file = _desktopPreferences;
  return file != null &&
      await file.exists() &&
      await file.readAsString() == 'dark';
}

Future<void> writeDark(bool dark) async {
  if (_mobile) {
    await _channel.invokeMethod<void>('writeDark', dark);
    return;
  }
  final file = _desktopPreferences;
  if (file == null) {
    throw const FileSystemException('Konfigurasi tidak tersedia');
  }
  await file.parent.create(recursive: true);
  await file.writeAsString(dark ? 'dark' : 'light');
}

Future<bool> openLink(Uri uri, {bool download = false}) async {
  if (_mobile) {
    return await _channel.invokeMethod<bool>('openLink', uri.toString()) ??
        false;
  }
  if (Platform.isLinux || Platform.isMacOS || Platform.isWindows) {
    final command = Platform.isWindows
        ? 'rundll32.exe'
        : Platform.isMacOS
        ? 'open'
        : 'xdg-open';
    final result = await Process.run(command, [
      if (Platform.isWindows) 'url.dll,FileProtocolHandler',
      uri.toString(),
    ]);
    return result.exitCode == 0;
  }
  return false;
}
