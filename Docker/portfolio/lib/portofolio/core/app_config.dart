import 'bio_config.dart';

abstract final class AppConfig {
  static const name = BioConfig.name;
  static const publicRole =
      'Software Engineer | Full Stack Developer | Data Analyst';
  static const appTitle = '$name | $publicRole';
  // Pisahkan peran tanpa menyisakan tanda pemisah di ujung baris.
  static String roleLines(double space) {
    if (space < 325) return publicRole.replaceAll(' | ', '\n');
    if (space < 515) return publicRole.replaceFirst(' | ', '\n');
    return publicRole;
  }

  static const workplace = 'Garuda Indonesia';
  static const department = 'Operation Control Centre';
  static const education = 'Sarjana Terapan (D4) Teknik Informatika';
  static const school = 'Politeknik Negeri Jakarta';
  static const collegeYears = '2017 – 2021';
  static const secondarySchool = 'SMA Sandikta';
  static const science = 'Ilmu Pengetahuan Alam (IPA) · 2014 – 2017';
  static const linkedInUrl = 'https://id.linkedin.com/in/ario-sutrisno';
  static const githubUrl = 'https://github.com/ariosutrisno';
  static const website = 'https://ariosutrisno.github.io/portfolio-ario/';
  static const whatsapp = '';
  static const cv = 'CV-Ario-Sutrisno.pdf';
  static const flightPhoto = 'assets/gallery/ga-flight.png';

  static const skills = {
    'Bahasa pemrograman': ['PHP', 'Dart', 'JavaScript'],
    'Web & backend': ['Laravel', 'Bun.js', 'REST API'],
    'Aplikasi mobile': ['Flutter', 'Pengembangan lintas platform'],
    'Database': ['MySQL', 'Perancangan dan pengelolaan database'],
    'Analisis & pelaporan': [
      'Microsoft Excel',
      'Pengolahan, pembersihan, validasi dan visualisasi data',
      'Pelaporan operasional',
    ],
    'Alat pengembangan': [
      'Git',
      'GitHub',
      'GitLab',
      'Docker',
      'Visual Studio Code',
    ],
    'Pengembangan berbantuan AI': ['ChatGPT', 'OpenAI Codex'],
    'Microsoft Office': ['Word', 'Excel', 'PowerPoint'],
  };
  static const softSkills = [
    'Berpikir analitis',
    'Pemecahan masalah',
    'Kerja sama tim',
    'Komunikasi',
    'Adaptasi',
    'Manajemen waktu',
    'Ketelitian',
    'Belajar berkelanjutan',
  ];
  static const languages = 'Bahasa Indonesia · Bahasa Inggris';
  static const organization = (
    name: 'Organisasi Taekwondo',
    role: 'Seksi Konsumsi',
    period: 'Oktober – November 2025',
    task: 'Merencanakan kebutuhan konsumsi serta mengurus pengadaan dan distribusinya selama kegiatan organisasi.',
  );
  static const current = Position(
    company: 'PT Garuda Indonesia (Persero) Tbk',
    role: 'Analyst & Software Engineer (Associate Officer Control Centre)',
    unit: department,
    year: 2023,
    month: 1,
    tasks: [
      'Mengolah dan memvalidasi data penumpang, kargo, rute, dan jam operasional pesawat.',
      'Menyusun laporan produksi penerbangan untuk pihak internal dan eksternal.',
      'Menganalisis jam terbang pilot dan awak kabin sebagai bahan evaluasi produktivitas.',
      'Memetakan kebutuhan sistem dari proses kerja tim operasional.',
      'Mengembangkan aplikasi web dan mobile untuk pelatihan petugas dan pemeriksaan pesawat di darat.',
      'Mengelola database dan mengintegrasikan data melalui API.',
    ],
  );
  static final internship = Position(
    company: 'PT Alan Mediatech',
    role: 'Backend Developer Intern',
    unit: 'Alan Fintech',
    year: 2020,
    month: 8,
    until: DateTime(2020, 11),
    tasks: [
      'Mengembangkan fitur backend pada website Alan Fintech.',
      'Membantu tim mengelola database dan mengintegrasikan API.',
      'Berkolaborasi dengan tim pengembang untuk membangun aplikasi web.',
    ],
  );
  static final positions = [current, internship];
  static const intro =
      'Di $workplace, saya membangun aplikasi untuk tim operasional dan menganalisis data penerbangan, dari jumlah penumpang hingga jam terbang awak pesawat.';
  static String get summary =>
      'Sejak ${current.start}, saya mengembangkan aplikasi web dan mobile, mengelola database, serta menganalisis data penerbangan. Saya membantu tim operasional beralih ke pencatatan digital dan menyiapkan laporan untuk pengambilan keputusan.';
  static const interests =
      'Saya tertarik pada otomatisasi pekerjaan rutin dan penggunaan kecerdasan buatan dalam pengembangan perangkat lunak.';
}

class Position {
  const Position({
    required this.company,
    required this.role,
    required this.unit,
    required this.year,
    required this.month,
    required this.tasks,
    this.until,
  });
  final String company, role, unit;
  final int year, month;
  final List<String> tasks;
  final DateTime? until;
  static const months = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];
  String get start => '${months[month - 1]} $year';
  String get period {
    final end = until;
    return '$start – ${end == null ? "Sekarang" : "${months[end.month - 1]} ${end.year}"}';
  }

  // Hitung bulan kalender agar panjang bulan tidak memengaruhi durasi.
  String duration(DateTime today) {
    final end = until ?? today;
    final count = (end.year - year) * 12 + end.month - month;
    if (count <= 0) return '0 bulan';
    return [
      if (count >= 12) '${count ~/ 12} tahun',
      if (count % 12 != 0) '${count % 12} bulan',
    ].join(' ');
  }
}
