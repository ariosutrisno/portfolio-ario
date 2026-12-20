import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Ilustrasi tematik tanpa data atau tangkapan layar sistem internal.
class ProjectArt extends CustomPainter {
  const ProjectArt(this.slug);
  final String slug;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 400, size.height / 250);
    const paper = 0xfff4fcff;
    const ink = 0xff062858;
    const mint = 0xff58ded1;
    const gold = 0xffffd578;
    const ice = 0xffb3e4f2;
    final (sky, hills) = switch (slug) {
      'fsms' => (0xff124b86, 0xff10396c),
      'digital-ramp-checklist' => (0xff097578, 0xff015060),
      'produksi' => (0xff2978ad, 0xff115589),
      'cockpit' => (0xff243d6b, 0xff192f54),
      _ => (0xff086279, 0xff07435f),
    };
    void block(
      double x,
      double y,
      double w,
      double h,
      int color, [
      double radius = 0,
    ]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y, w, h),
          Radius.circular(radius),
        ),
        Paint()..color = Color(color),
      );
    }

    void dot(double x, double y, double r, int color) {
      canvas.drawCircle(Offset(x, y), r, Paint()..color = Color(color));
    }

    void shape(int color, List<double> coords) {
      final path = Path()..moveTo(coords[0], coords[1]);
      for (var i = 2; i < coords.length; i += 2) {
        path.lineTo(coords[i], coords[i + 1]);
      }
      canvas.drawPath(path..close(), Paint()..color = Color(color));
    }

    block(0, 0, 400, 250, sky);
    dot(307, 68, 31, slug == 'cockpit' ? ice : gold);
    shape(0x25ffffff, [
      0,
      101,
      43,
      100,
      68,
      90,
      90,
      94,
      102,
      100,
      180,
      103,
      0,
      104,
    ]);
    shape(0x60ffffff, [
      240,
      87,
      308,
      81,
      334,
      71,
      361,
      78,
      370,
      83,
      400,
      83,
      400,
      87,
    ]);
    shape(hills, [
      0,
      130,
      60,
      162,
      106,
      149,
      160,
      167,
      215,
      168,
      270,
      153,
      325,
      143,
      400,
      104,
      400,
      250,
      0,
      250,
    ]);
    shape(ink, [
      0,
      196,
      82,
      174,
      155,
      188,
      236,
      179,
      312,
      165,
      400,
      188,
      400,
      250,
      0,
      250,
    ]);
    switch (slug) {
      case 'fsms':
        shape(ice, [
          98,
          95,
          157,
          91,
          200,
          109,
          243,
          91,
          302,
          95,
          302,
          200,
          234,
          194,
          200,
          205,
          166,
          194,
          98,
          200,
        ]);
        shape(paper, [107, 83, 152, 80, 199, 98, 199, 197, 153, 181, 107, 185]);
        shape(paper, [293, 83, 248, 80, 201, 98, 201, 197, 247, 181, 293, 185]);
        for (var i = 0; i < 4; i++) {
          block(122, 112 + i * 14, 50, 4, 0xff5492ba, 2);
          block(228, 112 + i * 14, 50, 4, 0xff5492ba, 2);
        }
        shape(mint, [226, 82, 244, 79, 244, 125, 235, 118, 226, 129]);
        shape(ink, [134, 68, 200, 43, 266, 68, 200, 94]);
        shape(ice, [134, 68, 200, 38, 266, 68, 200, 88]);
        block(141, 67, 3, 27, gold);
        dot(142.5, 94, 4, gold);
      case 'digital-ramp-checklist':
        shape(ice, [195, 104, 196, 46, 204, 46, 205, 104]);
        shape(paper, [200, 108, 353, 91, 348, 99, 200, 130, 52, 99, 47, 91]);
        for (final x in [118.0, 282.0]) {
          dot(x, 135, 24, paper);
          dot(x, 135, 19, ink);
          dot(x, 135, 4, ice);
        }
        block(196, 150, 8, 34, ice);
        block(191, 171, 18, 16, ink, 4);
        dot(200, 121, 44, ice);
        dot(200, 116, 40, paper);
        shape(ink, [169, 104, 185, 93, 215, 93, 231, 104, 216, 102, 184, 102]);
        block(198, 92, 4, 12, paper);
        for (final x in [62.0, 338.0]) {
          shape(gold, [x - 12, 198, x - 2, 162, x + 2, 162, x + 12, 198]);
          block(x - 16, 198, 32, 5, gold);
          block(x - 6, 178, 12, 5, paper);
        }
        shape(gold, [196, 197, 204, 197, 212, 250, 188, 250]);
      case 'produksi':
        for (var i = 0; i < 3; i++) {
          final x = 106.0 + i * 45;
          block(x, 165 - i * 27, 31, 40 + i * 27, i == 2 ? mint : ice, 3);
        }
        block(280, 103, 23, 102, paper);
        block(289, 36, 4, 27, paper);
        shape(ice, [258, 72, 325, 72, 313, 105, 270, 105]);
        block(253, 67, 76, 7, paper);
        block(264, 103, 55, 7, mint);
        for (var i = 0; i < 3; i++) {
          block(271 + i * 15, 78, 11, 17, ink);
        }
        block(90, 205, 234, 4, paper);
      case 'cockpit':
        dot(197, 126, 87, ice);
        dot(197, 126, 81, ink);
        canvas.save();
        canvas.translate(197, 126);
        for (var i = 0; i < 60; i++) {
          block(-1, -75, 2, i % 5 == 0 ? 11 : 4, paper);
          canvas.rotate(math.pi / 30);
        }
        shape(mint, [-5, 4, -40, -24, -34, -29, 5, -4]);
        shape(paper, [-4, -2, 43, -45, 48, -42, 4, 4]);
        dot(0, 0, 7, gold);
        canvas.restore();
      default:
        block(118, 76, 137, 141, 0xff51a4bc, 6);
        block(130, 65, 137, 141, ice, 6);
        block(143, 54, 137, 141, paper, 6);
        block(160, 76, 66, 10, ink, 2);
        for (var i = 0; i < 4; i++) {
          block(160, 106 + i * 14, 95 - i * 8, 4, 0xff5190ae, 2);
        }
        shape(mint, [207, 176, 318, 134, 275, 210, 252, 186]);
        shape(ink, [246, 185, 318, 134, 259, 187, 247, 204]);
    }
  }

  @override
  bool shouldRepaint(ProjectArt oldDelegate) => slug != oldDelegate.slug;
}
