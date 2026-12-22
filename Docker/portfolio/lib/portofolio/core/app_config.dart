import 'bio_config.dart';

abstract final class AppConfig {
  static const name = BioConfig.name;
  static const publicRole =
      'Operation Control Officer | Data Analyst | Web & Mobile Developer';
  static const appTitle = '$name | $publicRole';
  // Pisahkan peran tanpa menyisakan tanda pemisah di ujung baris.
  static String roleLines(double space, {double fontSize = 18}) {
    if (space < 20 * fontSize) return publicRole.replaceAll(' | ', '\n');
    if (space < 33 * fontSize) return publicRole.replaceFirst(' | ', '\n');
    return publicRole;
  }

  static const workplace = 'Garuda Indonesia';
  static const department = 'Operation Control Centre (OCC)';
  static const division = 'Line Station Management';
  static const team = 'Performance Station Control Center';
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
    'Web & backend': ['Laravel', 'REST API'],
    'Aplikasi mobile': ['Flutter', 'Pengembangan lintas platform'],
    'Database': ['MySQL', 'Perancangan dan pengelolaan database'],
    'Analisis & pelaporan': [
      'Microsoft Excel',
      'Pengolahan, pembersihan, validasi, dan visualisasi data',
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
    task: 'Merencanakan kebutuhan konsumsi, mengurus pengadaan, dan mengatur pembagiannya selama kegiatan organisasi.',
  );
  static const current = Position(
    company: 'PT Garuda Indonesia (Persero) Tbk',
    role: 'Associate Operation Control Officer',
    unit: '$department\n$division\n$team',
    year: 2023,
    month: 1,
    tasks: [
      'Menganalisis jumlah penumpang, volume kargo, rute, dan jam operasional pesawat.',
      'Membandingkan jam terbang pilot dan awak kabin untuk membantu manajemen menilai produktivitas kru.',
      'Menyusun laporan operasional untuk kebutuhan internal dan eksternal perusahaan.',
      'Mengembangkan FSMS agar tim dapat mengelola data petugas bandara, menjadwalkan pelatihan, dan memantau penyelesaiannya.',
      'Membangun Digital Ramp Checklist untuk mencatat penanganan pesawat di darat melalui web dan perangkat seluler.',
      'Merancang dan mengelola basis data serta menghubungkan aplikasi melalui API.',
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
      'Membantu mengelola basis data dan mengintegrasikan API.',
      'Bekerja sama dengan tim dalam pengembangan aplikasi web.',
    ],
  );
  static final positions = [current, internship];
  static const intro =
      'Saya berkarier di $workplace dalam bidang pengendalian operasional penerbangan, analisis data, serta pengembangan aplikasi web dan mobile untuk mendukung digitalisasi dan efisiensi operasional perusahaan.';
  static String get summary =>
      'Saya bergabung dengan $workplace pada ${current.start}. Saya bertugas di $division dalam $department, khususnya $team. Saya menganalisis data penerbangan dan mengembangkan aplikasi web dan mobile. Melalui FSMS dan Digital Ramp Checklist, saya membantu tim bandara memantau pelatihan petugas dan mencatat pemeriksaan pesawat di darat.';
  static const interests =
      'Saya tertarik pada pengembangan perangkat lunak, otomatisasi proses bisnis, analisis data, dan pemanfaatan kecerdasan buatan dalam pengembangan aplikasi.';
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

  // Tanggal bergabung bisa berbeda dari tanggal mulai jabatan saat ini.
  String get companyPeriod =>
      until == null ? 'Masa kerja di perusahaan\n$period' : period;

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
