@TestOn('browser')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:portofolio/portofolio/core/browser.dart';
import 'package:portofolio/portofolio/app.dart';

void main() {
  testWidgets('tema bertahan saat aplikasi dimuat ulang di browser', (
    tester,
  ) async {
    await writeDark(true);
    expect(await readDark(), isTrue);
    await tester.pumpWidget(
      PortfolioApp(initialDark: await readDark(), saveTheme: writeDark),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Aktifkan mode terang'));
    await tester.pumpAndSettle();
    expect(await readDark(), isFalse);
    expect(find.byTooltip('Aktifkan mode gelap'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
