import 'package:flutter_test/flutter_test.dart';

import 'package:portofolio/portofolio/core/app_config.dart';
import 'package:portofolio/portofolio/core/bio_config.dart';

void main() {
  test('public bio is configured in one place', () {
    expect(BioConfig.name, 'Ario Sutrisno');
    expect(BioConfig.email, 'sutrisnoario@gmail.com');
    expect(BioConfig.location, 'Bekasi, Jawa Barat, Indonesia');
    expect(BioConfig.nationality, 'Indonesia');
  });

  test('header initials are generated from the configured name', () {
    expect(BioConfig.initials, 'AS');
    expect(BioConfig.initialsFor('Rio S'), 'RS');
  });

  test('profile links use HTTPS and contain no whitespace', () {
    for (final link in [
      AppConfig.linkedInUrl,
      AppConfig.githubUrl,
      AppConfig.website,
    ]) {
      final uri = Uri.parse(link);
      expect(uri.scheme, 'https');
      expect(uri.host, isNotEmpty);
      expect(link, isNot(contains(RegExp(r'\s'))));
    }
  });

  test('riwayat magang dan pekerjaan diurutkan dari yang terbaru', () {
    expect(AppConfig.positions.map((job) => job.period), [
      'Januari 2023 – Sekarang',
      'Agustus 2020 – November 2020',
    ]);
    expect(AppConfig.internship.role, 'Backend Developer Intern');
    expect(AppConfig.current.role, 'Associate Operation Control Officer');
    expect(AppConfig.division, 'Line Station Management');
    expect(AppConfig.team, 'Performance Station Control Center');
    expect(AppConfig.current.unit, '${AppConfig.team}\n${AppConfig.division}');
    expect(
      AppConfig.publicRole,
      'Associate Operation Control Officer | Software Engineer | Data Analyst',
    );
  });

  test('ketiga peran tampil utuh di semua lebar', () {
    for (final width in [240.0, 360.0, 720.0]) {
      final lines = AppConfig.roleLines(width).split('\n');
      expect(lines.join(' | '), AppConfig.publicRole);
      expect(lines.any((line) => line.endsWith('|')), isFalse);
    }
  });
}
