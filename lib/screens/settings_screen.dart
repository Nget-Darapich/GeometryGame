import 'package:flutter/material.dart';
import 'package:geometry_game/screens/game_flow.dart';
import 'package:geometry_game/screens/info_screens.dart';
import 'package:geometry_game/state/app_state.dart';
import 'package:geometry_game/theme/app_theme.dart';
import 'package:geometry_game/widgets/gf_widgets.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _reset(BuildContext context) async {
    final state = AppScope.read(context);
    final yes = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Reset progress?', style: GfText.heading),
        content: const Text(
          'All stars and badges are removed, and only Level 1 stays open.',
          style: GfText.body,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel', style: GfText.small),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              'Reset',
              style: GfText.small.copyWith(color: GfColors.error),
            ),
          ),
        ],
      ),
    );
    if (yes == true) state.resetProgress();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    Widget link(String label, Widget screen) => GfListRow(
      label: label,
      onTap: () => Navigator.of(context).push(GameFlow.route<void>(screen)),
    );
    Widget toggle(
      String label,
      String subtitle,
      bool value,
      ValueChanged<bool> onChanged,
    ) => MergeSemantics(
      child: GfListRow(
        label: label,
        subtitle: subtitle,
        onTap: () => onChanged(!value),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeTrackColor: GfColors.primary,
        ),
      ),
    );
    return GfPage(
      title: 'Settings',
      children: [
        GfCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('LANGUAGE', style: GfText.label),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: GfColors.track,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    for (final (language, label) in const [
                      (AppLanguage.english, 'English'),
                      (AppLanguage.khmer, 'ភាសាខ្មែរ'),
                    ])
                      Expanded(
                        child: Semantics(
                          selected: state.language == language,
                          child: GfButton(
                            label: label,
                            compact: true,
                            kind: state.language == language
                                ? GfButtonKind.primary
                                : GfButtonKind.text,
                            onPressed: () => state.language = language,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        GfListCard(
          children: [
            toggle(
              'Khmer numerals',
              'Show ០–៩ on measurement cards',
              state.khmerNumerals,
              (v) => state.khmerNumerals = v,
            ),
            toggle(
              'Sound',
              'Click when the answer is right',
              state.sound,
              (v) => state.sound = v,
            ),
            toggle(
              'Haptics',
              'Light tap feedback on checks',
              state.haptics,
              (v) => state.haptics = v,
            ),
          ],
        ),
        const SizedBox(height: 24),
        GfListCard(
          children: [
            link('Help & FAQ', const HelpScreen()),
            link('About GiftFit', const AboutScreen()),
            link('Privacy', const PrivacyScreen()),
            link('Licenses & credits', const CreditsScreen()),
          ],
        ),
        const SizedBox(height: 24),
        GfButton(
          label: 'Reset progress',
          icon: GfIcons.reset,
          kind: GfButtonKind.danger,
          onPressed: state.levelsSolved == 0 ? null : () => _reset(context),
        ),
      ],
    );
  }
}
