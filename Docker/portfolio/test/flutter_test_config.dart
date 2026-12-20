import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  // Runner browser sudah memuat font melalui FontManifest.
  if (kIsWeb) {
    await testMain();
    return;
  }
  TestWidgetsFlutterBinding.ensureInitialized();
  // Ukur teks memakai font yang sama dengan aplikasi.
  for (final entry in {'DM Sans': 'DMSans', 'Manrope': 'Manrope'}.entries) {
    final loader = FontLoader(entry.key)
      ..addFont(rootBundle.load('assets/fonts/${entry.value}-Variable.ttf'));
    await loader.load();
  }
  final icons = FontLoader('MaterialIcons')
    ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await icons.load();
  await testMain();
}
