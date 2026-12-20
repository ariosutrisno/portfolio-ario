import 'package:material_ui/material_ui.dart';

abstract final class AppEffects {
  // Gunakan garis tegas agar fokus tidak bergantung pada perubahan warna latar.
  static WidgetStateProperty<BorderSide?> outline(Color focus, {Color? idle}) =>
      WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.focused)
            ? BorderSide(color: focus, width: 3)
            : idle == null
            ? BorderSide.none
            : BorderSide(color: idle),
      );
}
