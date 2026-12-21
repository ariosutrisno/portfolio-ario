import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portofolio/portofolio/app.dart';
import 'package:portofolio/portofolio/core/app_config.dart';
import 'package:portofolio/portofolio/core/design_system.dart';
import 'package:portofolio/portofolio/core/site.dart';
import 'package:portofolio/portofolio/features/case_study/case_study_data.dart';
import 'package:portofolio/portofolio/features/case_study/case_study_page.dart';
import 'package:portofolio/portofolio/features/portfolio/work_section.dart';

void main() {
  test('durasi kerja memakai selisih bulan kalender', () {
    final job = AppConfig.current;
    expect(job.start, 'Januari 2023');
    expect(job.duration(DateTime(2023, 1)), '0 bulan');
    expect(job.duration(DateTime(2023, 2, 28)), '1 bulan');
    expect(job.duration(DateTime(2024, 1)), '1 tahun');
    expect(job.duration(DateTime(2026, 12, 31)), '3 tahun 11 bulan');
  });
  test('kategori tidak menduplikasi proyek', () {
    expect(
      CaseStudies.filter('Semua').map((p) => p.slug).toSet(),
      hasLength(4),
    );
    expect(CaseStudies.filter('Website'), [
      CaseStudies.fsms,
      CaseStudies.digitalRamp,
    ]);
    expect(CaseStudies.filter('Mobile'), [CaseStudies.digitalRamp]);
    expect(CaseStudies.filter('Data Analytics'), hasLength(2));
    expect(
      CaseStudies.production.tools,
      containsAll(['Skywise', 'Dashboard GA']),
    );
    expect(CaseStudies.digitalRamp.platforms, ['Android', 'iOS', 'Web']);
    expect(CaseStudies.filter('arsip'), isEmpty);
    expect(CaseStudies.fsms.summary, contains('pelatihan Ground Staff'));
  });
  test('kontak tersedia saja, format tautan valid', () {
    expect(
      Contacts.links(
        git: '',
        linkedIn: 'https://',
        email: 'salah',
        phone: '08',
      ).isEmpty,
      isTrue,
    );
    final links = Contacts.links(phone: '628123456789');
    expect(links['WhatsApp'].toString(), 'https://wa.me/628123456789');
    expect(links['Kirim Email']?.scheme, 'mailto');
    expect(links['GitHub']?.host, 'github.com');
    expect(links['LinkedIn']?.host, 'id.linkedin.com');
  });
  test('CV opsional mendukung base href lokal dan Pages', () {
    expect(Contacts.cv({}), isNull);
    for (final base in [
      'http://localhost:8080/',
      'https://ariosutrisno.github.io/portfolio-ario/',
    ]) {
      expect(
        Contacts.cv({
          'assets/${AppConfig.cv}',
        }, base: Uri.parse(base)).toString(),
        '${base}assets/assets/${AppConfig.cv}',
      );
    }
    expect(
      MediaLibrary.gallery({
        'assets/fsms-02.webp',
        'assets/fsms-01.webp',
        'assets/hero.webp',
      }, 'fsms'),
      ['assets/fsms-01.webp', 'assets/fsms-02.webp'],
    );
  });
  for (final theme in [AppTheme.light, AppTheme.dark]) {
    test('kontras WCAG ${theme.brightness}', () {
      double ratio(Color a, Color b) {
        final values = [a.computeLuminance(), b.computeLuminance()]..sort();
        return (values.last + .05) / (values.first + .05);
      }

      final c = theme.colorScheme;
      for (final surface in [c.surface, c.surfaceContainerLow]) {
        for (final ink in [
          c.primary,
          c.secondary,
          c.onSurface,
          c.onSurfaceVariant,
        ]) {
          expect(ratio(ink, surface), greaterThanOrEqualTo(4.5));
        }
        expect(ratio(c.outline, surface), greaterThanOrEqualTo(3));
      }
      expect(ratio(c.onPrimary, c.primary), greaterThanOrEqualTo(4.5));
    });
  }
  testWidgets(
    'tema tersimpan, kontak kosong disembunyikan dan tautan bisa dibuka',
    (tester) async {
      final channel = tester.binding.defaultBinaryMessenger;
      final calls = <MethodCall>[];
      channel.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        calls.add(call);
        return null;
      });
      addTearDown(
        () => channel.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      bool saved = false;
      await tester.pumpWidget(
        PortfolioApp(
          saveTheme: (value) async {
            saved = value;
          },
        ),
      );
      expect(find.text('Unduh CV'), findsNothing);
      expect(find.text('WhatsApp'), findsNothing);
      await tester.tap(find.byTooltip('Aktifkan mode gelap'));
      await tester.pumpAndSettle();
      expect(saved, isTrue);
      expect(
        Theme.of(tester.element(find.byType(WorkSection))).brightness,
        Brightness.dark,
      );
      final copy = find.byTooltip('Salin email');
      await tester.ensureVisible(copy);
      await tester.pumpAndSettle();
      await tester.tap(copy);
      await tester.pumpAndSettle();
      expect(
        calls.where((call) => call.method == 'Clipboard.setData'),
        hasLength(1),
      );
      expect(find.text('Berhasil disalin.'), findsOneWidget);
      await tester.pumpWidget(
        PortfolioApp(
          key: const ValueKey('reload'),
          initialDark: saved,
          assets: const {'assets/CV-Ario-Sutrisno.pdf'},
        ),
      );
      expect(find.byTooltip('Aktifkan mode terang'), findsOneWidget);
      expect(find.text('Unduh CV'), findsWidgets);
    },
  );
  testWidgets('filter, keyboard, fokus dialog, Escape dan posisi gulir', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1366, 820);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const PortfolioApp());
    await tester.tap(find.byKey(const ValueKey('nav-work')));
    await tester.pumpAndSettle();
    expect(
      find.text('Karya & Pengalaman Proyek').hitTestable(),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const ValueKey('filter-Mobile')));
    await tester.pumpAndSettle();
    expect(find.byType(ProjectCard), findsOneWidget);
    expect(find.text('Digital Ramp Checklist'), findsOneWidget);
    final card = find.byType(ProjectCard);
    final ink = find.descendant(of: card, matching: find.byType(InkWell));
    final focus = tester.widget<InkWell>(ink).focusNode!;
    focus.requestFocus();
    await tester.pumpAndSettle();
    final top = tester.getTopLeft(card).dy;
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.byType(CaseStudyPage), findsOneWidget);
    expect(focus.hasFocus, isFalse);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(CaseStudyPage), findsNothing);
    expect(focus.hasFocus, isTrue);
    expect(tester.getTopLeft(card).dy, closeTo(top, 1));
    await tester.tap(find.byKey(const ValueKey('filter-Data Analytics')));
    await tester.pumpAndSettle();
    expect(find.byType(ProjectCard), findsNWidgets(2));
    await tester.tap(find.byKey(const ValueKey('nav-contact')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kembali ke atas'));
    await tester.pumpAndSettle();
    expect(find.text('Lihat Portofolio').hitTestable(), findsOneWidget);
  });
  testWidgets('galeri, tanpa permintaan gambar yang tidak terdaftar', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: StudyGallery(['1.webp', '2.webp'], 'FSMS')),
      ),
    );
    expect(find.text('1 / 2'), findsOneWidget);
    await tester.tap(find.byTooltip('Gambar berikutnya'));
    await tester.pumpAndSettle();
    expect(find.text('2 / 2'), findsOneWidget);
    await tester.tap(find.byTooltip('Gambar sebelumnya'));
    await tester.pumpAndSettle();
    expect(find.text('1 / 2'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  for (final scale in [1.25, 1.5, 2.0]) {
    testWidgets('menu dan modal pada 320 px, skala $scale', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 640);
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const PortfolioApp());
      await tester.tap(find.byTooltip('Buka menu'));
      await tester.pumpAndSettle();
      final work = find.descendant(
        of: find.byType(Drawer),
        matching: find.text('Portofolio'),
      );
      await tester.ensureVisible(work);
      await tester.tap(work);
      await tester.pumpAndSettle();
      expect(find.byType(Drawer), findsNothing);
      expect(
        tester.getTopLeft(find.text('Karya & Pengalaman Proyek')).dy,
        inInclusiveRange(68, 200),
      );
      final link = find.text('Lihat Detail').first;
      await Scrollable.ensureVisible(tester.element(link), alignment: .5);
      await tester.pumpAndSettle();
      await tester.tap(link);
      await tester.pumpAndSettle();
      expect(find.byTooltip('Tutup detail'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(CaseStudyPage), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }
}
