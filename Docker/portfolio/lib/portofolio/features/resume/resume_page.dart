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
          layout.timeline([
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                layout.position(job),
                layout.gap(12),
                layout.paragraph(
                  'Saya menyusun laporan penerbangan untuk tim internal dan pihak eksternal. Dalam analisis produktivitas awak pesawat, saya membandingkan jam terbang berdasarkan jabatan, jenis pesawat, dan periode.',
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                layout.position(intern),
                layout.gap(12),
                layout.paragraph(
                  'Bersama tim Alan Fintech, saya mengembangkan fitur backend, mengelola basis data, dan membantu menghubungkan aplikasi melalui API.',
                ),
              ],
            ),
          ]),
          layout.section('PROYEK PILIHAN', icon: Icons.folder_open_outlined),
          for (final (index, project) in CaseStudies.selected.indexed) ...[
            if (index > 0) layout.gap(34),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (layoutWidth >= 300)
                  SizedBox(
                    width: layout.space(59),
                    child: Icon(
                      const [
                        Icons.bar_chart,
                        Icons.flight_takeoff,
                        Icons.school_outlined,
                        Icons.fact_check_outlined,
                      ][index],
                      color: layout.style.accent,
                      size: layout.space(30),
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
          layout.skillGrid(),
          layout.section('KEAHLIAN INTERPERSONAL', icon: Icons.groups_outlined),
          layout.paragraph(AppConfig.softSkills.take(6).join(' · ')),
          layout.section('BAHASA', icon: Icons.translate),
          layout.paragraph(AppConfig.languages),
          layout.gap(24),
        ],
      );
    },
  );
}
