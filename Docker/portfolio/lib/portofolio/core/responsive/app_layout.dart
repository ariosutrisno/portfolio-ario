import 'app_breakpoints.dart';

/// Ukuran dan jarak antarkomponen.
abstract final class AppLayout {
  static const double minSupportedWidth = 240;
  static const double maxContentWidth = 1240;
  static const double tinyGutter = 12;
  static const double mobileGutter = 15;
  static const double desktopGutter = 24;
  static const double mobileHeaderHeight = 68;
  static const double desktopHeaderHeight = 78;

  /// Sisakan ruang di kedua sisi konten.
  static double gutter(double width) {
    if (width <= AppBreakpoints.tiny) return tinyGutter;
    if (width <= AppBreakpoints.compact) return mobileGutter;
    return desktopGutter;
  }

  static double headerHeight(double width) => width <= AppBreakpoints.compact
      ? mobileHeaderHeight
      : desktopHeaderHeight;

  /// Sesuaikan jarak antarbagian dengan lebar layar.
  static double sectionSpace(double width) {
    if (width <= AppBreakpoints.tiny) return 72;
    if (width <= AppBreakpoints.compact) return 82;
    if (width <= AppBreakpoints.medium) return 96;
    return 120;
  }

  /// Hitung jumlah kolom yang muat.
  static int gridColumns(
    double width, {
    int compact = 1,
    int medium = 2,
    int expanded = 3,
  }) {
    if (width > AppBreakpoints.expanded) return expanded;
    if (width > AppBreakpoints.compact) return medium;
    return compact;
  }
}
