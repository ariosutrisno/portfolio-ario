class CaseStudyData {
  const CaseStudyData({
    required this.slug,
    required this.title,
    required this.summary,
    required this.categories,
    required this.context,
    required this.role,
    required this.goal,
    required this.steps,
    this.tools = const [],
    this.platforms = const [],
  });
  final String slug, title, summary, context, role, goal;
  final List<String> categories, tools, platforms, steps;
}

abstract final class CaseStudies {
  static const production = CaseStudyData(
    slug: 'produksi',
    title: 'Flight Production Data Reporting',
    summary: 'Laporan produksi penerbangan berdasarkan penumpang, kargo, rute, dan jam operasional pesawat.',
    categories: ['Data Analytics'],
    tools: ['Microsoft Excel', 'Skywise', 'Dashboard GA'],
    context: 'Tim internal dan pihak eksternal membutuhkan data produksi yang konsisten untuk meninjau kinerja penerbangan.',
    role: 'Saya menyiapkan dan menganalisis data produksi penerbangan.',
    goal: 'Menyediakan laporan berkala yang dapat digunakan untuk memantau kinerja operasional.',
    steps: [
      'Mengumpulkan, menggabungkan, membersihkan, dan memvalidasi data penerbangan.',
      'Mengolah data penumpang, kargo, rute, dan jam operasional pesawat.',
      'Menyusun laporan bulanan dan triwulanan untuk kebutuhan internal dan eksternal.',
    ],
  );
  static const cockpit = CaseStudyData(
    slug: 'cockpit',
    title: 'Cockpit & Cabin Crew Productivity',
    summary: 'Analisis produktivitas pilot dan awak kabin berdasarkan jam terbang dan jumlah kru aktif.',
    categories: ['Data Analytics'],
    tools: ['Microsoft Excel'],
    context: 'Manajemen perlu meninjau jam terbang menurut jabatan, jenis pesawat, dan periode.',
    role: 'Saya mengolah catatan jam terbang dan menyajikan perbandingan produktivitas awak pesawat.',
    goal: 'Membantu manajemen mengevaluasi produktivitas pilot dan awak kabin.',
    steps: [
      'Mengelola data jam terbang dan jumlah kru aktif.',
      'Mengelompokkan data berdasarkan jabatan, jenis pesawat, dan periode.',
      'Menghitung total dan rata-rata jam terbang.',
      'Menyusun laporan dan visualisasi data untuk evaluasi manajemen.',
    ],
  );
  static const fsms = CaseStudyData(
    slug: 'fsms',
    title: 'FSMS (FOO Station Management System)',
    summary: 'Sistem pengelolaan personel, jadwal, dan pelatihan Ground Staff di bandara domestik dan internasional.',
    categories: ['Website'],
    platforms: ['Web'],
    context: 'Pelatihan petugas operasional yang ditangani Garuda Indonesia berlangsung di berbagai bandara.',
    role: 'Saya mengembangkan aplikasi web untuk mengelola data personel dan memantau pelatihan.',
    goal: 'Memudahkan tim mengetahui kebutuhan dan status pelatihan tiap petugas.',
    steps: [
      'Mengelola database personel dan lokasi bandara.',
      'Mengatur jadwal dan kebutuhan pelatihan.',
      'Memantau penyelesaian pelatihan tiap petugas.',
      'Menyediakan laporan perkembangan pelatihan untuk evaluasi manajemen.',
    ],
  );
  static const digitalRamp = CaseStudyData(
    slug: 'digital-ramp-checklist',
    title: 'Digital Ramp Checklist',
    summary: 'Aplikasi web dan mobile untuk mencatat penanganan pesawat, pemeriksaan keselamatan, dan keterlambatan di area ramp.',
    categories: ['Website', 'Mobile'],
    platforms: ['Android', 'iOS', 'Web'],
    tools: ['Flutter', 'Laravel', 'REST API', 'MySQL'],
    context: 'Saat pesawat berada di darat, petugas perlu mencatat waktu aktivitas, hasil pemeriksaan, dan informasi keterlambatan.',
    role: 'Saya mengembangkan alur pencatatan, verifikasi, dan pelaporan untuk petugas di area ramp.',
    goal: 'Memudahkan petugas meninjau kembali riwayat penanganan pesawat.',
    steps: [
      'Mengelola penugasan petugas operasional.',
      'Mencatat informasi penerbangan dan waktu pelaksanaan aktivitas.',
      'Mendokumentasikan hasil pemeriksaan keselamatan dan informasi keterlambatan.',
      'Mendukung verifikasi melalui tanda tangan digital.',
      'Menghasilkan laporan PDF dan menyimpan riwayat aktivitas digital.',
    ],
  );
  static const selected = [production, cockpit, fsms, digitalRamp];
  static List<String> get filters => [
    'Semua',
    ...{for (final study in selected) ...study.categories},
  ];
  static List<CaseStudyData> filter(String category) => category == 'Semua'
      ? selected
      : selected.where((p) => p.categories.contains(category)).toList();
}
