import 'package:flutter/material.dart';
import 'package:geometry_game/theme/app_theme.dart';
import 'package:geometry_game/widgets/gf_widgets.dart';

/// A white card with an optional title over paragraphs of text.
class _TextCard extends StatelessWidget {
  const _TextCard(this.paragraphs, {this.title});

  final String? title;
  final List<String> paragraphs;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: GfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(title!, style: GfText.levelTitle),
            const SizedBox(height: 4),
          ],
          for (final (i, text) in paragraphs.indexed) ...[
            if (i > 0) const SizedBox(height: 16),
            Text(text, style: GfText.body),
          ],
        ],
      ),
    ),
  );
}

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) => const GfPage(
    title: 'Help & FAQ',
    children: [
      _TextCard([
        'GiftFit has 15 levels across 4 chapters (Rectangles, Circles, '
            'Boxes and Cylinders) for a total of 45 stars.',
      ], title: 'How many levels are there?'),
      _TextCard([
        'A hint appears automatically after 2 wrong tries, so you can '
            'figure out the math step by step.',
      ], title: 'When do hints appear?'),
      _TextCard([
        'Yes! Both standard digits (0–9) and Khmer numerals (០–៩) work in '
            'every input field.',
      ], title: 'Can I use Khmer numbers?'),
    ],
  );
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) => const GfPage(
    title: 'About',
    children: [
      _TextCard([
        'Version 1.0.0 · 15 levels · 45 stars',
        'GiftFit is designed for students learning area and surface '
            'geometry through hands-on birthday gift wrapping across 4 '
            'chapters: rectangles, circles, 3D box nets, and cylinders.',
        'Questions or feedback? Reach us at support@giftfit.app.',
      ], title: 'GiftFit'),
    ],
  );
}

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) => const GfPage(
    title: 'Privacy',
    children: [
      _TextCard([
        'GiftFit keeps your level progress, earned stars and settings on '
            'your device. No personal information is collected or shared.',
        'If you have any questions about privacy, email support@giftfit.app.',
      ]),
    ],
  );
}

class CreditsScreen extends StatelessWidget {
  const CreditsScreen({super.key});

  @override
  Widget build(BuildContext context) => const GfPage(
    title: 'Licenses & credits',
    children: [
      _TextCard([
        'Typography: Plus Jakarta Sans, Instrument Sans, Spline Sans Mono, '
            'Noto Sans Khmer (SIL Open Font License). Icons: Material Symbols '
            'Outlined (Apache License 2.0).',
        'GiftFit · Geometry Game · v1.0.0. IT Project Management capstone, '
            '2026–2027.',
      ]),
    ],
  );
}
