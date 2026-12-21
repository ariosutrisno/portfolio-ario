import 'package:material_ui/material_ui.dart';

import '../../core/design_system.dart';
import '../../core/widgets/site_parts.dart';
import '../case_study/case_study_data.dart';
import '../case_study/case_study_page.dart';

class WorkSection extends StatefulWidget {
  const WorkSection({super.key});
  @override
  State<WorkSection> createState() => _WorkSectionState();
}

class _WorkSectionState extends State<WorkSection> {
  String category = 'Semua';
  @override
  Widget build(BuildContext context) {
    final items = CaseStudies.filter(category);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('Karya & Pengalaman Proyek', label: 'Portofolio'),
        const SizedBox(height: 16),
        const Text(
          'Aplikasi dan analisis data yang saya kerjakan untuk operasional penerbangan.',
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final label in CaseStudies.filters)
              Semantics(
                selected: category == label,
                child: OutlinedButton(
                  key: ValueKey('filter-$label'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    backgroundColor: category == label
                        ? context.colors.primary
                        : context.colors.surface,
                    foregroundColor: category == label
                        ? context.colors.onPrimary
                        : context.colors.primary,
                  ),
                  onPressed: () => setState(() => category = label),
                  child: Text(
                    label,
                    style: TextStyle(
                      decoration: category == label
                          ? TextDecoration.underline
                          : null,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 32),
        if (items.isEmpty)
          const Text('Belum ada proyek dalam kategori ini.')
        else
          TweenAnimationBuilder<double>(
            key: ValueKey(category),
            tween: Tween(begin: 0, end: 1),
            duration: context.accessibleDuration(AppMotion.fast),
            builder: (_, value, child) => Opacity(opacity: value, child: child),
            child: FlowGrid(
              minWidth: 328,
              limit: 2,
              children: [
                for (final item in items)
                  ProjectCard(item, key: ValueKey(item.slug)),
              ],
            ),
          ),
      ],
    );
  }
}

class ProjectCard extends StatefulWidget {
  const ProjectCard(this.study, {super.key});
  final CaseStudyData study;
  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  final focus = FocusNode();
  bool focused = false;
  bool hovered = false;
  @override
  void dispose() {
    focus.dispose();
    super.dispose();
  }

  Future<void> open() async {
    final full = context.isCompact || MediaQuery.sizeOf(context).height < 500;
    await showDialog<void>(
      context: context,
      useSafeArea: !full,
      builder: (context) {
        final page = CaseStudyPage(study: widget.study);
        return full
            ? Dialog.fullscreen(child: page)
            : Dialog(
                clipBehavior: Clip.antiAlias,
                constraints: const BoxConstraints(maxWidth: 780),
                child: page,
              );
      },
    );
    if (mounted) focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final study = widget.study;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        focusNode: focus,
        onHover: (value) => setState(() => hovered = value),
        onFocusChange: (v) => setState(() => focused = v),
        onTap: open,
        borderRadius: BorderRadius.circular(14),
        child: DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: focused
                ? Border.all(color: context.colors.secondary, width: 3)
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProjectCover(study),
              const SizedBox(height: 16),
              Text(
                study.categories.join(' · '),
                style: context.fonts.bodySmall?.copyWith(
                  color: context.colors.secondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(study.title, style: context.fonts.headlineSmall),
              const SizedBox(height: 10),
              Text(study.summary, style: context.fonts.bodyMedium),
              if (study.tools.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(study.tools.join(' · '), style: context.fonts.bodySmall),
              ],
              const SizedBox(height: 14),
              Text(
                'Lihat Detail',
                style: context.fonts.bodyMedium?.copyWith(
                  color: hovered
                      ? context.colors.secondary
                      : context.colors.primary,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.underline,
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
