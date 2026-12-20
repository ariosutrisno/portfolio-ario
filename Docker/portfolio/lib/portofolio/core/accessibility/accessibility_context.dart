import 'package:material_ui/material_ui.dart';

/// Pengaturan aksesibilitas untuk animasi dan navigasi.
extension AccessibilityContext on BuildContext {
  /// Ikuti preferensi gerakan dari perangkat.
  bool get prefersReducedMotion =>
      MediaQuery.maybeOf(this)?.disableAnimations ?? false;

  /// Lewati animasi jika pengguna mengurangi gerakan.
  Duration accessibleDuration(Duration preferred) =>
      prefersReducedMotion ? Duration.zero : preferred;
}
