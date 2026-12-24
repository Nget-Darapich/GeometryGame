import 'package:flutter/material.dart';
import 'package:geometry_game/screens/game_flow.dart';
import 'package:geometry_game/screens/home_screen.dart';
import 'package:geometry_game/state/app_state.dart';
import 'package:geometry_game/theme/app_theme.dart';
import 'package:geometry_game/widgets/gf_widgets.dart';

void _goHome(BuildContext context) => Navigator.of(
  context,
).pushReplacement(GameFlow.route<void>(const HomeScreen()));

/// First screen: the name of the game and the language.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return GfPage(
      bottom: [
        GfButton(
          label: 'Get started',
          onPressed: () => Navigator.of(
            context,
          ).pushReplacement(GameFlow.route<void>(const OnboardingScreen())),
        ),
        const SizedBox(height: 8),
        GfButton(
          label: 'Skip for now',
          kind: GfButtonKind.text,
          onPressed: () => _goHome(context),
        ),
      ],
      children: [
        GfCard(
          padding: const EdgeInsets.all(8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/images/splash.png',
              fit: BoxFit.contain,
              filterQuality: FilterQuality.medium,
              excludeFromSemantics: true,
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Text('GiftFit', style: GfText.title),
        const SizedBox(height: 8),
        Text(
          'Birthday geometry · ${state.levels.length} levels',
          style: GfText.body.copyWith(color: GfColors.text),
        ),
        const SizedBox(height: 24),
        const Text('CHOOSE YOUR LANGUAGE', style: GfText.label),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _LanguageCard(
                language: AppLanguage.english,
                label: 'English',
                icon: GfIcons.globe,
                selected: state.language == AppLanguage.english,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _LanguageCard(
                language: AppLanguage.khmer,
                label: 'ភាសាខ្មែរ',
                icon: GfIcons.translate,
                selected: state.language == AppLanguage.khmer,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({
    required this.language,
    required this.label,
    required this.icon,
    required this.selected,
  });

  final AppLanguage language;
  final String label;
  final IconData icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? Colors.white : GfColors.text;
    return Semantics(
      selected: selected,
      child: Material(
        color: selected ? GfColors.primary : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: selected ? GfColors.primary : GfColors.border,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => AppScope.read(context).language = language,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: selected ? Colors.white : GfColors.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: GfText.small.copyWith(color: foreground),
                      ),
                      Text(
                        selected ? 'Selected' : 'Tap to use',
                        style: GfText.label.copyWith(
                          color: selected ? Colors.white70 : GfColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingPage {
  const _OnboardingPage(this.title, this.text, this.caption, this.image);

  final String title;
  final String text;
  final String caption;

  /// Null for the last page, which is drawn.
  final String? image;
}

const _pages = [
  _OnboardingPage(
    'Gifts first',
    'Measure each birthday gift and cut wrapping paper that fits its exact '
        'surface.',
    'Pack the gift',
    'assets/images/onboarding_1.png',
  ),
  _OnboardingPage(
    'Math on screen',
    'Enter dimensions and watch your wrapping paper resize live on the grid.',
    'L × W · r × r × 3.14 · 3D nets',
    'assets/images/onboarding_2.png',
  ),
  _OnboardingPage(
    'Win the moment',
    'When your answer matches, earn up to 3 stars and unlock a step-by-step '
        'folding guide.',
    'Lid closes. Fold & craft!',
    null,
  ),
];

/// The three welcome pages.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final page = _pages[_index];
    final last = _index == _pages.length - 1;
    return GfPage(
      bottom: [
        GfButton(
          label: last ? 'Start playing' : 'Continue',
          onPressed: last
              ? () => _goHome(context)
              : () => setState(() => _index++),
        ),
        const SizedBox(height: 8),
        GfButton(
          label: 'Skip',
          kind: GfButtonKind.text,
          onPressed: () => _goHome(context),
        ),
      ],
      children: [
        const Text('Welcome', style: GfText.levelTitle),
        const SizedBox(height: 4),
        Text(page.title, style: GfText.title),
        const SizedBox(height: 8),
        SizedBox(height: 60, child: Text(page.text, style: GfText.body)),
        const Spacer(),
        GfCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 304 / 220,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: page.image == null
                      ? const CustomPaint(painter: _GiftPainter())
                      : Image.asset(
                          page.image!,
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.medium,
                          gaplessPlayback: true,
                          excludeFromSemantics: true,
                        ),
                ),
              ),
              const SizedBox(height: 12),
              Text(page.caption, style: GfText.body),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < _pages.length; i++)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i == _index ? GfColors.primary : GfColors.border,
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// The orange gift under three stars of the last page.
class _GiftPainter extends CustomPainter {
  const _GiftPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFEEF7F3),
    );
    canvas.scale(size.width / 304);
    final line = Paint()
      ..color = GfColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    RRect box(double x, double y, double w, double h, double r) =>
        RRect.fromRectAndRadius(Rect.fromLTWH(x, y, w, h), Radius.circular(r));
    canvas.drawRRect(box(91, 98, 122, 80, 10), Paint()..color = GfColors.paper);
    canvas.drawRRect(box(84, 78, 136, 24, 8), Paint()..color = Colors.white);
    canvas.drawRRect(box(84, 78, 136, 24, 8), line);
    canvas.drawRect(
      const Rect.fromLTWH(144, 78, 16, 100),
      Paint()..color = const Color(0xFFEDEAF9),
    );
    canvas.drawRect(
      const Rect.fromLTWH(144, 78, 16, 100),
      line..strokeWidth = 2,
    );
    canvas.drawCircle(
      const Offset(152, 74),
      9,
      Paint()..color = GfColors.primary,
    );
    for (final (x, y, s) in const [
      (97.0, 49.0, 30.0),
      (152.0, 40.0, 36.0),
      (207.0, 49.0, 30.0),
    ]) {
      final star = TextPainter(
        text: TextSpan(
          text: String.fromCharCode(GfIcons.star.codePoint),
          style: TextStyle(
            fontFamily: GfIcons.star.fontFamily,
            fontSize: s,
            color: GfColors.primary,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      star.paint(canvas, Offset(x - star.width / 2, y - star.height / 2));
    }
  }

  @override
  bool shouldRepaint(_GiftPainter oldDelegate) => false;
}
