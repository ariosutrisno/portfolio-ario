import 'package:material_ui/material_ui.dart';

abstract final class C {
  static const garudaNavy = Color(0xFF002561);
  static const background = Color(0xff020617);
  static const text = Color(0xfff4f6f8);
  static const muted = Color(0xffcdd3da);
  static const accent = Color(0xff6ce3d6);
  static const darkText = Color(0xff0f172a);
  static const resumeBody = Color(0xff475569);
  static const pureWhite = Color(0xffffffff);
  static const teal = Color(0xff006E69);
}

extension SiteStyle on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  bool get night => colors.brightness == Brightness.dark;
  TextTheme get fonts => Theme.of(this).textTheme;
  double get scale => MediaQuery.textScalerOf(this).scale(16) / 16;
}
