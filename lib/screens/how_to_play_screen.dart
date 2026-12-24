import 'package:flutter/material.dart';
import 'package:geometry_game/theme/app_theme.dart';
import 'package:geometry_game/widgets/gf_widgets.dart';

class HowToPlayScreen extends StatelessWidget {
  const HowToPlayScreen({super.key});

  @override
  Widget build(BuildContext context) => const GfPage(
    title: 'How to play',
    children: [
      _Section(
        '1. Rectangles (Levels 1–4)',
        'Enter the length (L) and width (W) in centimetres so the paper has '
            'the same area as the target surface.',
        ['Area = L × W'],
      ),
      _Section(
        '2. Circles (Levels 5–8)',
        'Enter the radius (r) in centimetres to cut a round paper. '
            'Use π = 3.14.',
        ['Area = r × r × 3.14'],
      ),
      _Section(
        '3. Boxes (Levels 9–12)',
        'Step 1: find the length, width and height (H) that give the target '
            'volume. Step 2: find the total surface area of all 6 faces.',
        ['Volume = L × W × H', 'Surface = 2 × (L×W + L×H + W×H)'],
      ),
      _Section(
        '4. Cylinders (Levels 13–15)',
        'Step 1: find the radius and height (h) that give the target volume. '
            'Step 2: add the two circles and the curved side.',
        ['Volume = 3.14 × r × r × h', 'Surface = 2×3.14×r×r + 2×3.14×r×h'],
      ),
      _Section(
        'Stars & hints',
        'Earn 3 stars on your first try, 2 stars on your second try, or '
            '1 star after that. A hint appears after 2 wrong tries.',
        [],
      ),
    ],
  );
}

class _Section extends StatelessWidget {
  const _Section(this.title, this.text, this.formulas);

  final String title;
  final String text;
  final List<String> formulas;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: GfCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: GfText.levelTitle),
          const SizedBox(height: 4),
          Text(text, style: GfText.body),
          for (final formula in formulas)
            Container(
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: GfColors.field,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                formula,
                style: GfText.mono.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: GfColors.text,
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
