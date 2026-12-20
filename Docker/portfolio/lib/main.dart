import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'portofolio/app.dart';
import 'portofolio/core/native.dart'
    if (dart.library.js_interop) 'portofolio/core/browser.dart'
    as platform;

Future<void> main() async {
  final binding = WidgetsFlutterBinding.ensureInitialized();
  // Pertahankan pohon aksesibilitas selama aplikasi web terbuka.
  if (kIsWeb) binding.ensureSemantics();
  final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
  var dark = false;
  try {
    dark = await platform.readDark();
  } catch (_) {
    // Penyimpanan browser bisa diblokir dalam mode privat.
  }
  runApp(
    PortfolioApp(
      initialDark: dark,
      assets: manifest.listAssets().toSet(),
      saveTheme: platform.writeDark,
    ),
  );
}
