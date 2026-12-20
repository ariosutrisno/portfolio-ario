import 'bio_config.dart';

abstract final class AppConfig {
  static const name = BioConfig.name;
  static const publicRole = 'Software Engineer & Data Analyst';
  static const appTitle = '$name | $publicRole';
  static const workplace = 'Garuda Indonesia';
  static const department = 'Operation Control Centre';
  static const education = 'D4 Teknik Informatika';
  static const school = 'Politeknik Negeri Jakarta';
  static const internship = (
    company: 'PT Alan Mediatech',
    role: 'Backend Developer',
    task: 'Mengembangkan sisi server untuk proyek website.',
  );
  static const linkedInUrl = 'https://id.linkedin.com/in/ario-sutrisno';
  static const githubUrl = 'https://github.com/ariosutrisno';
  static const whatsapp = '';
  static const cv = 'CV-Ario-Sutrisno.pdf';
  static const skills = {
    'Web Development': ['Laravel', 'PHP', 'HTML', 'CSS'],
    'Mobile Development': ['Flutter', 'Dart'],
    'Backend Development': ['Bun.js', 'REST API'],
    'Data Analytics': [
      'Microsoft Excel',
      'Data Processing',
      'Data Analysis',
      'Data Reporting',
    ],
    'Development Tools': ['Git', 'GitHub', 'Docker', 'Visual Studio Code'],
    'AI & Produktivitas': ['ChatGPT', 'OpenAI Codex', 'Microsoft Office'],
  };
  static const positions = [
    Position(
      company: 'PT Garuda Indonesia (Persero) Tbk',
      role: 'Software Engineer & Analyst',
      unit: department,
      year: 2023,
      month: 1,
      tasks: [
        'Mengembangkan aplikasi web serta aplikasi mobile untuk Android dan iOS.',
        'Mengembangkan sistem pelatihan Ground Staff dan mengintegrasikan data melalui API.',
        'Mengolah data produksi penerbangan dan merekap jam terbang pilot.',
        'Menyusun laporan operasional dan membantu tim beralih ke proses kerja digital.',
      ],
    ),
  ];
  static Position get current => positions.first;
  static String get intro =>
      'Sejak ${current.start}, saya mengembangkan aplikasi dan mengolah data untuk mendukung operasional penerbangan di $workplace.';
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
