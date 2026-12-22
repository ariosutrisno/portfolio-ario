import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portofolio/portofolio/app.dart';
import 'package:portofolio/portofolio/core/app_config.dart';
import 'package:portofolio/portofolio/core/design_system.dart';
import 'package:portofolio/portofolio/features/resume/cv_page.dart';
import 'package:portofolio/portofolio/features/resume/resume_page.dart';

void main() {
  for (final (name, page) in [
    ('resume', const ResumePage()),
    ('cv', const CvPage()),
  ]) {
    for (final (width, scale) in [
      (1055, 1.0),
      (390, 1.0),
      (240, 2.0),
      (820, 1.1),
      (1024, .9),
    ]) {
      testWidgets('dokumen $name pada $width px dan skala $scale', (
        tester,
      ) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(
          width.toDouble(),
          width < 600 ? 2450 : 1760,
        );
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        addTearDown(tester.view.reset);
        const preview = bool.fromEnvironment('PREVIEW');
        if (preview) {
          await tester.pumpWidget(const MaterialApp(home: SizedBox()));
          final context = tester.element(find.byType(ScaffoldMessenger));
          await tester.runAsync(() async {
            await precacheImage(
              const AssetImage('assets/garuda-logo.png'),
              context,
            );
            await precacheImage(
              const AssetImage('assets/alan-logo.png'),
              context,
            );
            for (final asset in [
              '$name-header',
              '$name-footer',
              'flutter',
              'laravel',
              'api',
              'mysql',
              'excel',
              'office',
              'chatgpt',
              'php',
              'dart',
              'javascript',
              'git',
              'github',
              'gitlab',
              'docker',
              'vscode',
            ]) {
              await precacheImage(
                AssetImage('assets/documents/$asset.png'),
                context,
              );
            }
          });
        }
        final key = GlobalKey();
        await tester.pumpWidget(
          RepaintBoundary(
            key: key,
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              home: page,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('ARIO\nSUTRISNO'), findsOneWidget);
        expect(find.text('Profil lengkap'), findsNothing);
        expect(find.byTooltip('Profil lengkap'), findsNothing);
        expect(find.byType(BackButton), findsOneWidget);
        expect(find.textContaining('github.com/'), findsNothing);
        expect(find.text('GITHUB'), findsNothing);
        expect(
          find.byWidgetPredicate(
            (widget) =>
                widget is Image &&
                widget.image is AssetImage &&
                (widget.image as AssetImage).assetName.endsWith('-logo.png'),
          ),
          width / scale >= 300 ? findsNWidgets(2) : findsNothing,
        );
        expect(find.text('Bekasi, Jawa Barat, Indonesia'), findsOneWidget);
        expect(find.text('Portofolio'), findsOneWidget);
        for (final text in tester.widgetList<Text>(
          find.descendant(
            of: find.byType(SelectionArea),
            matching: find.byType(Text),
          ),
        )) {
          final isCvSection =
              name == 'cv' &&
              const {
                'PROFIL PROFESIONAL',
                'PENGALAMAN KERJA',
                'PENDIDIKAN',
                'ORGANISASI',
                'KEAHLIAN INTERPERSONAL',
                'BAHASA',
                'KEAHLIAN',
                'PROYEK PILIHAN',
              }.contains(text.data);
          expect(
            text.style?.color,
            isCvSection ? Colors.white : Colors.black,
            reason: text.data,
          );
        }
        expect(find.text('LinkedIn'), findsOneWidget);
        expect(find.text('Digital Ramp Checklist'), findsOneWidget);
        expect(find.text('Menengah'), findsNWidgets(18));
        for (final skill in [
          'PHP',
          'Dart',
          'JavaScript',
          'Git',
          'GitHub',
          'GitLab',
          'Docker',
          'Visual Studio Code',
          'OpenAI Codex',
          'Analisis data',
          'Pelaporan operasional',
        ]) {
          expect(find.text(skill), findsOneWidget);
        }
        expect(find.textContaining('Bun.js'), findsNothing);
        expect(find.text('Flutter'), findsOneWidget);
        expect(find.text('MySQL'), findsOneWidget);
        expect(find.text('Cockpit & Cabin Crew Productivity'), findsOneWidget);
        expect(
          find.textContaining('Agustus 2020 – November 2020'),
          findsOneWidget,
        );
        final company = find.text(AppConfig.current.company);
        expect(
          find.textContaining(
            'Saya bergabung dengan Garuda Indonesia pada Januari 2023.',
          ),
          findsOneWidget,
        );
        expect(
          find.text('Masa kerja di perusahaan\nJanuari 2023 – Sekarang'),
          findsOneWidget,
        );
        final role = find.text(AppConfig.current.role);
        expect(
          tester.getTopLeft(role).dy - tester.getBottomLeft(company).dy,
          greaterThanOrEqualTo(7),
        );
        final body = name == 'cv'
            ? find.text(AppConfig.current.tasks.first)
            : find.text(AppConfig.summary);
        expect(
          tester.widget<Text>(body).style!.height,
          greaterThanOrEqualTo(1.5),
        );
        if (name == 'cv') {
          expect(find.text('Organisasi Taekwondo'), findsOneWidget);
          expect(find.text('SMA Sandikta'), findsOneWidget);
          final work = tester.getTopLeft(find.text('PENGALAMAN KERJA'));
          final education = tester.getTopLeft(find.text('PENDIDIKAN'));
          expect(education.dy, greaterThan(work.dy));
          final skills = tester.getTopLeft(find.text('KEAHLIAN'));
          if (width >= 900) {
            expect(skills.dx, greaterThan(education.dx));
            expect(skills.dy, closeTo(education.dy, 1));
          } else {
            expect(skills.dy, greaterThan(education.dy));
          }
          expect(find.text('PT Alan Mediatech'), findsOneWidget);
        } else {
          expect(find.text('SMA Sandikta'), findsNothing);
          expect(find.text('Organisasi Taekwondo'), findsNothing);
          expect(find.text('KEAHLIAN UTAMA'), findsOneWidget);
        }
        expect(tester.takeException(), isNull);
        if (preview && scale == 1) {
          final paper = tester.getSize(find.byType(SelectionArea));
          tester.view.physicalSize = Size(
            width.toDouble(),
            paper.height.ceilToDouble() + kToolbarHeight,
          );
          await tester.pumpAndSettle();
          await tester.runAsync(() async {
            final boundary =
                key.currentContext!.findRenderObject()!
                    as RenderRepaintBoundary;
            final image = await boundary.toImage();
            final bytes = await image.toByteData(
              format: ui.ImageByteFormat.png,
            );
            await File('${Directory.systemTemp.path}/ario-$width-$name.png')
                .writeAsBytes(bytes!.buffer.asUint8List());
            image.dispose();
          });
        }
      });
    }
  }

  for (final width in [390, 1366]) {
    testWidgets('akses CV dan Resume dari menu $width px', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width.toDouble(), 800);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const PortfolioApp());
      for (final title in ['CV', 'Resume']) {
        if (width < 600) {
          await tester.tap(find.byTooltip('Buka menu'));
          await tester.pumpAndSettle();
        }
        await tester.tap(find.text(title).hitTestable().first);
        await tester.pumpAndSettle();
        expect(
          find.text(title == 'CV' ? 'CURRICULUM VITAE' : 'RESUME'),
          findsOneWidget,
        );
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
        expect(find.text('Lihat Portofolio').hitTestable(), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    });
  }
}
