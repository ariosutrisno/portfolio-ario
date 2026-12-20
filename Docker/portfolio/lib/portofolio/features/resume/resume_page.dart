import 'package:material_ui/material_ui.dart';

import '../../core/app_config.dart';
import '../../core/bio_config.dart';
import '../../core/design_system.dart';
import '../../core/site.dart';
import '../case_study/case_study_data.dart';

class ResumePage extends StatelessWidget {
  const ResumePage({super.key});
  @override
  Widget build(BuildContext context) {
    final cv = Contacts.cv(MediaLibrary.of(context));
    Widget heading(String label) => Padding(
      padding: const EdgeInsets.only(top: 30, bottom: 10),
      child: Semantics(
        header: true,
        child: Text(label, style: context.fonts.headlineSmall),
      ),
    );
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Column(
              children: [
                Row(
                  children: [
                    BackButton(onPressed: () => Navigator.maybePop(context)),
                    Expanded(
                      child: Text('Resume', style: context.fonts.titleLarge),
                    ),
                  ],
                ),
                const Divider(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(context.isCompact ? 18 : 36),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          BioConfig.name,
                          style: context.fonts.headlineLarge,
                        ),
                        Text(
                          AppConfig.publicRole,
                          style: context.fonts.titleLarge,
                        ),
                        heading('Profil'),
                        Text(AppConfig.intro),
                        heading('Pengalaman'),
                        for (final job in AppConfig.positions) ...[
                          Text(job.role, style: context.fonts.titleLarge),
                          Text('${job.company}\n${job.unit} · ${job.period}'),
                          for (final task in job.tasks) Text('• $task'),
                        ],
                        heading('Pendidikan'),
                        const Text(
                          '${AppConfig.education} · ${AppConfig.school}',
                        ),
                        heading('Proyek pilihan'),
                        for (final project in CaseStudies.selected) ...[
                          const SizedBox(height: 12),
                          Text(project.title, style: context.fonts.titleLarge),
                          Text(project.summary),
                        ],
                        heading('Keahlian'),
                        Wrap(
                          spacing: 14,
                          runSpacing: 6,
                          children: [
                            for (final skill in AppConfig.skills.values.expand(
                              (list) => list,
                            ))
                              Text(skill),
                          ],
                        ),
                        heading('Kontak'),
                        const Text(BioConfig.location),
                        for (final item in Contacts.links().entries)
                          TextButton(
                            onPressed: () => Contacts.open(context, item.value),
                            child: Text(
                              item.key == 'Kirim Email'
                                  ? BioConfig.email
                                  : item.key,
                            ),
                          ),
                        if (cv != null)
                          FilledButton(
                            onPressed: () =>
                                Contacts.open(context, cv, download: true),
                            child: const Text('Unduh CV'),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
