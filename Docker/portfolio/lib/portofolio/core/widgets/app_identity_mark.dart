import 'package:material_ui/material_ui.dart';

import '../bio_config.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

class AppIdentityMark extends StatelessWidget {
  const AppIdentityMark({super.key, this.showName = true});
  final bool showName;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Semantics(
        label: showName ? null : BioConfig.name,
        excludeSemantics: true,
        child: Container(
          width: 42,
          height: 42,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: context.colors.primary,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(11),
              bottomRight: Radius.circular(11),
              topRight: Radius.circular(3),
              bottomLeft: Radius.circular(3),
            ),
          ),
          child: Text(
            BioConfig.initials,
            textScaler: TextScaler.noScaling,
            style: TextStyle(
              fontFamily: AppFonts.display,
              fontSize: 19,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
              color: context.colors.onPrimary,
            ),
          ),
        ),
      ),
      if (showName) ...[
        const SizedBox(width: 12),
        Flexible(child: Text(BioConfig.name, style: context.fonts.titleLarge)),
      ],
    ],
  );
}
