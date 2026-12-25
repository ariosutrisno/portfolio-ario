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
  static const _navy = Color(0xff051c36);

  @override
  Widget build(BuildContext context) => Theme(
    data: AppTheme.dark,
    child: Builder(builder: _hero),
  );

  Widget _hero(BuildContext context) {
    final width = context.screenWidth;
    final wide = width >= 980 * context.scale.clamp(1, 1.6);
    final roleSize = wide ? 18.0 : 17.0;
    final hasPortrait = MediaLibrary.of(context).contains('assets/hero.webp');
    final size = wide
        ? (width * .057).clamp(48.0, 78.0)
        : AppTypeScale.hero(width);
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Halo, saya',
          style: context.fonts.bodyLarge?.copyWith(
            color: context.colors.secondary,
            fontWeight: FontWeight.w700,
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
              height: 1.12,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          AppConfig.roleLines(
            (wide ? (width - 48).clamp(0, 1192) / 2 : width - 32) /
                context.scale,
            fontSize: roleSize,
          ),
          style: context.fonts.titleLarge?.copyWith(
            fontSize: roleSize,
            height: 1.45,
            color: context.colors.secondary,
            letterSpacing: -.25,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          AppConfig.intro,
          style: context.fonts.bodyLarge?.copyWith(
            fontSize: context.isCompact ? 16 : 18,
            color: const Color(0xffedf4fc),
          ),
        ),
        const SizedBox(height: 28),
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
      ],
    );
    final photo = ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: SiteImage(
        'assets/hero.webp',
        BioConfig.name,
        fallback: const AppIdentityMark(),
      ),
    );
    // Jaga hidung dan ekor pesawat tetap terlihat di atas teks ponsel.
    final bannerHeight = wide ? (width * .36).clamp(492.0, 720.0) : width * .62;
    final sceneWidth = width.clamp(0.0, 2200.0);
    return ColoredBox(
      color: _navy,
      child: Stack(
        children: [
          if (wide)
            Positioned.fill(
              child: Center(
                child: SizedBox(
                  width: sceneWidth,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: SizedBox(
                      width: sceneWidth * .815,
                      child: AspectRatio(
                        aspectRatio: 2.5,
                        child: _flightScene(
                          wide: true,
                          fadeRight: width > sceneWidth,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            )
          else
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: bannerHeight,
              child: _flightScene(wide: false),
            ),
          AppShell(
            child: Padding(
              padding: EdgeInsets.only(
                top: wide ? 52 : bannerHeight + 4,
                bottom: wide ? 44 : 24,
              ),
              child: wide
                  ? ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: (bannerHeight - 96).clamp(396, 624),
                      ),
                      child: Row(
                        children: [
                          Expanded(child: copy),
                          Expanded(
                            child: hasPortrait
                                ? SizedBox(height: 396, child: photo)
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        copy,
                        if (hasPortrait) ...[
                          const SizedBox(height: 20),
                          SizedBox(height: 300, child: photo),
                        ],
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _flightScene({required bool wide, bool fadeRight = false}) {
    final clear = _navy.withValues(alpha: 0);
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          AppConfig.flightPhoto,
          fit: BoxFit.cover,
          alignment: Alignment.centerRight,
          excludeFromSemantics: true,
          errorBuilder: (_, _, _) => const CustomPaint(painter: AviationArt()),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [if (wide) _navy, clear, clear, _navy],
              stops: [if (wide) 0, .19, .83, 1],
            ),
          ),
        ),
        if (wide)
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _navy,
                  _navy.withValues(alpha: .84),
                  clear,
                  if (fadeRight) ...[clear, _navy],
                ],
                stops: [
                  0,
                  .28,
                  .44,
                  if (fadeRight) ...[.979, 1],
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _ContactButtons extends StatelessWidget {
  const _ContactButtons();
  @override
  Widget build(BuildContext context) {
    final links = Contacts.links();
    final cv = Contacts.cv(MediaLibrary.of(context));
    return Wrap(
      spacing: 12,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final entry in links.entries)
          OutlinedButton(
            onPressed: () => Contacts.open(context, entry.value),
            child: Text(entry.key),
          ),
        if (cv != null)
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
    const entries = [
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
              final stacked = room < 600;
              final columns = stacked ? 1 : entries.length;
              return Wrap(
                runSpacing: 22,
                children: [
                  for (final (i, entry) in entries.indexed)
                    Container(
                      width: box.maxWidth / columns,
                      padding: EdgeInsets.only(
                        left: stacked || i == 0
                            ? 0
                            : room >= 930
                            ? 26
                            : 12,
                        right: 6,
                      ),
                      decoration: BoxDecoration(
                        border: stacked || i == 0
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
                              fontSize: room >= 930 ? 23 : 17,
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
    const emphasis = TextStyle(fontWeight: FontWeight.w700);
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
            'Saya lulusan ${AppConfig.education} dari ${AppConfig.school}. Sejak ${AppConfig.current.start}, saya bekerja di ${AppConfig.current.company}.',
            style: context.fonts.bodyLarge,
          ),
          const SizedBox(height: 16),
          Text.rich(
            TextSpan(
              children: [
                const TextSpan(text: 'Saat ini, saya menjabat sebagai '),
                TextSpan(text: AppConfig.current.role, style: emphasis),
                const TextSpan(text: ' di unit '),
                const TextSpan(text: AppConfig.team, style: emphasis),
                const TextSpan(text: ' yang merupakan bagian dari '),
                const TextSpan(text: AppConfig.division, style: emphasis),
                const TextSpan(text: '.'),
              ],
            ),
            style: context.fonts.bodyMedium,
          ),
          const SizedBox(height: 16),
          Text(
            'Dalam pekerjaan sehari-hari, saya mengolah dan menganalisis data penerbangan, termasuk jumlah penumpang, volume kargo, rute penerbangan, serta jam terbang pilot dan awak kabin. Saya juga menyusun laporan untuk kebutuhan internal dan eksternal perusahaan.',
            style: context.fonts.bodyMedium,
          ),
          const SizedBox(height: 16),
          Text(
            'Selain itu, saya mengembangkan aplikasi web dan mobile untuk mengelola pelatihan petugas bandara serta mencatat dan memantau kegiatan operasional pesawat selama berada di darat.',
            style: context.fonts.bodyMedium,
          ),
          const SizedBox(height: 16),
          Text(AppConfig.interests, style: context.fonts.bodyMedium),
          const SizedBox(height: 16),
          Text(BioConfig.location, style: context.fonts.titleLarge),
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
                      if (job == AppConfig.current)
                        const SizedBox.square(
                          dimension: 38,
                          child: SiteImage(
                            'assets/garuda.webp',
                            AppConfig.workplace,
                            fallback: Icon(Icons.business_outlined),
                          ),
                        )
                      else
                        const SizedBox.square(
                          dimension: 38,
                          child: Icon(Icons.business_outlined),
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
                    job.until == null
                        ? '${job.companyPeriod} · ${job.duration(DateTime.now())}'
                        : job.period,
                    style: context.fonts.bodyMedium?.copyWith(
                      color: context.colors.secondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(job.role, style: context.fonts.headlineSmall),
                  Text(job.unit, style: context.fonts.bodyMedium),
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
        const _ContactButtons(),
      ],
    ),
  );
}
