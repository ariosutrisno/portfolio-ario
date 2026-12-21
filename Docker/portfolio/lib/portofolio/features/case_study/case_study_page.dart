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
    final isDataProject =
        study == CaseStudies.production || study == CaseStudies.cockpit;
    return AspectRatio(
      aspectRatio: 1.6,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: gallery.isEmpty
            ? illustration
            : isDataProject
            ? DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    colors: [Color(0xff214978), Color(0xff06152f)],
                    radius: .74,
                  ),
                ),
                child: SiteImage(
                  gallery.first,
                  'Ilustrasi ${study.title}',
                  fit: study == CaseStudies.production
                      ? BoxFit.cover
                      : BoxFit.contain,
                  fallback: illustration,
                ),
              )
            : ColoredBox(
                color: context.colors.surfaceContainerLow,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: SiteImage(
                        gallery.first,
                        'Tampilan ${study.title}',
                        fallback: SizedBox.expand(child: illustration),
                      ),
                    ),
                  ),
                ),
              ),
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
      if (study.platforms.isNotEmpty) 'Platform': study.platforms.join(' · '),
      if (study.tools.isNotEmpty) 'Teknologi': study.tools.join(' · '),
      'Lingkup pekerjaan': study.steps.map((step) => '•  $step').join('\n\n'),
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

  void _openImage() {
    final path = widget.images[current];
    showDialog<void>(
      context: context,
      builder: (context) => Dialog.fullscreen(
        backgroundColor: Colors.black,
        child: Stack(
          fit: StackFit.expand,
          children: [
            InteractiveViewer(
              maxScale: 6,
              child: Image.asset(
                path,
                fit: BoxFit.contain,
                semanticLabel: widget.title,
                errorBuilder: (_, _, _) => const Center(
                  child: Icon(Icons.broken_image_outlined, color: Colors.white),
                ),
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                tooltip: 'Tutup gambar',
                autofocus: true,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black54,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _slide(int index) => SiteImage(
    widget.images[index],
    '${widget.title}, gambar ${index + 1}',
    fallback: const Center(child: Icon(Icons.image_outlined)),
  );

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      // Gambar tunggal mengikuti rasio aslinya tanpa ruang kosong.
      ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: widget.images.length == 1
            ? ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.sizeOf(context).height * .56,
                ),
                child: _slide(0),
              )
            : AspectRatio(
                aspectRatio: 1.6,
                child: PageView.builder(
                  controller: controller,
                  itemCount: widget.images.length,
                  onPageChanged: (value) => setState(() => current = value),
                  itemBuilder: (_, index) => _slide(index),
                ),
              ),
      ),
      if (widget.images.isNotEmpty &&
          MediaLibrary.of(context).contains(widget.images[current]))
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: _openImage,
            icon: const Icon(Icons.zoom_in),
            label: const Text('Perbesar gambar'),
          ),
        ),
      if (widget.images.length > 1)
        Wrap(
          alignment: WrapAlignment.center,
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
