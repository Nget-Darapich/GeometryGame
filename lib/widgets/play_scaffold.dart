import 'package:flutter/material.dart';
import 'package:geometry_game/theme/app_theme.dart';
import 'package:geometry_game/widgets/gf_widgets.dart';

/// The frame every play screen shares: the grid stage with pause, level name
/// and tries at the top, and the white sheet at the bottom.
class PlayScaffold extends StatelessWidget {
  const PlayScaffold({
    super.key,
    required this.title,
    required this.chip,
    required this.tries,
    required this.stage,
    required this.sheet,
    required this.onPause,
  });

  final String title;
  final String chip;
  final String tries;
  final Widget stage;
  final List<Widget> sheet;
  final VoidCallback onPause;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          // Keeps the inputs in view when the keyboard is open.
          reverse: true,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  Expanded(
                    child: CustomPaint(
                      painter: const _GridPainter(),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            _header(),
                            const SizedBox(height: 16),
                            Expanded(
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  minHeight: 150,
                                ),
                                child: Center(child: stage),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  _sheet(),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Widget _header() => Row(
    children: [
      GfSquareIconButton(
        icon: GfIcons.pause,
        tooltip: 'Pause game',
        onPressed: onPause,
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: GfText.levelTitle),
            const SizedBox(height: 4),
            GfChip(chip),
          ],
        ),
      ),
      const SizedBox(width: 8),
      GfStarPill(label: tries),
    ],
  );

  Widget _sheet() => Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
    decoration: const BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      boxShadow: GfShadows.sheet,
    ),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 448),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [const SheetHandle(), const SizedBox(height: 16), ...sheet],
        ),
      ),
    ),
  );
}

class SheetHandle extends StatelessWidget {
  const SheetHandle({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Container(
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: GfColors.border,
        borderRadius: BorderRadius.circular(2),
      ),
    ),
  );
}

class _GridPainter extends CustomPainter {
  const _GridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = const Color(0xA6E4E1EE)
      ..strokeWidth = 1;
    for (var x = 0.5; x < size.width; x += 28) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), line);
    }
    for (var y = 0.5; y < size.height; y += 28) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), line);
    }
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) => false;
}
