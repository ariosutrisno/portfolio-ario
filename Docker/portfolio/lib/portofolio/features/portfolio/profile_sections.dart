import 'package:material_ui/material_ui.dart';

import '../../core/app_config.dart';
import '../../core/bio_config.dart';
import '../../core/design_system.dart';
import '../../core/site.dart';
import '../../core/widgets/site_parts.dart';
import '../../core/widgets/aviation_art.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onWork, required this.onContact});
  final VoidCallback onWork, onContact;
  @override
  Widget build(BuildContext context) {
    final size = AppTypeScale.hero(context.screenWidth).clamp(38.0, 78.0);
    return AppShell(
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: context.isCompact
              ? 36
              : context.responsive(compact: 40.0, medium: 48.0, expanded: 64.0),
        ),
        child: LayoutBuilder(
          builder: (context, box) {
            final wide = box.maxWidth >= 880 * context.scale.clamp(1, 1.6);
            final copy = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Halo, saya',
                  style: context.fonts.bodyLarge?.copyWith(
                    color: context.colors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Semantics(
                  header: true,
                  child: Text(
                    BioConfig.name,
                    style: context.fonts.displayLarge?.copyWith(
                      fontSize: size,
                      letterSpacing: -size * .05,
                      height: 1.1,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  AppConfig.publicRole,
                  style: context.fonts.headlineSmall?.copyWith(
                    fontSize: context.isCompact ? 21 : 26,
                    color: context.colors.secondary,
                    letterSpacing: -.6,
                  ),
                ),
                const SizedBox(height: 20),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 530),
                  child: Text(
                    AppConfig.intro,
                    style: context.fonts.bodyLarge?.copyWith(
                      fontSize: context.isCompact ? 16 : 18,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton(
                      onPressed: onWork,
                      child: const Text('Lihat Portofolio'),
                    ),
                    OutlinedButton(
                      onPressed: onContact,
                      child: const Text('Hubungi Saya'),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const SocialLinks(),
              ],
            );
            final visual = Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: wide ? 520 : 430),
                child: AspectRatio(
                  aspectRatio: 560 / 490,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      context.isCompact ? 20 : 28,
                    ),
                    child: SiteImage(
                      'assets/hero.webp',
                      BioConfig.name,
                      fallback: RepaintBoundary(
                        child: CustomPaint(
                          painter: const AviationArt(),
                          child: Align(
                            alignment: const Alignment(-.84, -.84),
                            child: ExcludeSemantics(
                              child: Text(
                                BioConfig.initials,
                                textScaler: TextScaler.noScaling,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -1.4,
                                  fontFamily: AppFonts.display,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
            if (wide) {
              return Row(
                children: [
                  Expanded(flex: 55, child: copy),
                  Expanded(flex: 45, child: visual),
                ],
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [copy, const SizedBox(height: 24), visual],
            );
          },
        ),
      ),
    );
  }
}

class SocialLinks extends StatelessWidget {
  const SocialLinks({super.key, this.buttons = false});
  final bool buttons;
  @override
  Widget build(BuildContext context) {
    final links = Contacts.links();
    final cv = Contacts.cv(MediaLibrary.of(context));
    return Wrap(
      spacing: buttons ? 12 : 4,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final entry in links.entries)
          if (buttons)
            OutlinedButton(
              onPressed: () => Contacts.open(context, entry.value),
              child: Text(entry.key),
            )
          else
            IconButton(
              tooltip: entry.key,
              onPressed: () => Contacts.open(context, entry.value),
              icon: switch (entry.key) {
                'GitHub' => const Icon(Icons.code_rounded),
                'LinkedIn' => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: context.colors.primary,
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text(
                    'in',
                    textScaler: TextScaler.noScaling,
                    style: TextStyle(
                      color: context.colors.onPrimary,
                      fontWeight: FontWeight.w900,
                      fontSize: 17,
                      height: 1.18,
                    ),
                  ),
                ),
                'WhatsApp' => const Icon(Icons.chat_outlined),
                _ => const Icon(Icons.mail_outline_rounded),
              },
            ),
        if (buttons && cv != null)
          FilledButton(
            onPressed: () => Contacts.open(context, cv, download: true),
            child: const Text('Unduh CV'),
          ),
      ],
    );
  }
}

class Highlights extends StatelessWidget {
  const Highlights({super.key});
  @override
  Widget build(BuildContext context) {
    final entries = [
      (AppConfig.current.duration(DateTime.now()), 'Pengalaman profesional'),
      ('Web & Mobile', 'Pengembangan aplikasi'),
      ('Data Analytics', 'Analisis dan pelaporan'),
      ('Aviation', 'Industri penerbangan'),
    ];
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerLow,
        border: Border.symmetric(
          horizontal: BorderSide(color: context.colors.outlineVariant),
        ),
      ),
      child: AppShell(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30),
          child: LayoutBuilder(
            builder: (context, box) {
              final room = box.maxWidth / context.scale;
              final columns = room >= 930
                  ? 4
                  : room >= 336
                  ? 2
                  : 1;
              return Wrap(
                runSpacing: 22,
                children: [
                  for (final (i, entry) in entries.indexed)
                    Container(
                      width: box.maxWidth / columns,
                      padding: EdgeInsets.only(
                        left: i % columns == 0
                            ? 0
                            : columns == 4
                            ? 26
                            : 12,
                        right: 6,
                      ),
                      decoration: BoxDecoration(
                        border: i % columns == 0
                            ? null
                            : Border(
                                left: BorderSide(
                                  color: context.colors.outlineVariant,
                                ),
                              ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.$1,
                            style: context.fonts.titleLarge?.copyWith(
                              fontSize: columns == 4 ? 23 : 17,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(entry.$2, style: context.fonts.bodySmall),
                        ],
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});
  @override
  Widget build(BuildContext context) {
    final hasPhoto = MediaLibrary.of(context).contains('assets/about.webp');
    return SectionSplit(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            'Mengenal Saya Lebih Dekat',
            label: 'Tentang Saya',
          ),
          if (hasPhoto) ...[
            const SizedBox(height: 24),
            const AspectRatio(
              aspectRatio: 1.6,
              child: SiteImage(
                'assets/about.webp',
                'Ario Sutrisno saat bekerja',
                fallback: Center(child: AppIdentityMark()),
              ),
            ),
          ],
        ],
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Saya lulusan ${AppConfig.education} ${AppConfig.school}. Di ${AppConfig.department} ${AppConfig.workplace}, saya bekerja dengan data penerbangan dan mengembangkan aplikasi untuk tim operasional.',
            style: context.fonts.bodyLarge,
          ),
          const SizedBox(height: 16),
          Text(
            'Saya tertarik pada pekerjaan yang dilakukan berulang kali, seperti merekap jam terbang atau mencatat pemeriksaan pesawat. Dari situ saya mencari cara agar informasi lebih mudah dicatat dan ditinjau.',
            style: context.fonts.bodyMedium,
          ),
          const SizedBox(height: 22),
          Text(
            'Software Engineering & Data Analytics',
            style: context.fonts.titleLarge,
          ),
          Text('Industri penerbangan', style: context.fonts.bodyMedium),
        ],
      ),
    );
  }
}

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});
  @override
  Widget build(BuildContext context) => SectionSplit(
    const SectionTitle('Perjalanan Karier', label: 'Pengalaman'),
    Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final job in AppConfig.positions)
          CustomPaint(
            painter: _Timeline(
              context.colors.secondary,
              context.colors.outlineVariant,
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 24, bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const SizedBox.square(
                        dimension: 38,
                        child: SiteImage(
                          'assets/garuda.webp',
                          AppConfig.workplace,
                          fallback: Icon(Icons.business_outlined),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          job.company,
                          style: context.fonts.titleLarge,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    job.period,
                    style: context.fonts.bodyMedium?.copyWith(
                      color: context.colors.secondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(job.role, style: context.fonts.headlineSmall),
                  Text(
                    '${job.unit} · ${job.duration(DateTime.now())}',
                    style: context.fonts.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  for (final task in job.tasks)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('•  ', style: context.fonts.bodyMedium),
                          Expanded(
                            child: Text(task, style: context.fonts.bodyMedium),
                          ),
                        ],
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

class _Timeline extends CustomPainter {
  const _Timeline(this.point, this.line);
  final Color point, line;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawLine(
      const Offset(6, 19),
      Offset(6, size.height),
      Paint()
        ..color = line
        ..strokeWidth = 2,
    );
    canvas.drawCircle(const Offset(6, 19), 5, Paint()..color = point);
  }

  @override
  bool shouldRepaint(_Timeline old) => old.point != point || old.line != line;
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});
  @override
  Widget build(BuildContext context) => SectionSplit(
    const SectionTitle('Teknologi & Keahlian'),
    Column(
      children: [
        for (final group in AppConfig.skills.entries) ...[
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: SectionSplit(
              Text(group.key, style: context.fonts.titleLarge),
              Text(group.value.join(' · '), style: context.fonts.bodyMedium),
              gap: 16,
              minWidth: 530,
            ),
          ),
        ],
        const Divider(),
      ],
    ),
  );
}

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});
  @override
  Widget build(BuildContext context) => SectionSplit(
    const SectionTitle('Mari Terhubung', label: 'Kontak'),
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Saya terbuka untuk peluang kerja, proyek lepas, dan kolaborasi di bidang aplikasi atau analisis data.',
          style: context.fonts.bodyLarge,
        ),
        if (Contacts.links().containsKey('Kirim Email')) ...[
          const SizedBox(height: 22),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(BioConfig.email, style: context.fonts.titleLarge),
              IconButton(
                tooltip: 'Salin email',
                onPressed: () => Contacts.copy(context, BioConfig.email),
                icon: const Icon(Icons.copy_outlined, size: 20),
              ),
            ],
          ),
        ],
        const SizedBox(height: 18),
        const SocialLinks(buttons: true),
      ],
    ),
  );
}
