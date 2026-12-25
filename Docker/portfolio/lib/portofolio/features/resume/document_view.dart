import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/app_config.dart';
import '../../core/bio_config.dart';
import '../../core/design_system.dart';
import '../../core/site.dart';

enum DocumentStyle {
  resume(Color(0xff007e83)),
  cv(Color(0xff006967));

  const DocumentStyle(this.accent);

  final Color accent;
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
              constraints: BoxConstraints(
                maxWidth: style == DocumentStyle.resume
                    ? 840
                    : DocumentLayout.width,
              ),
              child: LayoutBuilder(
                builder: (context, box) {
                  final layout = DocumentLayout(
                    style,
                    box.maxWidth,
                    context.scale,
                  );
                  return ColoredBox(
                    color: Colors.white,
                    child: SelectionArea(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: layout.margin,
                            ),
                            child: content(layout),
                          ),
                          Image.asset(
                            'assets/documents/${style.name}-footer.png',
                            width: box.maxWidth,
                            fit: BoxFit.fitWidth,
                            excludeFromSemantics: true,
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
  double get margin => math.max(18, px(46));
  double px(double size) => size * available / width;
  double space(double size) => math.max(size * .76, px(size));
  SizedBox gap(double height) => SizedBox(height: space(height));

  TextStyle font(
    double size, {
    double minimum = 16,
    FontWeight weight = FontWeight.w500,
    double height = 1.45,
    double tracking = 0,
  }) => TextStyle(
    inherit: false,
    fontFamily: AppFonts.body,
    fontFamilyFallback: AppFonts.fallbacks,
    fontSize: math.max(minimum, px(size)),
    fontWeight: weight,
    color: Colors.black,
    height: height,
    letterSpacing: space(tracking),
  );

  Widget paragraph(String value) =>
      Text(value, style: font(18, weight: FontWeight.w400, height: 1.58));

  Widget heading(String label, TextStyle textStyle) =>
      Semantics(header: true, child: Text(label, style: textStyle));

  Widget title(String value) => heading(
    value,
    font(
      24,
      minimum: 19,
      weight: FontWeight.w800,
      height: 1.32,
    ).copyWith(fontFamily: AppFonts.display),
  );

  Widget rule() =>
      Container(height: 1, color: style.accent.withValues(alpha: .27));

  Widget section(String label, {required IconData icon, bool first = false}) {
    final cv = style == DocumentStyle.cv;
    final headingStyle = font(20, minimum: 16, weight: FontWeight.w800);
    final showIcon = available / textScale >= 300;
    return Padding(
      padding: EdgeInsets.only(top: first ? 0 : space(32), bottom: space(15)),
      child: Row(
        children: [
          if (!cv && showIcon)
            Container(
              width: space(46),
              height: space(46),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [const Color(0xff079eaa), style.accent],
                ),
              ),
              child: Icon(icon, color: Colors.white, size: space(25)),
            ),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: space(12),
                vertical: space(8),
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: cv
                      ? [
                          const Color(0xff053c48),
                          style.accent,
                          const Color(0xffa8d4d6),
                        ]
                      : [const Color(0xffd4e6e7), const Color(0xfff8fafb)],
                  stops: cv ? const [0, .76, 1] : null,
                ),
                borderRadius: cv
                    ? const BorderRadius.only(
                        topLeft: Radius.circular(14),
                        bottomRight: Radius.circular(26),
                      )
                    : const BorderRadius.horizontal(right: Radius.circular(14)),
              ),
              child: Row(
                children: [
                  if (cv && showIcon) ...[
                    Icon(icon, color: Colors.white, size: space(24)),
                    SizedBox(width: space(10)),
                  ],
                  Expanded(
                    child: heading(
                      label,
                      cv
                          ? headingStyle.copyWith(color: Colors.white)
                          : headingStyle,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget identity(BuildContext context) {
    final links = Contacts.links();
    final email = links['Kirim Email'];
    final linkedIn = links['LinkedIn'];
    final cv = style == DocumentStyle.cv;
    final innerWidth = available - margin * 2;
    final wide = innerWidth / textScale >= 535;
    final showArtwork = innerWidth / textScale >= 285;
    final roleStyle = font(
      23,
      minimum: 16,
      weight: FontWeight.w600,
      height: 1.36,
    );
    final label = cv ? 'CURRICULUM VITAE' : 'RESUME';
    final nameStyle = font(
      72,
      minimum: 37,
      height: 1.02,
      weight: FontWeight.w900,
    ).copyWith(fontFamily: AppFonts.display, letterSpacing: -px(1.5));
    final documentName = heading(
      AppConfig.name.toUpperCase().replaceFirst(' ', '\n'),
      nameStyle,
    );
    final documentLabel = heading(
      label,
      font(19, minimum: 14, tracking: cv ? 3 : 1.8, weight: FontWeight.w800),
    );
    final identity = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!cv || !wide) ...[documentLabel, gap(18)],
        documentName,
      ],
    );
    // Baurkan langit dengan latar putih di sisi teks.
    final photo = Image.asset(
      'assets/documents/wing-clouds.png',
      width: double.infinity,
      fit: BoxFit.fitWidth,
      excludeFromSemantics: true,
    );
    final artwork = ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) => const LinearGradient(
        colors: [Colors.transparent, Colors.white],
        stops: [0, .32],
      ).createShader(bounds),
      child: ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (bounds) => LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            if (cv && wide) Colors.transparent,
            Colors.white,
            Colors.white,
            Colors.transparent,
          ],
          stops: [if (cv && wide) 0, cv && wide ? .13 : 0, .7, 1],
        ).createShader(bounds),
        child: photo,
      ),
    );
    final contacts = [
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.location_on, color: style.accent, size: 19),
          const SizedBox(width: 7),
          Flexible(
            child: Text(BioConfig.location, style: font(17, minimum: 15)),
          ),
        ],
      ),
      if (email != null)
        _link(context, BioConfig.email, email, icon: Icons.mail_outline),
      _link(
        context,
        'Portofolio',
        Uri.parse(AppConfig.website),
        icon: Icons.language,
      ),
      if (linkedIn != null) _link(context, 'LinkedIn', linkedIn),
    ];
    final role = Text(
      AppConfig.roleLines(
        wide && !cv ? innerWidth * .55 / textScale : innerWidth / textScale,
        fontSize: roleStyle.fontSize!,
      ),
      style: roleStyle,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (wide || !showArtwork) gap(26),
        if (wide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 56, child: identity),
              Expanded(
                flex: 44,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (cv) ...[documentLabel, gap(16)],
                    Transform.translate(
                      offset: Offset(margin, cv ? 0 : -space(26)),
                      child: SizedBox(width: innerWidth * .44, child: artwork),
                    ),
                  ],
                ),
              ),
            ],
          )
        else ...[
          if (showArtwork)
            SizedBox(
              height: available / 2,
              child: OverflowBox(
                minWidth: available,
                maxWidth: available,
                child: ShaderMask(
                  blendMode: BlendMode.dstIn,
                  shaderCallback: (bounds) => const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.white, Colors.transparent],
                    stops: [.76, 1],
                  ).createShader(bounds),
                  child: photo,
                ),
              ),
            ),
          identity,
        ],
        gap(12),
        if (wide && !cv)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 53, child: role),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: space(18)),
                  child: VerticalDivider(
                    width: 1,
                    color: style.accent.withValues(alpha: .4),
                  ),
                ),
                Expanded(
                  flex: 47,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: contacts,
                  ),
                ),
              ],
            ),
          )
        else ...[
          role,
          gap(18),
          if (cv) rule(),
          gap(10),
          Wrap(spacing: space(22), runSpacing: space(4), children: contacts),
        ],
        gap(16),
      ],
    );
  }

  // Satu jalur pengalaman dengan titik untuk setiap perusahaan.
  Widget timeline(List<Widget> entries) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final (index, entry) in entries.indexed)
        Stack(
          children: [
            if (index < entries.length - 1)
              Positioned(
                left: 5,
                top: 12,
                bottom: 0,
                child: Container(
                  width: 1.4,
                  color: style.accent.withValues(alpha: .55),
                ),
              ),
            Positioned(
              left: 0,
              top: 9,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: style.accent,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: space(27),
                bottom: index < entries.length - 1 ? space(25) : 0,
              ),
              child: entry,
            ),
          ],
        ),
    ],
  );

  // Ikon teknologi berasal dari desain pilihan pengguna dan Devicon.
  Widget skillGrid() {
    const items = [
      ('flutter', 'Flutter'),
      ('laravel', 'Laravel'),
      ('api', 'REST API'),
      ('mysql', 'MySQL'),
      ('excel', 'Microsoft Excel'),
      ('office', 'Microsoft Office'),
      ('chatgpt', 'ChatGPT'),
      ('php', 'PHP'),
      ('dart', 'Dart'),
      ('javascript', 'JavaScript'),
      ('git', 'Git'),
      ('github', 'GitHub'),
      ('gitlab', 'GitLab'),
      ('docker', 'Docker'),
      ('vscode', 'Visual Studio Code'),
      ('codex', 'OpenAI Codex'),
      ('analytics', 'Analisis data'),
      ('report', 'Pelaporan operasional'),
    ];
    return LayoutBuilder(
      builder: (context, box) {
        final columns = math.max(
          1,
          math.min(4, (box.maxWidth / (112 * textScale)).floor()),
        );
        final tileWidth = box.maxWidth / columns;
        return Wrap(
          alignment: WrapAlignment.center,
          runSpacing: space(12),
          children: [
            for (final (index, (asset, label)) in items.indexed)
              SizedBox(
                width: tileWidth,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: space(5),
                    vertical: space(6),
                  ),
                  decoration: BoxDecoration(
                    border: Border(
                      right:
                          index % columns == columns - 1 ||
                              index == items.length - 1
                          ? BorderSide.none
                          : BorderSide(
                              color: style.accent.withValues(alpha: .16),
                            ),
                    ),
                  ),
                  child: Column(
                    children: [
                      switch (asset) {
                        'codex' => Icon(
                          Icons.terminal,
                          size: space(36),
                          color: style.accent,
                        ),
                        'analytics' => Icon(
                          Icons.analytics_outlined,
                          size: space(36),
                          color: style.accent,
                        ),
                        'report' => Icon(
                          Icons.assessment_outlined,
                          size: space(36),
                          color: style.accent,
                        ),
                        _ => Image.asset(
                          'assets/documents/$asset.png',
                          width: space(41),
                          height: space(36),
                          fit: BoxFit.contain,
                          excludeFromSemantics: true,
                        ),
                      },
                      gap(6),
                      Text(
                        label,
                        textAlign: TextAlign.center,
                        style: font(15, minimum: 13, weight: FontWeight.w700),
                      ),
                      gap(4),
                      Text(
                        'Menengah',
                        textAlign: TextAlign.center,
                        style: font(13, minimum: 12, weight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget position(Position job) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (available / textScale >= 300 &&
              (job == AppConfig.current || job == AppConfig.internship)) ...[
            SizedBox(
              width: space(58),
              height: space(48),
              child: Image.asset(
                job == AppConfig.current
                    ? 'assets/garuda-logo.png'
                    : 'assets/alan-logo.png',
                fit: BoxFit.contain,
                excludeFromSemantics: true,
              ),
            ),
            SizedBox(width: space(14)),
          ],
          Expanded(child: title(job.company)),
        ],
      ),
      gap(10),
      Text(job.role, style: font(20, minimum: 17, weight: FontWeight.w600)),
      if (job == AppConfig.current) ...[
        gap(3),
        Text(job.unit, style: font(18)),
      ],
      gap(12),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Icon(
              Icons.calendar_today_outlined,
              size: 17,
              color: style.accent,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              job.companyPeriod,
              style: font(16, minimum: 15, weight: FontWeight.w500),
            ),
          ),
        ],
      ),
    ],
  );

  Widget _link(
    BuildContext context,
    String label,
    Uri url, {
    IconData icon = Icons.north_east,
  }) => TextButton(
    style: TextButton.styleFrom(
      padding: EdgeInsets.zero,
      alignment: Alignment.centerLeft,
      foregroundColor: style.accent,
      minimumSize: Size(48, available >= 650 ? 32 : 48),
      tapTargetSize: available >= 650
          ? MaterialTapTargetSize.shrinkWrap
          : MaterialTapTargetSize.padded,
      side: BorderSide.none,
    ),
    onPressed: () => Contacts.open(context, url),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: style.accent),
        const SizedBox(width: 9),
        Flexible(
          child: Text(label, style: font(18, weight: FontWeight.w600)),
        ),
      ],
    ),
  );
}
