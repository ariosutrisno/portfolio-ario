import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/app_config.dart';
import '../../core/design_system.dart';
import '../../core/site.dart';

enum DocumentStyle {
  resume(
    'assets/resume.png',
    Color(0xff031428),
    Colors.white,
    Color(0xff24f4f5),
  ),
  cv('assets/cv.png', Colors.white, Color(0xff06142e), Color(0xff00484e));

  const DocumentStyle(this.photo, this.paper, this.ink, this.accent);
  final String photo;
  final Color paper, ink, accent;
}

class DocumentView extends StatelessWidget {
  const DocumentView({super.key, required this.style, required this.content});
  final DocumentStyle style;
  final Widget Function(DocumentLayout layout) content;

  @override
  Widget build(BuildContext context) {
    final pdf = Contacts.cv(MediaLibrary.of(context));
    return Scaffold(
      backgroundColor: context.colors.surfaceContainerLow,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: const BackButton(),
        actions: [
          if (pdf != null && style == DocumentStyle.cv)
            IconButton(
              tooltip: 'Unduh CV',
              icon: const Icon(Icons.download_outlined),
              onPressed: () => Contacts.open(context, pdf, download: true),
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: DocumentLayout.width),
              child: LayoutBuilder(
                builder: (context, box) {
                  final layout = DocumentLayout(
                    style,
                    box.maxWidth,
                    context.scale,
                  );
                  return ColoredBox(
                    color: style.paper,
                    child: SelectionArea(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _DocumentPhoto(layout),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: layout.margin,
                            ),
                            child: content(layout),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Skala mengikuti lebar desain asli. Teks isi tetap terbaca di ponsel.
class DocumentLayout {
  DocumentLayout(this.style, this.available, this.textScale);
  final DocumentStyle style;
  final double available, textScale;
  static const width = 1055.0;
  static const teal = Color(0xff028c86);
  bool get twoColumns => available >= 790 * math.max(1, textScale);
  bool get compact => available < 580 * textScale;
  double get margin => math.max(16, px(style == DocumentStyle.cv ? 37 : 69));
  double px(double size) => size * available / width;
  SizedBox gap(double height) =>
      SizedBox(height: math.max(height * .55, px(height)));

  TextStyle font(
    double size, {
    double minimum = 15,
    FontWeight weight = FontWeight.w500,
    Color? color,
    double height = 1.2,
    double tracking = 0,
  }) => TextStyle(
    inherit: false,
    fontFamily: AppFonts.body,
    fontFamilyFallback: AppFonts.fallbacks,
    fontSize: math.max(minimum, px(size)),
    fontWeight: weight,
    color: color ?? style.ink,
    height: height,
    letterSpacing: px(tracking),
  );

  Widget heading(String label, TextStyle textStyle) =>
      Semantics(header: true, child: Text(label, style: textStyle));

  Widget identity() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      heading(
        AppConfig.name,
        font(
          style == DocumentStyle.cv ? 121 : 125,
          minimum: 30,
          height: compact ? 1 : .92,
          weight: FontWeight.w900,
          tracking: -3,
        ),
      ),
      if (compact) gap(5),
      Text(
        AppConfig.publicRole,
        style: font(
          style == DocumentStyle.cv ? 43 : 41,
          minimum: 18,
          weight: style == DocumentStyle.cv ? FontWeight.w700 : FontWeight.w500,
          color: style == DocumentStyle.cv
              ? style.ink
              : const Color(0xffe3e9f0),
        ),
      ),
    ],
  );

  Widget github(BuildContext context) {
    final url = Contacts.links()['GitHub'];
    if (url == null) return const SizedBox.shrink();
    return TextButton(
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        alignment: Alignment.centerLeft,
        foregroundColor: style.ink,
        minimumSize: const Size(48, 48),
        side: BorderSide.none,
      ),
      onPressed: () => Contacts.open(context, url),
      child: Text('${url.host}${url.path}', style: font(29, minimum: 16)),
    );
  }
}

class _DocumentPhoto extends StatelessWidget {
  const _DocumentPhoto(this.layout);
  final DocumentLayout layout;

  @override
  Widget build(BuildContext context) {
    final style = layout.style;
    // Tampilkan hanya foto di atas judul dari masing-masing referensi.
    return SizedBox(
      height: layout.px(style == DocumentStyle.cv ? 343 : 355),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            style.photo,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            excludeFromSemantics: true,
            errorBuilder: (_, _, _) => Center(
              child: Icon(
                Icons.flight,
                color: style.accent,
                size: layout.px(100),
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [style.paper.withValues(alpha: 0), style.paper],
                stops: [style == DocumentStyle.cv ? .75 : .83, 1],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
