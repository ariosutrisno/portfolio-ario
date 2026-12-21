import 'package:flutter/rendering.dart' show RenderAbstractViewport;
import 'package:flutter/services.dart' show appBuildName, appBuildNumber;
import 'package:material_ui/material_ui.dart';

import '../../core/design_system.dart';
import '../../core/site.dart';
import '../resume/cv_page.dart';
import '../resume/resume_page.dart';
import 'profile_sections.dart';
import 'work_section.dart';

enum Section {
  home('Beranda'),
  about('Tentang Saya'),
  experience('Pengalaman'),
  work('Portofolio'),
  skills('Keahlian'),
  contact('Kontak');

  const Section(this.label);
  final String label;
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key, required this.onTheme});
  final VoidCallback onTheme;
  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _keys = {for (final section in Section.values) section: GlobalKey()};
  final _controller = ScrollController();
  final _active = ValueNotifier(Section.home);
  final _scaffold = GlobalKey<ScaffoldState>();
  VoidCallback? _afterMenu;
  @override
  void initState() {
    super.initState();
    _controller.addListener(_syncSection);
  }

  double? _offset(Section section) {
    final node = _keys[section]?.currentContext?.findRenderObject();
    if (node == null || !node.attached) return null;
    return RenderAbstractViewport.of(node).getOffsetToReveal(node, 0).offset;
  }

  void _syncSection() {
    if (!_controller.hasClients || !_controller.position.hasContentDimensions) {
      return;
    }
    final position = _controller.position;
    final atEnd = position.extentAfter < 2 && position.pixels > 0;
    _active.value = atEnd
        ? Section.contact
        : Section.values.lastWhere(
            (section) =>
                (_offset(section) ?? double.infinity) <=
                position.pixels + position.viewportDimension * .2,
            orElse: () => Section.home,
          );
  }

  void _go(Section section) {
    final offset = _offset(section);
    if (offset == null || !_controller.hasClients) return;
    final target = offset.clamp(0.0, _controller.position.maxScrollExtent);
    if (context.prefersReducedMotion) {
      _controller.jumpTo(target);
    } else {
      _controller.animateTo(
        target,
        duration: AppMotion.navigation,
        curve: AppMotion.curve,
      );
    }
  }

  void _resume() =>
      Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => const ResumePage()));

  void _cv() =>
      Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => const CvPage()));

  void _closeThen(VoidCallback action) {
    _afterMenu = action;
    _scaffold.currentState?.closeEndDrawer();
  }

  @override
  void dispose() {
    _controller.dispose();
    _active.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cv = Contacts.cv(MediaLibrary.of(context));
    return Scaffold(
      key: _scaffold,
      onEndDrawerChanged: (opened) {
        if (opened) return;
        final next = _afterMenu;
        _afterMenu = null;
        next?.call();
      },
      endDrawer: Drawer(
        backgroundColor: context.colors.surface,
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(14),
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  tooltip: 'Tutup menu',
                  onPressed: () => _scaffold.currentState?.closeEndDrawer(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ),
              for (final section in Section.values)
                ValueListenableBuilder(
                  valueListenable: _active,
                  builder: (context, active, _) => ListTile(
                    selected: section == active,
                    leading: section == active ? const Icon(Icons.check) : null,
                    title: Text(section.label),
                    onTap: () => _closeThen(() => _go(section)),
                  ),
                ),
              const Divider(),
              TextButton(
                onPressed: () => _closeThen(_resume),
                child: const Text('Resume'),
              ),
              FilledButton(
                onPressed: () => _closeThen(_cv),
                child: const Text('CV'),
              ),
              if (cv != null)
                FilledButton(
                  onPressed: () => Contacts.open(context, cv, download: true),
                  child: const Text('Unduh CV'),
                ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _header(context),
            Expanded(
              child: SingleChildScrollView(
                controller: _controller,
                restorationId: 'portfolio-scroll',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    KeyedSubtree(
                      key: _keys[Section.home],
                      child: HeroSection(
                        onWork: () => _go(Section.work),
                        onContact: () => _go(Section.contact),
                      ),
                    ),
                    const Highlights(),
                    _block(Section.about, const AboutSection()),
                    _block(Section.experience, const ExperienceSection()),
                    _block(Section.work, const WorkSection()),
                    _block(Section.skills, const SkillsSection()),
                    _block(Section.contact, const ContactSection()),
                    _footer(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _block(Section section, Widget child) => ColoredBox(
    key: _keys[section],
    color: section.index.isEven
        ? context.colors.surfaceContainerLow
        : context.colors.surface,
    child: AppShell(
      child: Padding(
        // Sisakan ruang untuk judul yang membungkus saat teks diperbesar.
        padding: EdgeInsets.symmetric(
          vertical: context.isCompact ? (context.scale > 1.5 ? 20 : 46) : 76,
        ),
        child: child,
      ),
    ),
  );
  Widget _header(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: context.colors.outlineVariant)),
    ),
    child: AppShell(
      child: LayoutBuilder(
        builder: (context, box) {
          final wide = box.maxWidth >= 1110 * context.scale;
          return SizedBox(
            height: context.navigationHeight,
            child: Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: AppIdentityMark(
                      showName: box.maxWidth > 335 * context.scale,
                    ),
                  ),
                ),
                if (wide) ...[
                  ValueListenableBuilder(
                    valueListenable: _active,
                    builder: (context, current, _) => Row(
                      children: [
                        for (final section in Section.values)
                          Semantics(
                            selected: current == section,
                            child: TextButton(
                              key: ValueKey('nav-${section.name}'),
                              onPressed: () => _go(section),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: current == section
                                          ? context.colors.secondary
                                          : Colors.transparent,
                                      width: 2,
                                    ),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 6,
                                  ),
                                  child: Text(
                                    section.label,
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: current == section
                                          ? context.colors.secondary
                                          : context.colors.onSurfaceVariant,
                                      fontWeight: current == section
                                          ? FontWeight.w800
                                          : FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                ],
                IconButton(
                  tooltip: context.night
                      ? 'Aktifkan mode terang'
                      : 'Aktifkan mode gelap',
                  onPressed: widget.onTheme,
                  icon: Icon(
                    context.night
                        ? Icons.light_mode_outlined
                        : Icons.dark_mode_outlined,
                  ),
                ),
                if (wide) ...[
                  const SizedBox(width: 10),
                  OutlinedButton(
                    onPressed: _resume,
                    child: const Text('Resume'),
                  ),
                  const SizedBox(width: 10),
                  FilledButton(onPressed: _cv, child: const Text('CV')),
                ] else
                  IconButton(
                    tooltip: 'Buka menu',
                    onPressed: () => _scaffold.currentState?.openEndDrawer(),
                    icon: const Icon(Icons.menu_rounded),
                  ),
              ],
            ),
          );
        },
      ),
    ),
  );

  Widget _footer() => AppShell(
    child: Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: context.colors.outlineVariant)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: LayoutBuilder(
        builder: (context, box) {
          final compact = box.maxWidth < 640 * context.scale;
          const backKey = ValueKey('footer-details');
          void backToTop() => _go(Section.home);

          return Row(
            children: [
              Expanded(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 4,
                  children: [
                    AppCopyright(
                      key: const ValueKey('footer-identity'),
                      compact: compact,
                    ),
                    // Nomor build lengkap tersedia saat diarahkan atau ditekan lama.
                    if (appBuildName != null)
                      Tooltip(
                        message: appBuildNumber == null
                            ? 'Versi $appBuildName'
                            : 'Versi $appBuildName+$appBuildNumber',
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 1,
                              height: 14,
                              color: context.colors.outlineVariant,
                            ),
                            const SizedBox(width: 12),
                            Flexible(
                              child: Text(
                                'v$appBuildName',
                                style: context.fonts.bodySmall?.copyWith(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: context.colors.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (compact)
                IconButton(
                  key: backKey,
                  tooltip: 'Kembali ke atas',
                  onPressed: backToTop,
                  icon: const Icon(Icons.arrow_upward_rounded),
                )
              else
                TextButton.icon(
                  key: backKey,
                  onPressed: backToTop,
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Icons.arrow_upward_rounded, size: 18),
                  label: const Text('Kembali ke atas'),
                ),
            ],
          );
        },
      ),
    ),
  );
}
