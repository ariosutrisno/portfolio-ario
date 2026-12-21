import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'native.dart' if (dart.library.js_interop) 'browser.dart' as platform;
import 'app_config.dart';
import 'bio_config.dart';

class MediaLibrary extends InheritedWidget {
  const MediaLibrary({super.key, required this.assets, required super.child});
  final Set<String> assets;
  static Set<String> of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<MediaLibrary>()?.assets ??
      const {};
  static List<String> gallery(Set<String> assets, String slug) {
    final cover = 'assets/gallery/$slug.png';
    final slides =
        assets
            .where(
              (path) =>
                  path.startsWith('assets/$slug-') && path.endsWith('.webp'),
            )
            .toList()
          ..sort();
    return [if (assets.contains(cover)) cover, ...slides];
  }

  @override
  bool updateShouldNotify(MediaLibrary oldWidget) => assets != oldWidget.assets;
}

abstract final class Contacts {
  static Map<String, Uri> links({
    String git = AppConfig.githubUrl,
    String linkedIn = AppConfig.linkedInUrl,
    String email = BioConfig.email,
    String phone = AppConfig.whatsapp,
  }) {
    final links = <String, Uri>{};
    for (final entry in {'GitHub': git, 'LinkedIn': linkedIn}.entries) {
      final uri = Uri.tryParse(entry.value);
      if (uri != null &&
          uri.scheme == 'https' &&
          uri.host.isNotEmpty &&
          !entry.value.contains(RegExp(r'\s'))) {
        links[entry.key] = uri;
      }
    }
    if (RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)) {
      links['Kirim Email'] = Uri(scheme: 'mailto', path: email);
    }
    if (RegExp(r'^[1-9]\d{7,14}$').hasMatch(phone)) {
      links['WhatsApp'] = Uri.https('wa.me', '/$phone');
    }
    return links;
  }

  static Uri? cv(Set<String> assets, {Uri? base}) {
    if (!assets.contains('assets/${AppConfig.cv}')) return null;
    // Flutter Web menempatkan aset di bawah direktori assets pada hasil build.
    return (base ??
            (kIsWeb
                ? Uri.base
                : Uri.parse('https://ariosutrisno.github.io/portfolio-ario/')))
        .resolve('assets/assets/${AppConfig.cv}');
  }

  static Future<void> open(
    BuildContext context,
    Uri uri, {
    bool download = false,
  }) async {
    try {
      if (await platform.openLink(uri, download: download)) return;
    } catch (_) {
      // Pengguna masih dapat menyalin tautan jika aplikasi tujuan tidak tersedia.
    }
    if (context.mounted) notify(context, 'Tautan tidak dapat dibuka.', uri);
  }

  static Future<void> copy(BuildContext context, String value) async {
    try {
      await Clipboard.setData(ClipboardData(text: value));
    } catch (_) {
      if (context.mounted) {
        notify(context, 'Tidak bisa menyalin. Periksa izin clipboard.');
      }
      return;
    }
    if (context.mounted) notify(context, 'Berhasil disalin.');
  }

  static void notify(BuildContext context, String text, [Uri? link]) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(text),
          action: link == null
              ? null
              : SnackBarAction(
                  label: 'Salin',
                  onPressed: () => copy(context, link.toString()),
                ),
        ),
      );
  }
}
