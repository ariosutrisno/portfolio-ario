import 'package:material_ui/material_ui.dart';

import '../bio_config.dart';
import '../theme/app_colors.dart';

/// Tahun hak cipta mengikuti tahun berjalan.
class AppCopyright extends StatelessWidget {
  const AppCopyright({super.key, this.textAlign});

  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) => Text(
    '© ${DateTime.now().year} ${BioConfig.name}. All rights reserved.',
    textAlign: textAlign,
    style: context.fonts.bodySmall,
  );
}
