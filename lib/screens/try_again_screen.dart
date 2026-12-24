import 'package:flutter/material.dart';
import 'package:geometry_game/gameplay/hints.dart';
import 'package:geometry_game/theme/app_theme.dart';
import 'package:geometry_game/widgets/gf_widgets.dart';

/// Shown after a wrong answer (TryAgain, Play09_TooSmall / _TooBig). The hint
/// comes by itself after [triesBeforeHint] wrong answers.
class TryAgainScreen extends StatelessWidget {
  const TryAgainScreen({
    super.key,
    required this.tooSmall,
    required this.title,
    required this.comparison,
    required this.advice,
    required this.attempts,
    required this.hint,
  });

  final bool tooSmall;
  final String title;
  final String comparison;
  final String advice;
  final int attempts;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final hintOpen = attempts >= triesBeforeHint;
    return GfPage(
      center: true,
      bottom: [
        GfButton(
          label: 'Try again',
          onPressed: () => Navigator.of(context).pop(),
        ),
        if (!hintOpen) ...[
          const SizedBox(height: 8),
          const GfButton(
            label: 'Hint after 2 tries',
            icon: GfIcons.hint,
            kind: GfButtonKind.text,
            onPressed: null,
          ),
        ],
      ],
      children: [
        GfCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: GfColors.errorBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      tooSmall ? GfIcons.tooSmall : GfIcons.tooBig,
                      size: 22,
                      color: GfColors.error,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: GfText.heading.copyWith(color: GfColors.error),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                comparison,
                style: GfText.mono.copyWith(color: GfColors.text),
              ),
              const SizedBox(height: 8),
              Text(advice, style: GfText.body),
            ],
          ),
        ),
        if (hintOpen) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: GfColors.chip,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(GfIcons.hint, size: 22, color: GfColors.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Hint', style: GfText.levelTitle),
                      const SizedBox(height: 4),
                      Text(
                        hint,
                        style: GfText.body.copyWith(color: GfColors.text),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
