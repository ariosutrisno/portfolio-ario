/// Batas lebar layar untuk tata letak responsif.
abstract final class AppBreakpoints {
  static const double tiny = 320;
  static const double compact = 680;
  static const double medium = 1000;
  static const double expanded = 1240;
  static const double large = 1440;
  static const double wide = 1920;

  // Batas lebar berdasarkan fungsi komponen.
  static const double navigation = medium;
  static const double splitContent = medium;
  static const double hero = medium;
  static const double footer = 820;
}

/// Gunakan lebar layar dalam piksel logis.
enum ScreenClass { tiny, compact, medium, expanded, large, ultraWide }
