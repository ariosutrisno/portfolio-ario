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
          layout.section('RINGKASAN', icon: Icons.person_outline),
          layout.paragraph(AppConfig.summary),
          layout.section('PENGALAMAN', icon: Icons.work_outline),
          layout.position(job),
          layout.gap(18),
          layout.paragraph(
            'Saya menyusun laporan penerbangan untuk tim internal dan pihak eksternal. Dalam analisis produktivitas awak pesawat, saya membandingkan jam terbang berdasarkan jabatan, jenis pesawat, dan periode.',
          ),
          layout.gap(38),
          layout.position(intern),
          layout.gap(18),
          layout.paragraph(
            'Bersama tim Alan Fintech, saya mengembangkan fitur backend, mengelola basis data, dan membantu menghubungkan aplikasi melalui API.',
          ),
          layout.section('PROYEK PILIHAN', icon: Icons.folder_open_outlined),
          for (final (index, project) in CaseStudies.selected.indexed) ...[
            if (index > 0) layout.gap(34),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (layoutWidth >= 300)
                  SizedBox(
                    width: layout.space(59),
                    child: Text(
                      (index + 1).toString().padLeft(2, '0'),
                      style: layout.font(
                        26,
                        minimum: 20,
                        height: 1.2,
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
                      layout.paragraph(project.role),
                    ],
                  ),
                ),
              ],
            ),
          ],
          layout.section('PENDIDIKAN', icon: Icons.school_outlined),
          layout.title(AppConfig.school),
          layout.gap(10),
          layout.paragraph('${AppConfig.education}\n${AppConfig.collegeYears}'),
          layout.section('KEAHLIAN UTAMA', icon: Icons.tune),
          for (final (index, (label, skills)) in const [
            (
              'Pengembangan aplikasi',
              'PHP, Dart, JavaScript, Laravel, Bun.js, REST API, Flutter, MySQL',
            ),
            (
              'Data dan pelaporan',
              'Pengolahan, validasi, dan visualisasi data dengan Microsoft Excel. Penyusunan laporan dan presentasi dengan Word dan PowerPoint.',
            ),
            (
              'Alat pengembangan',
              'Git, GitHub, GitLab, Docker, Visual Studio Code, ChatGPT, OpenAI Codex',
            ),
          ].indexed) ...[
            if (index > 0) layout.gap(20),
            layout.heading(
              label,
              layout.font(20, minimum: 18, weight: FontWeight.w700),
            ),
            layout.gap(6),
            layout.paragraph(skills),
          ],
          layout.section('KEAHLIAN INTERPERSONAL', icon: Icons.groups_outlined),
          layout.paragraph(AppConfig.softSkills.take(6).join(' · ')),
          layout.section('BAHASA', icon: Icons.translate),
          layout.paragraph(AppConfig.languages),
          layout.gap(60),
        ],
      );
    },
  );
}
