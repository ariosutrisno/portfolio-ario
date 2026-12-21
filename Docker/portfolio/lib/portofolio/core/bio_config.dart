/// Ubah biodata di sini untuk semua halaman.
abstract final class BioConfig {
  static const name = 'Ario Sutrisno';
  static const email = 'sutrisnoario@gmail.com';
  static const location = 'Bekasi, Jawa Barat, Indonesia';
  static const nationality = 'Indonesia';

  /// Ambil inisial dari kata pertama dan terakhir.
  static String get initials => initialsFor(name);

  static String initialsFor(String value) {
    final words = value
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList(growable: false);

    if (words.isEmpty) return '';
    if (words.length == 1) {
      final word = words.first;
      return word.substring(0, word.length >= 2 ? 2 : 1).toUpperCase();
    }

    return '${words.first[0]}${words.last[0]}'.toUpperCase();
  }
}
