import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_effects.dart';
import 'app_typography.dart';

abstract final class AppTheme {
  static final light = _build(false);
  static final dark = _build(true);
  static ThemeData _build(bool dark) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: C.garudaNavy,
          brightness: dark ? Brightness.dark : Brightness.light,
        ).copyWith(
          primary: dark ? C.text : C.garudaNavy,
          onPrimary: dark ? C.garudaNavy : C.pureWhite,
          secondary: dark ? C.accent : C.teal,
          onSecondary: dark ? C.background : C.pureWhite,
          onSurface: dark ? C.text : C.darkText,
          onSurfaceVariant: dark ? C.muted : C.resumeBody,
          surface: dark ? C.background : C.pureWhite,
          surfaceContainerLow: dark
              ? const Color(0xff0c172e)
              : const Color(0xfff4f8fc),
          outline: dark ? const Color(0xff9caec4) : const Color(0xff64748b),
          outlineVariant: dark
              ? const Color(0xff283953)
              : const Color(0xffd8e1ec),
        );
    final base = ThemeData(
      colorScheme: scheme,
      fontFamily: AppFonts.body,
      scaffoldBackgroundColor: scheme.surface,
    );
    TextStyle heading(double size) => AppFonts.heading(
      TextStyle(
        fontSize: size,
        height: 1.16,
        fontWeight: FontWeight.w800,
        letterSpacing: -size * .023,
        color: scheme.primary,
      ),
    );
    TextStyle body(double size) => AppFonts.bodyStyle(
      TextStyle(fontSize: size, height: 1.56, color: scheme.onSurfaceVariant),
    );
    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size(48, 50)),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 21, vertical: 13),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      textStyle: WidgetStatePropertyAll(
        body(16).copyWith(height: 1.22, fontWeight: FontWeight.w700),
      ),
    );
    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        displayLarge: heading(76),
        headlineLarge: heading(40),
        headlineSmall: heading(24),
        titleLarge: heading(20),
        bodyLarge: body(18),
        bodyMedium: body(16),
        bodySmall: body(14),
      ),
      dividerColor: scheme.outlineVariant,
      dividerTheme: DividerThemeData(color: scheme.outlineVariant, space: 1),
      filledButtonTheme: FilledButtonThemeData(
        style: style.copyWith(
          side: AppEffects.outline(dark ? C.teal : C.accent),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: style.copyWith(
          side: AppEffects.outline(scheme.secondary, idle: scheme.outline),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: style.copyWith(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          ),
          side: AppEffects.outline(scheme.secondary),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size.square(48),
          foregroundColor: scheme.primary,
        ).copyWith(side: AppEffects.outline(scheme.secondary)),
      ),
    );
  }
}
