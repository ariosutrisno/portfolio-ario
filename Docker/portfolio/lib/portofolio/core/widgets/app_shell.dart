import 'package:material_ui/material_ui.dart';

import '../responsive/app_layout.dart';
import '../responsive/responsive_context.dart';

/// Posisikan konten di tengah dan batasi lebarnya.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final availableWidth = box.maxWidth.isFinite
          ? box.maxWidth
          : context.screenWidth;
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppLayout.maxContentWidth,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppLayout.gutter(availableWidth),
            ),
            child: child,
          ),
        ),
      );
    },
  );
}
