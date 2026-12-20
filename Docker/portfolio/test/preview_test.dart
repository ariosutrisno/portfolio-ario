import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portofolio/portofolio/app.dart';

void main() {
  for (final width in [1366, 390]) {
    testWidgets('render halaman pada $width px', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(
        width.toDouble(),
        width > 400 ? 860 : 844,
      );
      addTearDown(tester.view.reset);
      final key = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(key: key, child: const PortfolioApp()),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      if (!const bool.fromEnvironment('PREVIEW')) return;
      Future<void> save(String suffix) async {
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
