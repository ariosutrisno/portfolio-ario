import 'package:material_ui/material_ui.dart';

import '../../core/app_config.dart';
import '../case_study/case_study_data.dart';
import 'document_view.dart';

class CvPage extends StatelessWidget {
  const CvPage({super.key});

  @override
  Widget build(BuildContext context) => DocumentView(
    style: DocumentStyle.cv,
    content: (layout) => _CvContent(layout),
  );
}

class _CvContent extends StatelessWidget {
  const _CvContent(this.layout);
  final DocumentLayout layout;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      layout.identity(context),
      layout.section('PROFIL PROFESIONAL', icon: Icons.person_outline),
      layout.paragraph(AppConfig.summary),
      layout.gap(14),
      layout.paragraph(
        'Saya lulusan ${AppConfig.education} dari ${AppConfig.school}. Saya tertarik pada otomatisasi pekerjaan rutin dan pemanfaatan kecerdasan buatan dalam pengembangan aplikasi.',
      ),
      layout.gap(32),
      _experience(),
      layout.gap(32),
      if (layout.twoColumns)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 42, child: _education()),
            SizedBox(width: layout.space(48)),
            Expanded(flex: 58, child: _qualifications()),
          ],
        )
      else ...[
        _education(),
        layout.gap(38),
        _qualifications(),
      ],
      layout.section('PROYEK PILIHAN', icon: Icons.folder_open_outlined),
      _projects(),
      layout.gap(24),
    ],
  );

  Widget _experience() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        layout.section(
          'PENGALAMAN KERJA',
          icon: Icons.work_outline,
          first: true,
        ),
        layout.timeline([
          for (final job in AppConfig.positions)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                layout.position(job),
                layout.gap(4),
                for (final task in job.tasks) _bullet(task),
              ],
            ),
        ]),
      ],
    );
  }

  Widget _education() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      layout.section('PENDIDIKAN', icon: Icons.school_outlined, first: true),
      layout.title(AppConfig.school),
      layout.gap(10),
      layout.paragraph('${AppConfig.education}\n${AppConfig.collegeYears}'),
      layout.gap(26),
      layout.title(AppConfig.secondarySchool),
      layout.gap(10),
      layout.paragraph(AppConfig.science),
      layout.section('ORGANISASI', icon: Icons.event_outlined),
      layout.title(AppConfig.organization.name),
      layout.gap(10),
      layout.paragraph(
        '${AppConfig.organization.role} · ${AppConfig.organization.period}',
      ),
      layout.gap(14),
      layout.paragraph(AppConfig.organization.task),
      layout.section('KEAHLIAN INTERPERSONAL', icon: Icons.groups_outlined),
      layout.paragraph(AppConfig.softSkills.join(' · ')),
      layout.section('BAHASA', icon: Icons.translate),
      layout.paragraph(AppConfig.languages),
    ],
  );

  Widget _qualifications() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      layout.section('KEAHLIAN', icon: Icons.tune, first: true),
      layout.skillGrid(),
    ],
  );

  // Biarkan baris mengikuti tinggi proyek terpanjang.
  Widget _projects() => LayoutBuilder(
    builder: (context, box) {
      final gutter = layout.space(48);
      final width = layout.twoColumns
          ? (box.maxWidth - gutter) / 2
          : box.maxWidth;
      return Wrap(
        spacing: gutter,
        runSpacing: layout.space(42),
        children: [
          for (final study in CaseStudies.selected)
            SizedBox(
              width: width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  layout.title(study.title),
                  layout.gap(12),
                  layout.paragraph(study.context),
                  layout.gap(4),
                  for (final step in study.steps) _bullet(step),
                  layout.gap(14),
                  for (final line in [
                    if (study.platforms.isNotEmpty)
                      'Platform · ${study.platforms.join(', ')}',
                    if (study.tools.isNotEmpty)
                      'Alat · ${study.tools.join(', ')}',
                  ])
                    Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(
                        line,
                        style: layout.font(
                          17,
                          minimum: 15,

                          weight: FontWeight.w700,
                          height: 1.55,
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      );
    },
  );

  Widget _bullet(String value) => Padding(
    padding: EdgeInsets.only(top: layout.space(14)),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('•', style: layout.font(18, height: 1.58)),
        const SizedBox(width: 12),
        Expanded(child: layout.paragraph(value)),
      ],
    ),
  );
}
