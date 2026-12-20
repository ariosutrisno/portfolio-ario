import 'package:material_ui/material_ui.dart';

import '../../core/design_system.dart';
import '../../core/site.dart';
import '../../core/widgets/site_parts.dart';
import 'case_study_data.dart';
import 'project_art.dart';

class ProjectCover extends StatelessWidget {
  const ProjectCover(this.study, {super.key});
  final CaseStudyData study;
  @override
  Widget build(BuildContext context) {
    final gallery = MediaLibrary.gallery(MediaLibrary.of(context), study.slug);
    final illustration = CustomPaint(painter: ProjectArt(study.slug));
    return AspectRatio(
      aspectRatio: 1.6,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: gallery.isEmpty
            ? illustration
            : SiteImage(gallery.first, study.title, fallback: illustration),
      ),
    );
  }
}

class CaseStudyPage extends StatelessWidget {
  const CaseStudyPage({super.key, required this.study});
  final CaseStudyData study;
  @override
  Widget build(BuildContext context) {
    final images = MediaLibrary.gallery(MediaLibrary.of(context), study.slug);
    final details = {
      'Konteks': study.context,
      'Tujuan': study.goal,
      'Peran saya': study.role,
      if (study.tools.isNotEmpty) 'Teknologi': study.tools.join(' · '),
      if (study.process != null) 'Proses': study.process!,
      if (study.outcome != null) 'Hasil': study.outcome!,
    };
    return Material(
      color: context.colors.surface,
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Detail proyek',
                      style: context.fonts.titleLarge,
                    ),
                  ),
                  IconButton(
                    autofocus: true,
                    onPressed: () => Navigator.maybePop(context),
                    tooltip: 'Tutup detail',
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            const Divider(),
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(context.isCompact ? 18 : 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SectionTitle(
                      study.title,
                      label: study.categories.join(' · '),
                    ),
                    const SizedBox(height: 18),
                    Text(study.summary, style: context.fonts.bodyLarge),
                    const SizedBox(height: 24),
                    if (images.isEmpty)
                      ProjectCover(study)
                    else
                      StudyGallery(images, study.title),
                    for (final entry in details.entries) ...[
                      const SizedBox(height: 22),
                      Text(entry.key, style: context.fonts.titleLarge),
                      const SizedBox(height: 6),
                      Text(entry.value, style: context.fonts.bodyMedium),
                    ],
                    const SizedBox(height: 26),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: OutlinedButton(
                        onPressed: () => Navigator.maybePop(context),
                        child: const Text('Kembali ke portofolio'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StudyGallery extends StatefulWidget {
  const StudyGallery(this.images, this.title, {super.key});
  final List<String> images;
  final String title;
  @override
  State<StudyGallery> createState() => _StudyGalleryState();
}

class _StudyGalleryState extends State<StudyGallery> {
  final controller = PageController();
  int current = 0;
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void go(int page) {
    if (context.prefersReducedMotion) {
      controller.jumpToPage(page);
      return;
    }
    controller.animateToPage(
      page,
      duration: AppMotion.fast,
      curve: AppMotion.standardCurve,
    );
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      AspectRatio(
        aspectRatio: 1.6,
        child: PageView.builder(
          controller: controller,
          itemCount: widget.images.length,
          onPageChanged: (value) => setState(() => current = value),
          itemBuilder: (context, index) => SiteImage(
            widget.images[index],
            '${widget.title}, gambar ${index + 1}',
            fallback: const Center(child: Icon(Icons.image_outlined)),
          ),
        ),
      ),
      if (widget.images.length > 1)
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            IconButton(
              tooltip: 'Gambar sebelumnya',
              onPressed: current == 0 ? null : () => go(current - 1),
              icon: const Icon(Icons.chevron_left),
            ),
            Semantics(
              liveRegion: true,
              child: Text('${current + 1} / ${widget.images.length}'),
            ),
            IconButton(
              tooltip: 'Gambar berikutnya',
              onPressed: current == widget.images.length - 1
                  ? null
                  : () => go(current + 1),
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
    ],
  );
}
