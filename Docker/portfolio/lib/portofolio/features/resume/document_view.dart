import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/app_config.dart';
import '../../core/bio_config.dart';
import '../../core/design_system.dart';
import '../../core/site.dart';

enum DocumentStyle {
  resume(
    'assets/resume.png',
    Color(0xff031428),
    Colors.white,
    Color(0xff50e4e8),
  ),
  cv('assets/cv.png', Colors.white, Color(0xff06142e), Color(0xff006967));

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

// Jaga jarak baca saat dokumen menyempit atau teks diperbesar.
class DocumentLayout {
  DocumentLayout(this.style, this.available, this.textScale);
  final DocumentStyle style;
  final double available, textScale;
  static const width = 1055.0;
  bool get twoColumns => available >= 790 * math.max(1, textScale);
  double get margin =>
      math.max(18, px(style == DocumentStyle.cv || available < 600 ? 60 : 76));
  double px(double size) => size * available / width;
  double space(double size) => math.max(size * .76, px(size));
  SizedBox gap(double height) => SizedBox(height: space(height));

  Color get secondary => style == DocumentStyle.cv
      ? const Color(0xff35495d)
      : const Color(0xffcedceb);

  TextStyle font(
    double size, {
    double minimum = 16,
    FontWeight weight = FontWeight.w500,
    Color? color,
    double height = 1.45,
    double tracking = 0,
  }) => TextStyle(
    inherit: false,
    fontFamily: AppFonts.body,
    fontFamilyFallback: AppFonts.fallbacks,
    fontSize: math.max(minimum, px(size)),
    fontWeight: weight,
    color: color ?? style.ink,
    height: height,
    letterSpacing: space(tracking),
  );

  Widget paragraph(String value) => Text(
    value,
    style: font(19, weight: FontWeight.w400, color: secondary, height: 1.62),
  );

  Widget heading(String label, TextStyle textStyle) =>
      Semantics(header: true, child: Text(label, style: textStyle));

  Widget title(String value) => heading(
    value,
    font(
      25,
      minimum: 20,
      weight: FontWeight.w800,
      height: 1.32,
    ).copyWith(fontFamily: AppFonts.display),
  );

  Widget rule() =>
      Container(height: 1, color: style.accent.withValues(alpha: .27));

  Widget section(String label, {IconData? icon, bool first = false}) => Padding(
    padding: EdgeInsets.only(top: first ? 0 : space(52), bottom: space(24)),
    child: LayoutBuilder(
      builder: (context, box) {
        final showIcon = icon != null && box.maxWidth >= 265 * textScale;
        final iconSize = space(26);
        final inset = showIcon ? iconSize + 12 : 0.0;
        return Row(
          children: [
            if (showIcon) ...[
              Icon(icon, color: style.accent, size: iconSize),
              const SizedBox(width: 12),
            ],
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: box.maxWidth - inset),
              child: heading(
                label,
                font(
                  21,
                  minimum: 16,
                  color: style.accent,
                  weight: FontWeight.w800,
                  tracking: 1.6,
                  height: 1.4,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 18),
                child: rule(),
              ),
            ),
          ],
        );
      },
    ),
  );

  Widget identity(BuildContext context) {
    final links = Contacts.links();
    final email = links['Kirim Email'];
    final linkedIn = links['LinkedIn'];
    final spaceForText = (available - margin * 2) / textScale;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        gap(16),
        Row(
          children: [
            Container(width: space(52), height: 2, color: style.accent),
            const SizedBox(width: 16),
            Expanded(
              child: heading(
                style == DocumentStyle.cv ? 'CURRICULUM VITAE' : 'RESUME',
                font(
                  19,
                  minimum: 14,
                  tracking: 3.5,
                  weight: FontWeight.w800,
                  color: style.accent,
                ),
              ),
            ),
          ],
        ),
        gap(16),
        heading(
          AppConfig.name,
          font(
            94,
            minimum: 42,
            height: 1.15,
            weight: FontWeight.w800,
          ).copyWith(fontFamily: AppFonts.display, letterSpacing: -px(3)),
        ),
        gap(14),
        Text(
          AppConfig.roleLines(spaceForText),
          style: font(26, minimum: 18, weight: FontWeight.w600, height: 1.5),
        ),
        gap(22),
        Row(
          children: [
            Icon(Icons.location_on_outlined, color: secondary, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                BioConfig.location,
                style: font(18, color: secondary),
              ),
            ),
          ],
        ),
        gap(6),
        Wrap(
          spacing: space(32),
          children: [
            if (email != null)
              _link(context, BioConfig.email, email, email: true),
            Wrap(
              spacing: space(32),
              children: [
                if (linkedIn != null) _link(context, 'LinkedIn', linkedIn),
                _link(
                  context,
                  'Website Portfolio',
                  Uri.parse(AppConfig.website),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget position(Position job) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        job.period,
        style: font(
          17,
          minimum: 15,
          color: style.accent,
          weight: FontWeight.w700,
          tracking: .4,
        ),
      ),
      gap(9),
      title(job.company),
      gap(10),
      Text(job.role, style: font(20, minimum: 17, weight: FontWeight.w600)),
      if (job == AppConfig.current) ...[
        gap(4),
        Text(job.unit, style: font(18, color: secondary)),
      ],
    ],
  );

  Widget _link(
    BuildContext context,
    String label,
    Uri url, {
    bool email = false,
  }) => TextButton(
    style: TextButton.styleFrom(
      padding: EdgeInsets.zero,
      alignment: Alignment.centerLeft,
      foregroundColor: style.accent,
      minimumSize: const Size(48, 48),
      side: BorderSide.none,
    ),
    onPressed: () => Contacts.open(context, url),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          email ? Icons.mail_outline : Icons.north_east,
          size: 18,
          color: style.accent,
        ),
        const SizedBox(width: 9),
        Flexible(
          child: Text(
            label,
            style: font(18, color: style.accent, weight: FontWeight.w700),
          ),
        ),
      ],
    ),
  );

  Widget github(BuildContext context) {
    final url = Contacts.links()['GitHub'];
    if (url == null) return const SizedBox.shrink();
    return _link(context, '${url.host}${url.path}', url);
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
