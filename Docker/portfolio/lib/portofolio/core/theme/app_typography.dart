import 'package:material_ui/material_ui.dart';

import '../responsive/app_breakpoints.dart';
import '../responsive/app_layout.dart';

/// Font utama dan cadangan.
abstract final class AppFonts {
  static const body = 'DM Sans';
  static const display = 'Manrope';
  static const fallbacks = <String>[
    'Segoe UI',
    'Roboto',
    'Helvetica Neue',
    'Arial',
    'sans-serif',
  ];

  static TextStyle bodyStyle([TextStyle? source]) =>
      (source ?? const TextStyle()).copyWith(
        fontFamily: body,
        fontFamilyFallback: fallbacks,
      );

  static TextStyle heading([TextStyle? source]) => (source ?? const TextStyle())
      .copyWith(fontFamily: display, fontFamilyFallback: fallbacks);
}

/// Ukuran judul mengikuti lebar layar dalam batas tertentu.
abstract final class AppTypeScale {
  /// Batasi ukuran teks antara nilai minimum dan maksimum.
  static double fluid(
    double width, {
    required double minimum,
    required double maximum,
    double from = AppLayout.minSupportedWidth,
    double to = AppBreakpoints.large,
  }) {
    final safeWidth = width.isFinite ? width : AppLayout.maxContentWidth;
    final progress = ((safeWidth - from) / (to - from)).clamp(0.0, 1.0);
    return minimum + (maximum - minimum) * progress;
  }

  static double hero(double width) => width <= AppBreakpoints.compact
      ? fluid(width, minimum: 38, maximum: 44, to: AppBreakpoints.compact)
      : fluid(width, minimum: 48, maximum: 86, from: AppBreakpoints.compact);
}
