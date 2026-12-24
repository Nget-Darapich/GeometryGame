import 'package:flutter/material.dart';
import 'package:geometry_game/theme/app_theme.dart';

/// White rounded card ("card-action", radius 24).
class GfCard extends StatelessWidget {
  const GfCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.clip = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool clip;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: const Color(0x66E4E1EE)),
      boxShadow: GfShadows.card,
    ),
    clipBehavior: clip ? Clip.antiAlias : Clip.none,
    padding: padding,
    child: child,
  );
}

enum GfButtonKind { primary, outline, soft, danger, text }

/// The buttons of the design: 52 px high, or 48 px when [compact].
class GfButton extends StatelessWidget {
  const GfButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.kind = GfButtonKind.primary,
    this.icon,
    this.compact = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final GfButtonKind kind;
  final IconData? icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (kind) {
      GfButtonKind.primary => (GfColors.primary, Colors.white),
      GfButtonKind.outline => (Colors.white, GfColors.primary),
      GfButtonKind.soft => (GfColors.field, GfColors.primary),
      GfButtonKind.danger => (GfColors.errorBg, GfColors.error),
      GfButtonKind.text => (Colors.transparent, GfColors.primary),
    };
    final radius = BorderRadius.circular(compact ? 12 : 16);
    final style = (compact ? GfText.small : GfText.button).copyWith(
      color: foreground,
    );
    return Opacity(
      opacity: onPressed == null ? 0.4 : 1,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: kind == GfButtonKind.primary && !compact
              ? GfShadows.primaryButton
              : null,
        ),
        child: Material(
          color: background,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: kind == GfButtonKind.outline
                ? const BorderSide(color: GfColors.border)
                : BorderSide.none,
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: Container(
              constraints: BoxConstraints(minHeight: compact ? 48 : 52),
              padding: EdgeInsets.symmetric(
                horizontal: compact ? 8 : 24,
                vertical: 8,
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: compact ? 16 : 20, color: foreground),
                    SizedBox(width: compact ? 4 : 8),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      style: style,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// White 48 × 48 icon button (settings, pause).
class GfSquareIconButton extends StatelessWidget {
  const GfSquareIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: tooltip,
    child: DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: GfShadows.pill,
      ),
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: GfColors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox.square(
            dimension: 48,
            child: Icon(icon, size: 22, color: GfColors.primary),
          ),
        ),
      ),
    ),
  );
}

/// White pill with a star: "6 / 45", "Try 1 · 3★".
class GfStarPill extends StatelessWidget {
  const GfStarPill({super.key, required this.label, this.badge = false});

  final String label;

  /// Puts the star in a small purple circle.
  final bool badge;

  @override
  Widget build(BuildContext context) {
    const star = Icon(GfIcons.star, size: 16, color: GfColors.primary);
    return Container(
      constraints: const BoxConstraints(minHeight: 48),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: GfColors.border),
        boxShadow: GfShadows.pill,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (badge)
            const CircleAvatar(
              radius: 12,
              backgroundColor: GfColors.chip,
              child: star,
            )
          else
            star,
          SizedBox(width: badge ? 8 : 4),
          Text(label, style: GfText.small),
        ],
      ),
    );
  }
}

/// Small rounded label.
class GfChip extends StatelessWidget {
  const GfChip(this.label, {super.key, this.success = false, this.icon});

  final String label;
  final bool success;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final color = success ? GfColors.success : GfColors.primary;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: success ? 16 : 8,
        vertical: success ? 4 : 2,
      ),
      decoration: BoxDecoration(
        color: success ? GfColors.successBg : GfColors.chip,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(label, style: GfText.eyebrow.copyWith(color: color)),
          ),
        ],
      ),
    );
  }
}

/// A list row: icon tile, label, optional line under it, and what stands at
/// the end (an arrow unless [trailing] is given).
class GfListRow extends StatelessWidget {
  const GfListRow({
    super.key,
    required this.label,
    this.icon,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.muted = false,
  });

  final String label;
  final IconData? icon;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool muted;

  @override
  Widget build(BuildContext context) => Material(
    color: muted ? const Color(0xFFF7F6FB) : Colors.white,
    child: InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 56),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            if (icon != null) ...[
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: muted ? GfColors.track : GfColors.field,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: muted ? GfColors.muted : GfColors.primary,
                ),
              ),
              const SizedBox(width: 16),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: GfText.listItem),
                  if (subtitle != null) Text(subtitle!, style: GfText.body),
                ],
              ),
            ),
            const SizedBox(width: 8),
            trailing ??
                const Icon(GfIcons.next, size: 18, color: GfColors.muted),
          ],
        ),
      ),
    ),
  );
}

/// White card holding rows with a thin line between them.
class GfListCard extends StatelessWidget {
  const GfListCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => GfCard(
    padding: EdgeInsets.zero,
    clip: true,
    child: Column(
      children: [
        for (final (i, child) in children.indexed) ...[
          if (i > 0) const Divider(height: 1, color: Color(0x99E4E1EE)),
          child,
        ],
      ],
    ),
  );
}

/// Label and number box of the play screens.
class GfNumberField extends StatelessWidget {
  const GfNumberField({
    super.key,
    required this.label,
    required this.controller,
    this.onChanged,
    this.onSubmitted,
  });

  final String label;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GfText.label),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          onChanged: onChanged,
          onSubmitted: (_) => onSubmitted?.call(),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: GfText.listItem,
          decoration: InputDecoration(
            // Not an example size: that would give the answer away.
            hintText: '0',
            hintStyle: GfText.listItem.copyWith(color: const Color(0xFFA29FB2)),
            filled: true,
            fillColor: GfColors.field,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            border: border,
            enabledBorder: border,
            focusedBorder: border.copyWith(
              borderSide: const BorderSide(color: GfColors.primary, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

/// Three stars, the first [earned] of them filled.
class GfStars extends StatelessWidget {
  const GfStars({super.key, required this.earned, this.size = 16});

  final int earned;
  final double size;

  @override
  Widget build(BuildContext context) => Semantics(
    label: '$earned of 3 stars',
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 3; i++)
          Padding(
            padding: EdgeInsets.only(left: i == 0 ? 0 : size / 4),
            child: Icon(
              i < earned ? GfIcons.star : GfIcons.starLine,
              size: size,
              color: i < earned ? GfColors.primary : const Color(0xFFBDB8D6),
            ),
          ),
      ],
    ),
  );
}

/// A scrolling page, at most 448 px wide. With [title] it has a back arrow;
/// [bottom] stays at the foot of the screen.
class GfPage extends StatelessWidget {
  const GfPage({
    super.key,
    required this.children,
    this.title,
    this.trailing,
    this.bottom = const [],
    this.center = false,
  });

  final List<Widget> children;
  final String? title;
  final Widget? trailing;
  final List<Widget> bottom;

  /// Centres [children] between the title and [bottom].
  final bool center;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: 448,
                minHeight: constraints.maxHeight,
              ),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (title != null) ...[
                        Row(
                          children: [
                            IconButton(
                              tooltip: 'Back',
                              onPressed: () => Navigator.of(context).maybePop(),
                              icon: const Icon(
                                GfIcons.back,
                                color: GfColors.primary,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(title!, style: GfText.heading),
                            ),
                            ?trailing,
                          ],
                        ),
                        const SizedBox(height: 24),
                      ],
                      if (center) const Spacer(),
                      ...children,
                      const Spacer(),
                      if (bottom.isNotEmpty) const SizedBox(height: 24),
                      ...bottom,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
