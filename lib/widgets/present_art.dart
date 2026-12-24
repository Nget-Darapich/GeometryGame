import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:geometry_game/theme/app_theme.dart';

/// The drawing of each present, by level id, as in the Play frames.
class PresentArt extends StatelessWidget {
  const PresentArt({super.key, required this.levelId, this.size = 80});

  final int levelId;
  final double size;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _PresentPainter(levelId));
}

const _light = GfColors.chip;
const _mid = Color(0xFFD8D2F1);

class _PresentPainter extends CustomPainter {
  _PresentPainter(this.id);

  final int id;

  Paint _fill(Color color) => Paint()..color = color;

  Paint _line([Color color = GfColors.primary, double width = 2]) => Paint()
    ..color = color
    ..strokeWidth = width
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  void _rrect(Canvas c, Rect r, double radius, Color fill, [Paint? line]) {
    final shape = RRect.fromRectAndRadius(r, Radius.circular(radius));
    c.drawRRect(shape, _fill(fill));
    c.drawRRect(shape, line ?? _line());
  }

  void _circle(
    Canvas c,
    double x,
    double y,
    double r,
    Color fill, [
    Paint? line,
  ]) {
    c.drawCircle(Offset(x, y), r, _fill(fill));
    c.drawCircle(Offset(x, y), r, line ?? _line());
  }

  void _oval(Canvas c, Rect r, Color fill, [Paint? line]) {
    c.drawOval(r, _fill(fill));
    c.drawOval(r, line ?? _line());
  }

  void _path(Canvas c, Path p, Color? fill, [Paint? line]) {
    if (fill != null) c.drawPath(p, _fill(fill));
    c.drawPath(p, line ?? _line());
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 80, size.height / 80);
    switch (id) {
      case 1:
        _pencilCase(canvas);
      case 2:
        _photoFrame(canvas);
      case 3:
        _storyBook(canvas);
      case 4:
        _chocolates(canvas);
      case 5:
        _ball(canvas);
      case 6:
        _clock(canvas);
      case 7:
        _globe(canvas);
      case 8:
        _cd(canvas);
      case 9:
        _cube(canvas);
      case 10:
        _watch(canvas);
      case 11:
        _bear(canvas);
      case 12:
        _shoes(canvas);
      case 13:
        _candle(canvas);
      case 14:
        _cookieTin(canvas);
      case 15:
        _drum(canvas);
      default:
        _rrect(canvas, const Rect.fromLTWH(16, 20, 48, 40), 6, _light);
    }
    canvas.restore();
  }

  void _pencilCase(Canvas c) {
    _rrect(c, const Rect.fromLTWH(17, 26, 46, 28), 6, _light);
    for (var x = 23.0; x < 52; x += 4) {
      c.drawLine(
        Offset(x, 35),
        Offset(x + 1.6, 35),
        _line(GfColors.primary, 1.5),
      );
    }
    _rrect(
      c,
      const Rect.fromLTWH(54, 32.2, 5.4, 5.4),
      1.4,
      Colors.white,
      _line(GfColors.primary, 1.4),
    );
  }

  void _photoFrame(Canvas c) {
    _rrect(c, const Rect.fromLTWH(14.5, 11.5, 51, 57), 6, _light);
    _rrect(
      c,
      const Rect.fromLTWH(22, 18.5, 36, 43),
      3,
      Colors.white,
      _line(GfColors.primary, 1.6),
    );
    c.drawCircle(
      const Offset(33.5, 32),
      5.2,
      _fill(GfColors.paper.withValues(alpha: 0.3)),
    );
    c.drawCircle(const Offset(33.5, 32), 5.2, _line(GfColors.paper, 1.6));
    _path(
      c,
      Path()
        ..moveTo(23.5, 56.5)
        ..lineTo(35, 41.5)
        ..lineTo(45, 51.5)
        ..lineTo(51, 45)
        ..lineTo(56.5, 56.5)
        ..close(),
      _light,
      _line(GfColors.primary, 1.6),
    );
  }

  void _storyBook(Canvas c) {
    _rrect(c, const Rect.fromLTWH(18, 13.5, 44, 53), 5, _light);
    c.drawLine(const Offset(25, 13.5), const Offset(25, 66.5), _line());
    _rrect(
      c,
      const Rect.fromLTWH(31.5, 23.5, 23, 13),
      2.5,
      Colors.white,
      _line(GfColors.primary, 1.6),
    );
    c.drawPath(
      Path()
        ..moveTo(48, 13.5)
        ..lineTo(57, 13.5)
        ..lineTo(57, 30)
        ..lineTo(52.5, 26.5)
        ..lineTo(48, 30)
        ..close(),
      _fill(GfColors.paper),
    );
    c.drawLine(
      const Offset(31.5, 47),
      const Offset(53.5, 47),
      _line(GfColors.primary, 1.6),
    );
    c.drawLine(
      const Offset(31.5, 53.5),
      const Offset(46.5, 53.5),
      _line(GfColors.primary, 1.6),
    );
  }

  void _chocolates(Canvas c) {
    _rrect(c, const Rect.fromLTWH(11.5, 20, 57, 40), 6, _light);
    _rrect(
      c,
      const Rect.fromLTWH(17, 25.5, 46, 29),
      3.5,
      Colors.white,
      _line(GfColors.primary, 1.6),
    );
    const colors = [Color(0xFFEE8144), Color(0xFF7067A9)];
    for (var row = 0; row < 2; row++) {
      for (var col = 0; col < 3; col++) {
        c.drawCircle(
          Offset(27 + col * 13.0, 34.5 + row * 11),
          4.1,
          _fill(colors[(row + col) % 2]),
        );
      }
    }
  }

  void _ball(Canvas c) {
    _circle(c, 40, 40, 25.5, _light);
    final line = _line(GfColors.roundPaper);
    c.drawPath(
      Path()
        ..moveTo(15, 41)
        ..quadraticBezierTo(38, 30, 65, 41),
      line,
    );
    c.drawPath(
      Path()
        ..moveTo(39.5, 14.5)
        ..quadraticBezierTo(30, 42, 39.5, 65.5),
      line,
    );
    c.drawCircle(
      const Offset(31, 28),
      4.5,
      _fill(Colors.white.withValues(alpha: 0.7)),
    );
  }

  void _clock(Canvas c) {
    _circle(c, 40, 40, 25.5, _light);
    _circle(c, 40, 40, 19.5, Colors.white, _line(GfColors.roundPaper, 1.6));
    c.drawLine(const Offset(40, 40), const Offset(40, 25), _line());
    c.drawLine(const Offset(40, 40), const Offset(50, 45), _line());
    c.drawCircle(const Offset(40, 40), 2.6, _fill(GfColors.roundPaper));
  }

  void _globe(Canvas c) {
    _circle(c, 38, 35, 20, _light);
    final line = _line(GfColors.roundPaper, 1.6);
    c.drawOval(
      Rect.fromCenter(center: const Offset(38, 35), width: 20, height: 40),
      line,
    );
    c.drawLine(const Offset(18, 35), const Offset(58, 35), line);
    c.drawArc(
      Rect.fromCircle(center: const Offset(38, 35), radius: 24),
      -math.pi / 2,
      math.pi,
      false,
      _line(),
    );
    c.drawLine(const Offset(38, 59), const Offset(38, 65), _line());
    c.drawLine(const Offset(26, 65), const Offset(50, 65), _line());
  }

  void _cd(Canvas c) {
    _circle(c, 40, 40, 25.5, _light);
    for (final r in [19.5, 13.5]) {
      c.drawCircle(const Offset(40, 40), r, _line(const Color(0xFFB5ADDB), 1));
    }
    c.drawArc(
      Rect.fromCircle(center: const Offset(40, 40), radius: 20),
      math.pi * 1.18,
      math.pi * 0.24,
      false,
      _line(GfColors.paper, 2.4),
    );
    _circle(c, 40, 40, 7, Colors.white);
  }

  void _cube(Canvas c) {
    const top = Offset(40, 16), right = Offset(62, 27), left = Offset(18, 27);
    const mid = Offset(40, 38), down = Offset(0, 25);
    _path(
      c,
      Path()..addPolygon([left, mid, mid + down, left + down], true),
      _mid,
    );
    _path(
      c,
      Path()..addPolygon([mid, right, right + down, mid + down], true),
      Colors.white,
    );
    _path(c, Path()..addPolygon([top, right, mid, left], true), _light);
    for (final t in [1 / 3, 2 / 3]) {
      final line = _line(GfColors.paper, 1);
      c.drawLine(Offset.lerp(top, left, t)!, Offset.lerp(right, mid, t)!, line);
      c.drawLine(Offset.lerp(top, right, t)!, Offset.lerp(left, mid, t)!, line);
    }
    _path(c, Path()..addPolygon([top, right, mid, left], true), null);
  }

  void _watch(Canvas c) {
    _rrect(c, const Rect.fromLTWH(30.5, 8, 19, 17), 3.5, _mid);
    _rrect(c, const Rect.fromLTWH(30.5, 55, 19, 17), 3.5, _mid);
    _rrect(c, const Rect.fromLTWH(58, 36.5, 5, 7), 1.5, GfColors.paper);
    _circle(c, 40, 40, 18.5, _light);
    _circle(c, 40, 40, 13.5, Colors.white, _line(GfColors.primary, 1.6));
    c.drawLine(
      const Offset(40, 40),
      const Offset(40, 31),
      _line(GfColors.paper),
    );
    c.drawLine(
      const Offset(40, 40),
      const Offset(46.5, 43.5),
      _line(GfColors.paper),
    );
    c.drawCircle(const Offset(40, 40), 1.8, _fill(GfColors.primary));
  }

  void _bear(Canvas c) {
    _circle(c, 25.5, 17, 7.5, _mid);
    _circle(c, 54.5, 17, 7.5, _mid);
    _oval(c, const Rect.fromLTWH(25.5, 35, 29, 30), _light);
    c.drawCircle(const Offset(40, 51), 7.6, _fill(Colors.white));
    for (final side in [-1.0, 1.0]) {
      c.save();
      c.translate(40 + side * 16.5, 44.5);
      c.rotate(-side * 0.35);
      _oval(
        c,
        Rect.fromCenter(center: Offset.zero, width: 10, height: 15.5),
        _mid,
      );
      c.restore();
    }
    _circle(c, 40, 26, 14, _light);
    c.drawCircle(const Offset(35, 23.5), 1.7, _fill(GfColors.primary));
    c.drawCircle(const Offset(45, 23.5), 1.7, _fill(GfColors.primary));
    _oval(
      c,
      const Rect.fromLTWH(34, 25, 12, 9.5),
      Colors.white,
      _line(GfColors.primary, 1.5),
    );
    c.drawCircle(const Offset(40, 27.8), 1.8, _fill(GfColors.paper));
    _circle(c, 31, 63.5, 5.4, _mid);
    _circle(c, 49, 63.5, 5.4, _mid);
  }

  Path _shoe(double dx, double dy) => Path()
    ..moveTo(16 + dx, 53 + dy)
    ..lineTo(16 + dx, 42 + dy)
    ..quadraticBezierTo(16 + dx, 39.5 + dy, 18 + dx, 38 + dy)
    ..lineTo(28 + dx, 31.5 + dy)
    ..lineTo(40 + dx, 43 + dy)
    ..quadraticBezierTo(42 + dx, 44.5 + dy, 55 + dx, 46 + dy)
    ..quadraticBezierTo(62 + dx, 47 + dy, 62.5 + dx, 53 + dy)
    ..close();

  void _shoes(Canvas c) {
    _path(c, _shoe(-4, -9), _mid);
    c.drawLine(
      const Offset(31.5, 35.5),
      const Offset(36.5, 32.5),
      _line(GfColors.paper),
    );
    c.drawLine(
      const Offset(35, 39),
      const Offset(40.5, 35.5),
      _line(GfColors.paper),
    );
    _path(c, _shoe(0, 0), _light);
    _rrect(c, const Rect.fromLTWH(16, 53, 46.5, 6.5), 2, Colors.white);
  }

  void _cylinder(
    Canvas c,
    double w,
    double top,
    double bottom,
    double ry,
    Color lid,
  ) {
    final l = 40 - w / 2, r = 40 + w / 2;
    final wall = Path()
      ..moveTo(l, top)
      ..lineTo(l, bottom)
      ..arcToPoint(
        Offset(r, bottom),
        radius: Radius.elliptical(w / 2, ry),
        clockwise: false,
      )
      ..lineTo(r, top)
      ..close();
    c.drawPath(wall, _fill(_light));
    c.drawPath(
      Path()
        ..moveTo(l, bottom)
        ..arcToPoint(
          Offset(r, bottom),
          radius: Radius.elliptical(w / 2, ry),
          clockwise: false,
        )
        ..close(),
      _fill(_mid),
    );
    c.drawLine(Offset(l, bottom), Offset(r, bottom), _line());
    c.drawPath(wall, _line());
    _oval(
      c,
      Rect.fromCenter(center: Offset(40, top), width: w, height: ry * 2),
      lid,
    );
  }

  void _candle(Canvas c) {
    c.drawLine(const Offset(40, 25), const Offset(40, 31), _line());
    _cylinder(c, 30, 31, 62, 5, Colors.white);
    c.drawPath(
      Path()
        ..moveTo(40, 9)
        ..quadraticBezierTo(47, 18, 40, 25.5)
        ..quadraticBezierTo(33, 18, 40, 9),
      _fill(GfColors.paper),
    );
    _rrect(
      c,
      const Rect.fromLTWH(29.8, 34, 3, 11),
      1.5,
      Colors.white,
      _line(GfColors.primary, 1.3),
    );
  }

  void _cookieTin(Canvas c) {
    _cylinder(c, 50, 27, 55, 9, Colors.white);
    for (final spot in const [
      Offset(33, 27),
      Offset(43, 24.5),
      Offset(46.5, 30),
    ]) {
      c.drawCircle(spot, 3.3, _fill(const Color(0xFFEE7A3A)));
    }
  }

  void _drum(Canvas c) {
    _cylinder(c, 48, 22, 58, 8, Colors.white);
    c.drawPath(
      Path()
        ..moveTo(19.5, 28)
        ..lineTo(27.5, 53.5)
        ..lineTo(36, 30.5)
        ..lineTo(44, 53.5)
        ..lineTo(52.5, 30)
        ..lineTo(60.5, 52.5),
      _line(GfColors.paper),
    );
  }

  @override
  bool shouldRepaint(_PresentPainter oldDelegate) => oldDelegate.id != id;
}
