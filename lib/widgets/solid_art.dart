import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:geometry_game/gameplay/level_session.dart';
import 'package:geometry_game/models/giftbox.dart';
import 'package:geometry_game/theme/app_theme.dart';

/// The orange box or round box of a level, drawn from its real sizes.
///
/// With [closing] it is the light card box whose lid comes down, shown when
/// both steps are right.
class SolidArt extends StatelessWidget {
  const SolidArt({
    super.key,
    required this.box,
    this.size = 108,
    this.closing = false,
  });

  final Giftbox box;
  final double size;
  final bool closing;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(size),
    painter: _SolidPainter(box, closing: closing),
  );
}

Paint _stroke(Color color, [double width = 2]) => Paint()
  ..color = color
  ..strokeWidth = width
  ..style = PaintingStyle.stroke
  ..strokeCap = StrokeCap.round
  ..strokeJoin = StrokeJoin.round;

void _dashed(Canvas canvas, Path path, Paint paint, {double dash = 4}) {
  for (final metric in path.computeMetrics()) {
    for (var d = 0.0; d < metric.length; d += dash * 2) {
      canvas.drawPath(
        metric.extractPath(d, math.min(d + dash, metric.length)),
        paint,
      );
    }
  }
}

class _SolidPainter extends CustomPainter {
  _SolidPainter(this.box, {required this.closing});

  final Giftbox box;
  final bool closing;

  @override
  void paint(Canvas canvas, Size size) =>
      box.isCylinder ? _round(canvas, size) : _box(canvas, size);

  void _box(Canvas canvas, Size size) {
    final l = box.length!, w = box.width!, h = box.height!;
    const cos = 0.87, sin = 0.44;
    final unit =
        size.width *
        (closing ? 0.76 : 0.86) /
        math.max((l + w) * cos, (l + w) * sin + h);
    // The front corner of the top face; the drawing is centred around it.
    final height = ((l + w) * sin + h) * unit;
    final mid = Offset(
      size.width / 2 + (l - w) * cos * unit / 2,
      (size.height - height) / 2 + (l + w) * sin * unit + (closing ? 8 : 0),
    );
    final left = Offset(-l * cos, -l * sin) * unit;
    final right = Offset(w * cos, -w * sin) * unit;
    final down = Offset(0, h * unit);
    void face(List<Offset> points, Color color) {
      final path = Path()..addPolygon(points, true);
      canvas.drawPath(path, Paint()..color = color);
      canvas.drawPath(path, _stroke(GfColors.paper));
    }

    face([
      mid,
      mid + left,
      mid + left + down,
      mid + down,
    ], closing ? const Color(0xFFFFE0B2) : const Color(0xFFEC7A3C));
    face([
      mid,
      mid + right,
      mid + right + down,
      mid + down,
    ], closing ? const Color(0xFFFFF8E1) : const Color(0xFFF29B6E));
    face([
      mid,
      mid + left,
      mid + left + right,
      mid + right,
    ], closing ? const Color(0xFFFFF3E0) : const Color(0xFFFDB55A));

    if (closing) {
      final hinge = mid + left;
      final open = hinge + (right * 1.02) + Offset(0, -16);
      canvas.drawPath(
        Path()..addPolygon([hinge, open], false),
        _stroke(GfColors.primary),
      );
      final tip = mid + left + right + const Offset(12, -2);
      final arrow = Path()
        ..moveTo(open.dx + 4, open.dy + 2)
        ..quadraticBezierTo(tip.dx + 12, open.dy + 6, tip.dx + 8, tip.dy + 8);
      _dashed(canvas, arrow, _stroke(GfColors.primary, 1.6), dash: 3);
    }
  }

  void _round(Canvas canvas, Size size) {
    final r = box.radius!, h = box.height!;
    final unit =
        size.width * (closing ? 0.7 : 0.82) / math.max(2 * r, h + 0.7 * r);
    final rx = r * unit, ry = rx * 0.32, wall = h * unit;
    final cx = size.width / 2;
    final top = (size.height - wall) / 2 + (closing ? 8 : 0);
    final radius = Radius.elliptical(rx, ry);
    final body = Path()
      ..moveTo(cx - rx, top)
      ..lineTo(cx - rx, top + wall)
      ..arcToPoint(
        Offset(cx + rx, top + wall),
        radius: radius,
        clockwise: false,
      )
      ..lineTo(cx + rx, top)
      ..close();
    Rect oval(double y) =>
        Rect.fromCenter(center: Offset(cx, y), width: rx * 2, height: ry * 2);

    canvas.drawPath(
      body,
      Paint()
        ..color = closing ? const Color(0xFFFFF8E1) : const Color(0xFFEE8850),
    );
    canvas.drawOval(
      oval(top + wall),
      Paint()
        ..color = closing ? const Color(0xFFFFE0B2) : const Color(0xFFE8743A),
    );
    canvas.drawPath(body, _stroke(GfColors.paper));
    if (closing) {
      canvas.drawOval(oval(top), Paint()..color = const Color(0xFFFFE8CC));
      canvas.drawOval(oval(top), _stroke(GfColors.paper));
      final lid = oval(top - ry * 1.5 - 4);
      canvas.drawOval(lid, Paint()..color = const Color(0xFFFFF3E0));
      canvas.drawOval(lid, _stroke(GfColors.primary));
      final x = cx + rx + 10;
      canvas.drawPath(
        Path()
          ..moveTo(x, lid.center.dy)
          ..lineTo(x, top + 8)
          ..moveTo(x - 4, top + 4)
          ..lineTo(x, top + 8)
          ..lineTo(x + 4, top + 4),
        _stroke(GfColors.primary, 1.6),
      );
    } else {
      canvas.drawOval(oval(top), Paint()..color = const Color(0xFFFB9A1C));
      canvas.drawOval(oval(top), _stroke(GfColors.paper));
    }
  }

  @override
  bool shouldRepaint(_SolidPainter oldDelegate) =>
      oldDelegate.box != box || oldDelegate.closing != closing;
}

/// The flat card of a box level with its sizes: a cross net for a box, the
/// wall and the two discs for a round box.
class NetArt extends StatelessWidget {
  const NetArt({super.key, required this.box, required this.number});

  final Giftbox box;
  final String Function(double) number;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: const Size(288, 158),
    painter: _NetPainter(box, number),
  );
}

class _NetPainter extends CustomPainter {
  _NetPainter(this.box, this.number);

  final Giftbox box;
  final String Function(double) number;

  static const _face = Color(0xFFFBDCC6);

  void _write(
    Canvas canvas,
    String text,
    Offset center, [
    Color color = GfColors.primary,
  ]) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: GfText.mono.copyWith(fontSize: 10, height: 1.2, color: color),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      center - Offset(painter.width / 2, painter.height / 2),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (box.isCylinder) {
      _round(canvas, size);
    } else {
      _cross(canvas, size);
    }
  }

  void _cross(Canvas canvas, Size size) {
    // Rows from top to bottom: lid, back, base (with both sides), front.
    final l = box.length!, w = box.width!, h = box.height!;
    final unit = math.min(
      (size.height - 8) / (2 * w + 2 * h),
      (size.width - 90) / (l + 2 * h),
    );
    final x = (size.width - l * unit) / 2;
    var y = (size.height - (2 * w + 2 * h) * unit) / 2;
    void face(double fx, double fy, double fw, double fh, String name) {
      final rect = Rect.fromLTWH(fx, fy, fw * unit, fh * unit);
      canvas.drawRect(rect, Paint()..color = _face);
      canvas.drawRect(rect, _stroke(GfColors.primary, 1.4));
      if (rect.width > 28 && rect.height > 11) {
        _write(canvas, name, rect.center);
      }
    }

    face(x, y, l, w, 'Lid');
    face(x, y += w * unit, l, h, 'Back');
    final base = y += h * unit;
    face(x - h * unit, base, h, w, 'Left');
    face(x, base, l, w, 'Base');
    face(x + l * unit, base, h, w, 'Right');
    face(x, base + w * unit, l, h, 'Front');

    final note = Offset(x + (l + h) * unit + 8, 0);
    void size3(String text, double dy) {
      final painter = TextPainter(
        text: TextSpan(
          text: text,
          style: GfText.mono.copyWith(
            fontSize: 10,
            height: 1.2,
            color: GfColors.paper,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      painter.paint(canvas, Offset(note.dx, dy));
    }

    size3('L = ${number(l)} cm', 8);
    size3('W = ${number(w)} cm', 22);
    size3('H = ${number(h)} cm', 36);
  }

  void _round(Canvas canvas, Size size) {
    final r = box.radius!, h = box.height!;
    final side = 2 * schoolPi * r;
    final unit = math.min(
      (size.width - 30) / side,
      (size.height - 16) / (h + 2 * r),
    );
    final wall = Rect.fromLTWH(
      (size.width - side * unit) / 2,
      (size.height - (h + 2 * r) * unit - 8) / 2,
      side * unit,
      h * unit,
    );
    canvas.drawRect(wall, Paint()..color = _face);
    canvas.drawRect(wall, _stroke(GfColors.primary, 1.4));
    _write(canvas, '${number(side)} × ${number(h)} cm', wall.center);
    for (final dx in [-0.25, 0.25]) {
      final center = Offset(
        size.width / 2 + dx * side * unit,
        wall.bottom + 8 + r * unit,
      );
      canvas.drawCircle(
        center,
        r * unit,
        Paint()..color = const Color(0xFFFDD9A5),
      );
      canvas.drawCircle(center, r * unit, _stroke(GfColors.primary, 1.4));
      _write(canvas, 'r = ${number(r)}', center, GfColors.paper);
    }
  }

  @override
  bool shouldRepaint(_NetPainter oldDelegate) => oldDelegate.box != box;
}
