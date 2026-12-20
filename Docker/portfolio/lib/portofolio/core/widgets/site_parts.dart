import 'package:material_ui/material_ui.dart';

import '../design_system.dart';
import '../site.dart';

class SiteImage extends StatelessWidget {
  const SiteImage(
    this.path,
    this.label, {
    super.key,
    required this.fallback,
    this.fit = BoxFit.contain,
  });
  final String path, label;
  final Widget fallback;
  final BoxFit fit;
  @override
  Widget build(BuildContext context) => MediaLibrary.of(context).contains(path)
      ? Image.asset(
          path,
          semanticLabel: label,
          fit: fit,
          alignment: Alignment.topCenter,
          errorBuilder: (_, _, _) => fallback,
        )
      : fallback;
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.label});
  final String title;
  final String? label;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (label != null) ...[
        Text(
          label!,
          style: context.fonts.bodyMedium?.copyWith(
            color: context.colors.secondary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
      ],
      Semantics(
        header: true,
        child: Text(
          title,
          style: context.fonts.headlineLarge?.copyWith(
            fontSize: context.isCompact ? 30 : 40,
          ),
        ),
      ),
    ],
  );
}

class SectionSplit extends StatelessWidget {
  const SectionSplit(
    this.left,
    this.right, {
    super.key,
    this.leftFlex = 4,
    this.gap = 54,
    this.center = false,
    this.minWidth = 800,
  });
  final Widget left, right;
  final int leftFlex;
  final double gap, minWidth;
  final bool center;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      if (box.maxWidth < minWidth * context.scale.clamp(1, 1.6)) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [left, const SizedBox(height: 28), right],
        );
      }
      return Row(
        crossAxisAlignment: center
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          Expanded(flex: leftFlex, child: left),
          SizedBox(width: gap),
          Expanded(flex: 10 - leftFlex, child: right),
        ],
      );
    },
  );
}

class FlowGrid extends StatelessWidget {
  const FlowGrid({
    super.key,
    required this.children,
    required this.minWidth,
    this.limit = 3,
    this.gap = 28,
  });
  final List<Widget> children;
  final double minWidth, gap;
  final int limit;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final count =
          ((box.maxWidth + gap) /
                  (minWidth * context.scale.clamp(1, 1.7) + gap))
              .floor()
              .clamp(1, limit);
      final width = (box.maxWidth - gap * (count - 1)) / count;
      return Wrap(
        spacing: gap,
        runSpacing: gap + 8,
        children: [
          for (final item in children) SizedBox(width: width, child: item),
        ],
      );
    },
  );
}
