import 'package:material_ui/material_ui.dart';

import '../../core/app_config.dart';
import '../case_study/case_study_data.dart';
import 'document_view.dart';

class ResumePage extends StatelessWidget {
  const ResumePage({super.key});

  @override
  Widget build(BuildContext context) => DocumentView(
    style: DocumentStyle.resume,
    content: (layout) {
      final job = AppConfig.current;
      final intern = AppConfig.internship;
      final layoutWidth =
          (layout.available - layout.margin * 2) / layout.textScale;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          layout.identity(context),
          layout.section('RINGKASAN'),
          layout.paragraph(AppConfig.summary),
          layout.section('PENGALAMAN'),
          layout.position(job),
          layout.gap(18),
          layout.paragraph(
            'Saya menganalisis data penumpang, kargo, rute, dan jam operasional pesawat untuk laporan internal dan eksternal. Saya juga meninjau produktivitas pilot dan awak kabin, mengembangkan aplikasi, serta mengelola database operasional.',
          ),
          layout.gap(38),
          layout.position(intern),
          layout.gap(18),
          layout.paragraph(
            'Bersama tim, saya mengembangkan fitur backend Alan Fintech, membantu mengelola database, dan mengintegrasikan API.',
          ),
          layout.section('PROYEK PILIHAN'),
          for (final (index, project) in CaseStudies.selected.indexed) ...[
            if (index > 0) layout.gap(34),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (layoutWidth >= 300)
                  SizedBox(
                    width: layout.space(72),
                    child: Text(
                      (index + 1).toString().padLeft(2, '0'),
                      style: layout.font(
                        30,
                        minimum: 22,
                        height: 1.2,
                        color: layout.style.accent,
                        weight: FontWeight.w700,
                      ),
                    ),
                  ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      layout.title(project.title),
                      layout.gap(10),
                      layout.paragraph(project.summary),
                    ],
                  ),
                ),
              ],
            ),
          ],
          layout.section('PENDIDIKAN'),
          layout.title(AppConfig.school),
          layout.gap(10),
          layout.paragraph('${AppConfig.education}\n${AppConfig.collegeYears}'),
          layout.section('KEAHLIAN UTAMA'),
          for (final (label, skills) in const [
            (
              'Pengembangan aplikasi',
              'PHP, Dart, JavaScript, Laravel, Bun.js, REST API, Flutter, MySQL',
            ),
            (
              'Data dan pelaporan',
              'Microsoft Excel, pengolahan dan validasi data, pelaporan, Word, PowerPoint',
            ),
            (
              'Alat pengembangan',
              'Git, GitHub, GitLab, Docker, Visual Studio Code, ChatGPT, OpenAI Codex',
            ),
          ]) ...[
            layout.heading(
              label,
              layout.font(20, minimum: 18, weight: FontWeight.w700),
            ),
            layout.gap(6),
            layout.paragraph(skills),
            layout.gap(18),
          ],
          layout.section('KEAHLIAN INTERPERSONAL'),
          layout.paragraph(AppConfig.softSkills.take(6).join(' · ')),
          layout.section('BAHASA'),
          layout.paragraph(AppConfig.languages),
          layout.gap(46),
          layout.rule(),
          layout.gap(22),
          layout.github(context),
          layout.gap(60),
        ],
      );
    },
  );
}
