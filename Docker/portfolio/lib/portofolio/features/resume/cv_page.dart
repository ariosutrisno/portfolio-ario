import 'package:material_ui/material_ui.dart';

import '../../core/app_config.dart';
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
  static const _skills = [
    (Icons.phone_android, 'Web dan seluler', 'Laravel, PHP, Flutter, Dart'),
    (Icons.storage_rounded, 'Backend dan database', 'Bun.js, REST API, MySQL'),
    (
      Icons.bar_chart,
      'Analisis dan pelaporan',
      'Microsoft Excel\nMicrosoft Office',
    ),
    (Icons.code, 'Alat pengembangan', 'GitHub, Docker\nChatGPT, Codex'),
  ];

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          SizedBox(width: layout.px(72), child: _line(3)),
          const SizedBox(width: 12),
          Expanded(
            child: layout.heading(
              'CURRICULUM VITAE',
              layout.font(
                24,
                minimum: 14,
                tracking: 4,
                weight: FontWeight.w800,
                color: layout.style.accent,
              ),
            ),
          ),
        ],
      ),
      layout.gap(9),
      layout.identity(),
      layout.gap(27),
      _line(3),
      layout.gap(32),
      if (layout.twoColumns)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 60,
              child: Padding(
                padding: EdgeInsets.only(right: layout.px(24)),
                child: _experience(),
              ),
            ),
            Expanded(
              flex: 40,
              child: Container(
                decoration: const BoxDecoration(
                  border: Border(left: BorderSide(color: DocumentLayout.teal)),
                ),
                padding: EdgeInsets.only(left: layout.px(32)),
                child: _qualifications(context),
              ),
            ),
          ],
        )
      else ...[
        _experience(),
        _divider(),
        _qualifications(context),
      ],
      layout.gap(40),
    ],
  );

  Widget _experience() {
    final job = AppConfig.current;
    const internship = AppConfig.internship;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _section(Icons.business_center_rounded, 'PENGALAMAN KERJA'),
        layout.gap(23),
        _entry(
          AppConfig.workplace,
          '${job.role}\n${job.unit}\n${job.period}',
          primary: true,
        ),
        layout.gap(32),
        _group(Icons.laptop_mac, 'Pengembangan aplikasi', [
          _bullet(
            'Mengembangkan Ramp Checklist Digital untuk Android, iOS, dan web agar petugas dapat mencatat pemeriksaan pesawat di darat.',
          ),
          _bullet(
            'Membangun FSMS (FOO Station Management System) untuk mengelola pelatihan Ground Staff di berbagai station Garuda Indonesia.',
          ),
        ]),
        layout.gap(29),
        _group(Icons.storage_rounded, 'Pengelolaan data', [
          _bullet('Merancang database dan menghubungkan aplikasi melalui API.'),
          _bullet(
            'Mengolah data produksi penerbangan dan jam terbang pilot dengan Microsoft Excel.',
          ),
          _bullet(
            'Menyusun laporan operasional untuk pihak internal dan eksternal.',
          ),
        ]),
        _divider(),
        _section(Icons.school, 'MAGANG'),
        layout.gap(16),
        _entry(internship.company, internship.role),
        Padding(
          padding: EdgeInsets.only(left: layout.px(32)),
          child: _bullet(internship.task),
        ),
      ],
    );
  }

  Widget _qualifications(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _section(Icons.school, 'PENDIDIKAN'),
      layout.gap(22),
      _entry(AppConfig.school, AppConfig.education),
      _divider(),
      _section(Icons.settings, 'KEAHLIAN'),
      for (final (icon, group, skills) in _skills) ...[
        layout.gap(37),
        _group(icon, group, [
          layout.gap(3),
          Text(skills, style: layout.font(22)),
        ]),
      ],
      _divider(),
      _section(Icons.code, 'GITHUB'),
      layout.gap(21),
      _marked(layout.github(context)),
    ],
  );

  Widget _line([double thickness = 1.5]) =>
      Container(height: thickness, color: DocumentLayout.teal);

  Widget _divider() => Padding(
    padding: EdgeInsets.symmetric(vertical: layout.px(29).clamp(20, 29)),
    child: _line(),
  );

  Widget _section(IconData icon, String label) => LayoutBuilder(
    builder: (context, box) {
      final size = layout.px(44).clamp(26.0, 44.0);
      return Row(
        children: [
          Icon(icon, size: size, color: layout.style.accent),
          const SizedBox(width: 12),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: box.maxWidth - size - 38),
            child: layout.heading(
              label,
              layout.font(
                30,
                minimum: 17,
                weight: FontWeight.w900,
                color: layout.style.accent,
                tracking: 1.5,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: _line()),
        ],
      );
    },
  );

  Widget _marked(Widget child) => Container(
    decoration: BoxDecoration(
      border: Border(
        left: BorderSide(
          color: DocumentLayout.teal,
          width: layout.px(8).clamp(4, 8),
        ),
      ),
    ),
    padding: EdgeInsets.only(left: layout.px(18).clamp(10, 18)),
    child: child,
  );

  Widget _entry(String title, String detail, {bool primary = false}) => _marked(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        layout.heading(
          title,
          layout.font(
            primary ? 35 : 26,
            minimum: 18,
            weight: FontWeight.w900,
            height: 1.15,
          ),
        ),
        layout.gap(4),
        Text(detail, style: layout.font(primary ? 25 : 22, height: 1.16)),
      ],
    ),
  );

  Widget _group(IconData icon, String title, List<Widget> content) {
    final size = layout.px(58).clamp(36.0, 58.0);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: const Color(0xffd9f0ee),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: layout.style.accent, size: size * .65),
        ),
        SizedBox(width: layout.px(17).clamp(10, 17)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              layout.heading(
                title,
                layout.font(
                  23.5,
                  minimum: 17,
                  weight: FontWeight.w900,
                  tracking: -.5,
                ),
              ),
              ...content,
            ],
          ),
        ),
      ],
    );
  }

  Widget _bullet(String value) => Padding(
    padding: EdgeInsets.only(top: layout.px(9).clamp(6, 9)),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '•  ',
          style: layout.font(
            20,
            color: DocumentLayout.teal,
            weight: FontWeight.w900,
          ),
        ),
        Expanded(child: Text(value, style: layout.font(20, height: 1.16))),
      ],
    ),
  );
}
