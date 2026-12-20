class CaseStudyData {
  const CaseStudyData({
    required this.slug,
    required this.title,
    required this.summary,
    required this.categories,
    required this.context,
    required this.role,
    required this.goal,
    this.tools = const [],
    this.process,
    this.outcome,
  });
  final String slug, title, summary, context, role, goal;
  final List<String> categories, tools;
  final String? process, outcome;
}

abstract final class CaseStudies {
  static const fsms = CaseStudyData(
    slug: 'fsms',
    title: 'FSMS (FOO Station Management System)',
    summary: 'Aplikasi web untuk mengelola pelatihan Ground Staff yang ditangani Garuda Indonesia di berbagai station.',
    categories: ['Website'],
    context: 'Administrasi pelatihan mencakup informasi dari beberapa station. Tim perlu menata informasi itu agar mudah ditelusuri.',
    role: 'Saya mengembangkan sistem web untuk mengatur informasi pelatihan Ground Staff.',
    goal: 'Membantu tim mengelola administrasi pelatihan lintas station.',
  );
  static const digitalRamp = CaseStudyData(
    slug: 'digital-ramp-checklist',
    title: 'Ramp Checklist Digital',
    summary: 'Daftar periksa digital untuk mencatat dan memantau aktivitas pesawat di area ramp.',
    categories: ['Website', 'Mobile'],
    tools: ['Flutter', 'Laravel', 'REST API', 'MySQL'],
    context: 'Saat pesawat berada di darat, petugas perlu mencatat pemeriksaan dan memantau aktivitas di area ramp.',
    role: 'Saya mengembangkan aplikasi web dan mobile untuk mendukung pekerjaan petugas di area ramp.',
    goal: 'Memudahkan petugas mencatat aktivitas saat pemeriksaan berlangsung.',
    process: 'Saya menerjemahkan daftar periksa operasional ke dalam alur pencatatan digital.',
  );
  static const production = CaseStudyData(
    slug: 'produksi',
    title: 'Data Produksi Penerbangan',
    summary:
        'Pengolahan data produksi penerbangan untuk pemantauan dan pelaporan.',
    categories: ['Data Analytics'],
    tools: ['Microsoft Excel'],
    context: 'Tim memerlukan data produksi penerbangan yang siap dipakai dalam laporan.',
    role: 'Saya mengolah dan menganalisis data produksi penerbangan di Excel.',
    goal: 'Menyediakan bahan bagi tim untuk memantau produksi penerbangan.',
  );
  static const cockpit = CaseStudyData(
    slug: 'cockpit',
    title: 'Cockpit Flying Hours',
    summary: 'Rekapitulasi jam terbang pilot untuk kebutuhan pemantauan operasional.',
    categories: ['Data Analytics'],
    tools: ['Microsoft Excel'],
    context: 'Jam terbang pilot perlu direkap agar tim dapat meninjaunya dalam laporan.',
    role: 'Saya mengolah catatan jam terbang dan menyusun rekap di Excel.',
    goal: 'Mendukung peninjauan dan pelaporan jam terbang pilot.',
  );
  static const reporting = CaseStudyData(
    slug: 'reporting',
    title: 'Operational Reporting',
    summary: 'Laporan operasional penerbangan untuk tim internal dan pihak eksternal.',
    categories: ['Data Analytics'],
    tools: ['Microsoft Excel', 'Microsoft Office'],
    context: 'Pembaca di dalam dan di luar perusahaan memerlukan informasi operasional untuk kebutuhan yang berbeda.',
    role: 'Saya menyiapkan data, menyusun laporan, dan menyajikan informasi penerbangan.',
    goal: 'Menyampaikan informasi operasional sesuai kebutuhan pembaca.',
  );
  static const selected = [fsms, digitalRamp, production, cockpit, reporting];
  static List<String> get filters => [
    'Semua',
    ...{for (final study in selected) ...study.categories},
  ];
  static List<CaseStudyData> filter(String category) => category == 'Semua'
      ? selected
      : selected.where((p) => p.categories.contains(category)).toList();
}
