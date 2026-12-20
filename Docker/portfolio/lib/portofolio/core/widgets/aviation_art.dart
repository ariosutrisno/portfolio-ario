import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Ilustrasi pengganti foto. Semua koordinat memakai bidang 560 × 490.
class AviationArt extends CustomPainter {
  const AviationArt();
  @override
  void paint(Canvas c, Size size) {
    c.scale(size.width / 560, size.height / 490);
    void fill(Path shape, int color) =>
        c.drawPath(shape, Paint()..color = Color(color));
    void gradient(Path path, List<Color> palette) {
      c.drawPath(
        path,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: palette,
          ).createShader(path.getBounds()),
      );
    }

    Path land(List<(double, double)> edges) {
      final p = Path()..moveTo(0, 490);
      for (final (x, y) in edges) {
        p.lineTo(x, y);
      }
      return p
        ..lineTo(560, 490)
        ..close();
    }

    gradient(Path()..addRect(const Rect.fromLTWH(0, 0, 560, 490)), const [
      Color(0xff003474),
      Color(0xff217ab2),
      Color(0xff80cadb),
      Color(0xfffff4d5),
      Color(0xfff5f8fd),
    ]);
    c.drawCircle(
      const Offset(419, 256),
      57,
      Paint()..color = const Color(0xfffff5d8),
    );
    void cloud(double x, double y, double w, int color) {
      c.save();
      c.translate(x, y);
      c.scale(w / 200);
      fill(
        Path()
          ..moveTo(0, 0)
          ..quadraticBezierTo(18, -9, 45, -9)
          ..quadraticBezierTo(55, -25, 78, -20)
          ..cubicTo(98, -57, 144, -53, 154, -17)
          ..quadraticBezierTo(180, -20, 200, 0)
          ..close(),
        color,
      );
      c.restore();
    }

    cloud(-72, 182, 205, 0x33ffffff);
    cloud(406, 135, 255, 0x22ffffff);
    cloud(391, 290, 196, 0xfff5f6e9);
    cloud(-60, 305, 355, 0xddfffcee);
    cloud(164, 315, 165, 0xfff9faef);
    fill(
      land([
        (0, 328),
        (86, 310),
        (179, 319),
        (245, 309),
        (302, 314),
        (390, 300),
        (438, 310),
        (535, 277),
        (560, 279),
      ]),
      0xff90bfca,
    );
    fill(
      land([
        (0, 286),
        (47, 291),
        (97, 311),
        (145, 316),
        (230, 307),
        (307, 327),
        (337, 325),
        (449, 341),
        (560, 312),
      ]),
      0xff599eaf,
    );
    fill(
      land([
        (0, 352),
        (98, 340),
        (200, 347),
        (274, 335),
        (333, 328),
        (376, 330),
        (440, 316),
        (460, 319),
        (515, 295),
        (560, 289),
      ]),
      0xff297892,
    );
    gradient(Path()..addRect(const Rect.fromLTWH(0, 351, 560, 139)), const [
      Color(0xff8ddddd),
      Color(0xff25b4bc),
      Color(0xff006893),
    ]);
    final random = math.Random(15);
    for (var i = 0; i < 95; i++) {
      final y = 354 + random.nextDouble() * 136;
      final x = i % 2 == 0
          ? random.nextDouble() * 550
          : 420 + random.nextDouble() * 100 - 50;
      c.drawRect(
        Rect.fromLTWH(
          x,
          y,
          random.nextDouble() * 48 + 2,
          random.nextDouble() * 1.6 + .4,
        ),
        Paint()..color = Color(i % 2 == 0 ? 0x36ffffff : 0x90fffadc),
      );
    }
    fill(
      Path()
        ..moveTo(0, 310)
        ..lineTo(77, 326)
        ..lineTo(112, 343)
        ..lineTo(183, 355)
        ..lineTo(201, 365)
        ..lineTo(287, 376)
        ..lineTo(0, 381),
      0xff105379,
    );
    fill(
      Path()
        ..moveTo(560, 352)
        ..lineTo(526, 363)
        ..lineTo(495, 367)
        ..lineTo(471, 378)
        ..lineTo(406, 386)
        ..lineTo(560, 388),
      0xff0e5a78,
    );
    fill(
      Path()
        ..moveTo(0, 352)
        ..lineTo(76, 370)
        ..lineTo(137, 400)
        ..lineTo(228, 408)
        ..lineTo(306, 439)
        ..lineTo(378, 450)
        ..lineTo(261, 456)
        ..lineTo(349, 490)
        ..lineTo(0, 490),
      0xff003765,
    );
    fill(
      Path()
        ..moveTo(0, 395)
        ..lineTo(55, 402)
        ..lineTo(100, 423)
        ..lineTo(154, 429)
        ..lineTo(229, 472)
        ..lineTo(315, 490)
        ..lineTo(0, 490),
      0xff00254f,
    );
    fill(
      Path()
        ..moveTo(560, 420)
        ..lineTo(506, 444)
        ..lineTo(493, 458)
        ..lineTo(369, 490)
        ..lineTo(560, 490),
      0xff003761,
    );

    // Pusat rotasi pesawat berada di pertemuan kedua sayap.
    c.save();
    c.translate(285, 189);
    c.rotate(-.32);
    for (final dy in [-26.0, 39.0]) {
      fill(
        Path()
          ..moveTo(-370, dy + 3)
          ..lineTo(-5, dy)
          ..lineTo(-5, dy + 1)
          ..lineTo(-370, dy + 8),
        0x70ffffff,
      );
    }
    fill(
      Path()
        ..moveTo(-15, -7)
        ..lineTo(-90, -81)
        ..lineTo(-70, -80)
        ..lineTo(58, -10),
      0xffbadbe9,
    );
    fill(
      Path()
        ..moveTo(-122, -4)
        ..lineTo(-156, -59)
        ..lineTo(-135, -59)
        ..lineTo(-70, -6),
      0xff00346b,
    );
    fill(
      Path()
        ..moveTo(-147, -45)
        ..lineTo(-122, -32)
        ..lineTo(-106, -21)
        ..lineTo(-139, -32),
      0xff31cfcb,
    );
    final fuselage = Path()
      ..moveTo(-157, -6)
      ..quadraticBezierTo(-80, -18, 96, -16)
      ..quadraticBezierTo(122, -16, 134, -5)
      ..cubicTo(171, 10, 147, 17, 105, 18)
      ..lineTo(-42, 18)
      ..quadraticBezierTo(-103, 14, -157, -6)
      ..close();
    gradient(fuselage, const [
      Color(0xffffffff),
      Color(0xffffffff),
      Color(0xff96c7db),
    ]);
    fill(
      Path()
        ..moveTo(116, -10)
        ..lineTo(128, -9)
        ..lineTo(135, -4)
        ..lineTo(120, -4),
      0xff052c50,
    );
    for (var i = 0; i < 29; i++) {
      c.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(-82 + i * 6.5, -6, 3, 4),
          const Radius.circular(1.5),
        ),
        Paint()..color = const Color(0xff174268),
      );
    }
    fill(
      Path()
        ..moveTo(-144, -4)
        ..lineTo(-186, 15)
        ..lineTo(-163, 16)
        ..lineTo(-99, 2),
      0xffc6e6ef,
    );
    fill(
      Path()
        ..moveTo(-33, 5)
        ..lineTo(-151, 87)
        ..lineTo(-121, 87)
        ..lineTo(53, 7),
      0xffa6cde0,
    );
    fill(
      Path()
        ..moveTo(-26, 4)
        ..lineTo(-145, 83)
        ..lineTo(-121, 83)
        ..lineTo(51, 5),
      0xfff3fcff,
    );
    fill(
      Path()
        ..moveTo(-150, 87)
        ..lineTo(-162, 69)
        ..lineTo(-151, 70)
        ..lineTo(-129, 87),
      0xff014175,
    );
    for (final x in [-43.0, 1.0]) {
      final y = x < 0 ? 45.0 : 26.0;
      fill(
        Path()
          ..moveTo(x - 11, y - 6)
          ..lineTo(x + 5, y - 17)
          ..lineTo(x + 24, y)
          ..lineTo(x + 5, y),
        0xff77a7bf,
      );
      gradient(
        Path()..addRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x, y - 7, 40, 19),
            const Radius.circular(7),
          ),
        ),
        const [Color(0xff42b7cb), Color(0xff00386c)],
      );
      c.drawOval(
        Rect.fromLTWH(x + 32, y - 7, 10, 19),
        Paint()..color = const Color(0xffd5edf7),
      );
      c.drawOval(
        Rect.fromLTWH(x + 34, y - 5, 7, 15),
        Paint()..color = const Color(0xff052555),
      );
    }
    c.restore();
  }

  @override
  bool shouldRepaint(AviationArt oldDelegate) => false;
}
