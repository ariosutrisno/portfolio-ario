import 'package:flutter/services.dart' show appBuildName, appBuildNumber;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:portofolio/portofolio/app.dart';
import 'package:portofolio/portofolio/features/portfolio/profile_sections.dart';

void main() {
  const viewports = <String, Size>{
    'narrow embedded web': Size(240, 480),
    'tiny legacy viewport': Size(280, 653),
    'small Android': Size(320, 568),
    'standard Android': Size(360, 800),
    'small phone': Size(375, 812),
    'compact laptop': Size(1280, 800),
    'large laptop': Size(1440, 900),
    'modern phone': Size(390, 844),
    'modern phone landscape': Size(844, 390),
    'large phone': Size(430, 932),
    'small foldable': Size(600, 960),
    'small foldable landscape': Size(960, 600),
    'mobile breakpoint': Size(680, 960),
    'tablet portrait': Size(768, 1024),
    'tablet landscape': Size(1024, 768),
    'laptop': Size(1366, 768),
    'desktop': Size(1920, 1080),
    '2K desktop': Size(2560, 1440),
    'ultrawide': Size(3440, 1440),
  };

  for (final viewport in viewports.entries) {
    testWidgets('full portfolio is responsive on ${viewport.key}', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = viewport.value;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(const PortfolioApp());
      await tester.pumpAndSettle();

      expect(find.text('AS'), findsWidgets);
      expect(
        find.textContaining('© ${DateTime.now().year} Ario Sutrisno'),
        findsOneWidget,
      );
      expect(find.text('Lihat Portofolio'), findsOneWidget);
      final highlights = find.descendant(
        of: find.byType(Highlights),
        matching: find.byType(Text),
      );
      expect(tester.widgetList<Text>(highlights).map((text) => text.data), [
        'Web & Mobile',
        'Pengembangan aplikasi',
        'Data Analytics',
        'Analisis dan pelaporan',
        'Aviation',
        'Industri penerbangan',
      ]);
      expect(find.text('FSMS (FOO Station Management System)'), findsOneWidget);
      expect(find.text('Digital Ramp Checklist'), findsOneWidget);
      expect(tester.takeException(), isNull);

      final scrollable = find.byType(SingleChildScrollView);
      expect(scrollable, findsOneWidget);
      final dragDistance = viewport.value.height * .72;

      for (var step = 0; step < 12; step++) {
        await tester.drag(scrollable, Offset(0, -dragDistance));
        await tester.pump();
        expect(
          tester.takeException(),
          isNull,
          reason: '${viewport.key} overflowed at scroll step $step',
        );
      }

      expect(find.byKey(const ValueKey('footer-details')), findsOneWidget);
      expect(find.text('v$appBuildName'), findsOneWidget);
      expect(
        find.byTooltip('Versi $appBuildName+$appBuildNumber'),
        findsOneWidget,
      );
    });
  }

  testWidgets('menu aktif mengikuti tujuan dan perubahan ukuran layar', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1366, 768);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();

    for (final name in [
      'about',
      'experience',
      'work',
      'skills',
      'contact',
      'home',
    ]) {
      final button = find.byKey(ValueKey('nav-$name'));
      await tester.tap(button);
      await tester.pumpAndSettle();
      final labels = tester.widgetList<Semantics>(
        find.ancestor(of: button, matching: find.byType(Semantics)),
      );
      expect(
        labels.any((label) => label.properties.selected == true),
        isTrue,
        reason: 'Tujuan aktif harus terbaca pada menu $name.',
      );
    }

    await tester.tap(find.text('Lihat Portofolio'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('filter-Mobile')));
    await tester.pumpAndSettle();
    for (final size in [
      const Size(390, 844),
      const Size(844, 390),
      const Size(1024, 768),
      const Size(1366, 768),
    ]) {
      tester.view.physicalSize = size;
      await tester.pumpAndSettle();
      expect(
        find.byTooltip('Buka menu'),
        size.width < 1366 ? findsOneWidget : findsNothing,
      );
      expect(find.text('Digital Ramp Checklist'), findsOneWidget);
      expect(find.text('Lihat Detail'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('footer uses opposite content edges on laptop', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1366, 768);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();

    for (final label in ['GitHub', 'LinkedIn', 'Kirim Email']) {
      expect(find.byTooltip(label), findsNothing);
      expect(find.widgetWithText(OutlinedButton, label), findsOneWidget);
    }
    for (final label in ['Beranda', 'Resume', 'CV']) {
      expect(find.text(label), findsOneWidget);
    }
    final identity = find.byKey(const ValueKey('footer-identity'));
    final details = find.byKey(const ValueKey('footer-details'));
    final version = find.text('v$appBuildName');
    expect(version, findsOneWidget);
    expect(
      tester.getCenter(version).dy,
      closeTo(tester.getCenter(identity).dy, 1),
    );
    expect(
      tester.getTopLeft(version).dx,
      greaterThan(tester.getTopRight(identity).dx),
    );
    expect(tester.widget<Text>(version).style?.fontSize, 13);
    expect(tester.getTopLeft(identity).dx, closeTo(87, 1));
    expect(tester.getTopRight(details).dx, closeTo(1279, 1));
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'mobile navigation, case study, and resume survive enlarged text',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 568);
      tester.platformDispatcher.textScaleFactorTestValue = 1.4;
      addTearDown(() async {
        tester.platformDispatcher.clearTextScaleFactorTestValue();
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(const PortfolioApp());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.byTooltip('Buka menu'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(Drawer),
          matching: find.text('Pengalaman'),
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);

      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pumpAndSettle();

      final caseStudyLink = find.text('Lihat Detail').first;
      await Scrollable.ensureVisible(
        tester.element(caseStudyLink),
        alignment: .5,
        duration: Duration.zero,
      );
      await tester.pumpAndSettle();
      await tester.tap(caseStudyLink);
      await tester.pumpAndSettle();

      expect(find.text('Kembali ke portofolio'), findsOneWidget);
      expect(find.text('Konteks'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.byTooltip('Tutup detail'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Buka menu'));
      await tester.pumpAndSettle();
      await tester.drag(find.byType(ListView), const Offset(0, -420));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(of: find.byType(Drawer), matching: find.text('Resume')),
      );
      await tester.pumpAndSettle();

      expect(find.text('PROYEK PILIHAN'), findsOneWidget);
      expect(find.text('KEAHLIAN UTAMA'), findsOneWidget);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Buka menu'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
