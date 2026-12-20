import 'package:material_ui/material_ui.dart';

import '../../core/app_config.dart';
import '../case_study/case_study_data.dart';
import 'document_view.dart';

class ResumePage extends StatelessWidget {
  const ResumePage({super.key});

  static final _projects = [
    (
      title: CaseStudies.digitalRamp.title,
      description:
          'Aplikasi Android, iOS, dan web untuk mencatat pemeriksaan di ramp.',
    ),
    (
      title: CaseStudies.fsms.title,
      description:
          'Website untuk mengelola pelatihan Ground Staff di berbagai station.',
    ),
    (
      title: 'Analisis Data Penerbangan',
      description: 'Rekap data produksi dan jam terbang pilot menggunakan Microsoft Excel.',
    ),
  ];

  @override
  Widget build(BuildContext context) => DocumentView(
    style: DocumentStyle.resume,
    content: (layout) {
      final job = AppConfig.current;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _section(layout, 'RESUME'),
          layout.gap(10),
          layout.identity(),
          layout.gap(38),
          _section(layout, 'PENGALAMAN'),
          layout.gap(16),
          Text(
            AppConfig.workplace,
            style: layout.font(37, minimum: 21, weight: FontWeight.w900),
          ),
          layout.gap(4),
          Wrap(
            spacing: layout.px(20),
            runSpacing: 4,
            children: [
              Text(job.unit, style: layout.font(27)),
              if (!layout.compact) Text('/', style: layout.font(27)),
              Text(job.period, style: layout.font(27)),
            ],
          ),
          layout.gap(11),
          Text(
            'Saya mengembangkan aplikasi web dan seluler serta mengolah data penerbangan untuk laporan internal dan eksternal.',
            style: layout.font(27),
          ),
          layout.gap(38),
          _section(layout, 'PROYEK PILIHAN'),
          for (final (index, project) in _projects.indexed) ...[
            layout.gap(index == 0 ? 21 : 26),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: layout.px(86).clamp(42, 86),
                  child: Text(
                    (index + 1).toString().padLeft(2, '0'),
                    style: layout.font(
                      47,
                      minimum: 24,
                      color: layout.style.accent,
                      weight: FontWeight.w900,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      border: Border(
                        left: BorderSide(color: Color(0xffc6d7e4), width: 2),
                      ),
                    ),
                    padding: EdgeInsets.only(left: layout.px(28).clamp(12, 28)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        layout.heading(
                          project.title,
                          layout.font(31, minimum: 18, weight: FontWeight.w900),
                        ),
                        layout.gap(3),
                        Text(project.description, style: layout.font(22)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
          layout.gap(48),
          _section(layout, 'KEAHLIAN UTAMA'),
          layout.gap(18),
          Text(
            'Flutter   •   Laravel   •   Bun.js   •   MySQL   •   REST API   •   Excel',
            style: layout.font(28, minimum: 16, height: 1.45),
          ),
          layout.gap(42),
          const _LightRule(),
          layout.gap(26),
          layout.github(context),
          layout.gap(70),
        ],
      );
    },
  );

  Widget _section(DocumentLayout layout, String title) => Row(
    children: [
      ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: layout.available - 2 * layout.margin - 40,
        ),
        child: layout.heading(
          title,
          layout.font(
            31,
            minimum: 17,
            weight: FontWeight.w900,
            tracking: 2,
            color: layout.style.accent,
          ),
        ),
      ),
      const SizedBox(width: 14),
      const Expanded(child: _LightRule()),
    ],
  );
}

class _LightRule extends StatelessWidget {
  const _LightRule();
  @override
  Widget build(BuildContext context) => Container(
    height: 2,
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xffb6c6d5), Colors.white, Color(0xffbdc9d7)],
        stops: [0, .85, 1],
      ),
    ),
  );
}
