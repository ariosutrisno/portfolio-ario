import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portofolio/portofolio/app.dart';
import 'package:portofolio/portofolio/core/app_config.dart';
import 'package:portofolio/portofolio/features/case_study/case_study_data.dart';
import 'package:portofolio/portofolio/features/case_study/case_study_page.dart';

void main() {
  for (final width in [1366, 390]) {
    testWidgets('render halaman pada $width px', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(
        width.toDouble(),
        width > 400 ? 860 : 844,
      );
      addTearDown(tester.view.reset);
      const preview = bool.fromEnvironment('PREVIEW');
      const studies = CaseStudies.selected;
      final manifest = await tester.runAsync(
        () => AssetManifest.loadFromAssetBundle(rootBundle),
      );
      final assets = manifest!.listAssets().toSet();
      await tester.pumpWidget(const MaterialApp(home: SizedBox()));
      final context = tester.element(find.byType(ScaffoldMessenger));
      for (final path in [
        AppConfig.flightPhoto,
        for (final study in studies) 'assets/gallery/${study.slug}.png',
      ]) {
        expect(assets, contains(path));
        await tester.runAsync(() => precacheImage(AssetImage(path), context));
      }
      final key = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(
          key: key,
          child: PortfolioApp(assets: assets),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      Future<void> save(String suffix) async {
        if (!preview) return;
        await tester.runAsync(() async {
          final boundary =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final image = await boundary.toImage();
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          await File('${Directory.systemTemp.path}/ario-$width-$suffix.png')
              .writeAsBytes(bytes!.buffer.asUint8List());
          image.dispose();
        });
      }

      for (final category in ['Data Analytics', 'Website']) {
        final filter = find.byKey(ValueKey('filter-$category'));
        await Scrollable.ensureVisible(tester.element(filter), alignment: .2);
        await tester.pumpAndSettle();
        await tester.tap(filter);
        await tester.pumpAndSettle();
        expect(find.byType(ProjectCover), findsNWidgets(2));
        for (final study in CaseStudies.filter(category)) {
          final card = find.byKey(ValueKey(study.slug));
          final photo = find.image(
            AssetImage('assets/gallery/${study.slug}.png'),
          );
          expect(find.descendant(of: card, matching: photo), findsOneWidget);
          await Scrollable.ensureVisible(tester.element(card), alignment: .45);
          await tester.pumpAndSettle();
          await save('${study.slug}-card');
          await tester.tap(find.descendant(of: card, matching: photo));
          await tester.pumpAndSettle();
          expect(
            find.descendant(of: find.byType(StudyGallery), matching: photo),
            findsOneWidget,
          );
          await save('${study.slug}-detail');
          final zoom = find.text('Perbesar gambar');
          await tester.ensureVisible(zoom);
          await tester.pumpAndSettle();
          await tester.tap(zoom);
          await tester.pumpAndSettle();
          expect(
            find.descendant(
              of: find.byType(InteractiveViewer),
              matching: photo,
            ),
            findsOneWidget,
          );
          await tester.tap(find.byTooltip('Tutup gambar'));
          await tester.pumpAndSettle();
          await tester.tap(find.byTooltip('Tutup detail'));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
      }
      if (!preview) return;
      Scrollable.of(tester.element(find.byKey(const ValueKey('filter-Semua'))))
          .position
          .jumpTo(0);
      await tester.pumpAndSettle();
      await save('hero');
      await tester.tap(find.byTooltip('Aktifkan mode gelap'));
      await tester.pumpAndSettle();
      await save('dark');
      for (final (target, name) in [
        ('Mengenal Saya Lebih Dekat', 'bio'),
        ('Karya & Pengalaman Proyek', 'projects'),
        ('Mari Terhubung', 'contact'),
      ]) {
        await Scrollable.ensureVisible(
          tester.element(find.text(target)),
          alignment: .08,
        );
        await tester.pumpAndSettle();
        await save(name);
      }
    });
  }
}
