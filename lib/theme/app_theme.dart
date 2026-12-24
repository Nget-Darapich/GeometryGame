import 'package:flutter/material.dart';

/// Colours read from the Figma file "GeometryGame".
abstract final class GfColors {
  static const background = Color(0xFFFAF9FD);
  static const field = Color(0xFFF3F2F8);
  static const chip = Color(0xFFEDEAF9);
  static const track = Color(0xFFECEAF3);
  static const border = Color(0xFFE4E1EE);
  static const primary = Color(0xFF382D85);
  static const text = Color(0xFF1C1B21);
  static const muted = Color(0xFF5F5C70);
  static const paper = Color(0xFFE65100);
  static const roundPaper = Color(0xFF0284C7);
  static const success = Color(0xFF047857);
  static const successBg = Color(0xFFE4F4EE);
  static const error = Color(0xFFBA1A1A);
  static const errorBg = Color(0xFFFFDAD6);
}

abstract final class GfShadows {
  static const card = [
    BoxShadow(
      color: Color(0x1F382D85),
      blurRadius: 32,
      offset: Offset(0, 12),
      spreadRadius: -8,
    ),
  ];
  static const pill = [
    BoxShadow(
      color: Color(0x14382D85),
      blurRadius: 12,
      offset: Offset(0, 4),
      spreadRadius: -4,
    ),
  ];
  static const primaryButton = [
    BoxShadow(
      color: Color(0x59382D85),
      blurRadius: 24,
      offset: Offset(0, 12),
      spreadRadius: -6,
    ),
  ];
  static const sheet = [
    BoxShadow(
      color: Color(0x1F382D85),
      blurRadius: 36,
      offset: Offset(0, -12),
      spreadRadius: -10,
    ),
  ];
}

/// Fonts of the design, bundled in assets/fonts.
///
/// Instrument Sans has no `²` or `³`, so Plus Jakarta Sans follows it, and
/// Noto Sans Khmer draws every Khmer letter and digit.
abstract final class GfText {
  static const _heading = 'PlusJakartaSans';
  static const _body = 'InstrumentSans';
  static const _mono = 'SplineSansMono';
  static const _fallback = ['PlusJakartaSans', 'NotoSansKhmer'];

  static const title = TextStyle(
    fontFamily: _heading,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w700,
    fontSize: 28,
    height: 34 / 28,
    letterSpacing: -0.4,
    color: GfColors.text,
  );
  static const heading = TextStyle(
    fontFamily: _heading,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w700,
    fontSize: 20,
    height: 26 / 20,
    letterSpacing: -0.1,
    color: GfColors.text,
  );
  static const cardTitle = TextStyle(
    fontFamily: _heading,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w600,
    fontSize: 18,
    height: 24 / 18,
    color: GfColors.text,
  );
  static const levelTitle = TextStyle(
    fontFamily: _heading,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w600,
    fontSize: 16,
    height: 22 / 16,
    color: GfColors.text,
  );
  static const eyebrow = TextStyle(
    fontFamily: _body,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w600,
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0.5,
    color: GfColors.primary,
  );
  static const label = TextStyle(
    fontFamily: _body,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w600,
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0.5,
    color: GfColors.muted,
  );
  static const small = TextStyle(
    fontFamily: _body,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w600,
    fontSize: 13,
    height: 18 / 13,
    letterSpacing: 0.1,
    color: GfColors.text,
  );
  static const body = TextStyle(
    fontFamily: _body,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0,
    color: GfColors.muted,
  );
  static const listItem = TextStyle(
    fontFamily: _body,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    height: 24 / 16,
    letterSpacing: 0,
    color: GfColors.text,
  );
  static const button = TextStyle(
    fontFamily: _body,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w600,
    fontSize: 15,
    height: 20 / 15,
    letterSpacing: 0,
    color: Colors.white,
  );
  static const mono = TextStyle(
    fontFamily: _mono,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0,
    color: GfColors.muted,
  );
}

/// The Material Symbols of the design, bundled as two small fonts
/// (assets/fonts/GfIcons.ttf and GfIconsFill.ttf).
abstract final class GfIcons {
  static const _line = 'GfIcons';
  static const _fill = 'GfIconsFill';

  static const levels = IconData(0xe9b0, fontFamily: _line);
  static const trending = IconData(0xe8e5, fontFamily: _line);
  static const howTo = IconData(0xea19, fontFamily: _line);
  static const settings = IconData(0xe8b8, fontFamily: _line);
  static const next = IconData(0xe409, fontFamily: _line);
  static const back = IconData(0xe408, fontFamily: _line);
  static const pause = IconData(0xe034, fontFamily: _line);
  static const lock = IconData(0xe88d, fontFamily: _line);
  static const lockOpen = IconData(0xe898, fontFamily: _line);
  static const replay = IconData(0xe042, fontFamily: _line);
  static const reset = IconData(0xf053, fontFamily: _line);
  static const hint = IconData(0xe0f0, fontFamily: _line);
  static const diamond = IconData(0xead5, fontFamily: _line);
  static const tooSmall = IconData(0xe94d, fontFamily: _line);
  static const tooBig = IconData(0xe94f, fontFamily: _line);
  static const globe = IconData(0xe894, fontFamily: _line);
  static const translate = IconData(0xe8e2, fontFamily: _line);
  static const badge = IconData(0xe739, fontFamily: _line);
  static const starLine = IconData(0xe838, fontFamily: _line);
  static const playLine = IconData(0xe037, fontFamily: _line);

  static const star = IconData(0xe838, fontFamily: _fill);
  static const play = IconData(0xe037, fontFamily: _fill);
  static const check = IconData(0xe86c, fontFamily: _fill);
  static const trophy = IconData(0xe71a, fontFamily: _fill);

  /// The icon of each present in the level list, by level id.
  static const _presents = <int, IconData>{
    1: IconData(0xf604, fontFamily: _line),
    2: IconData(0xf0d9, fontFamily: _line),
    3: IconData(0xe666, fontFamily: _line),
    4: IconData(0xe1a1, fontFamily: _line),
    5: IconData(0xea2f, fontFamily: _line),
    6: IconData(0xe192, fontFamily: _line),
    7: globe,
    8: IconData(0xe019, fontFamily: _line),
    9: IconData(0xf720, fontFamily: _line),
    10: IconData(0xe334, fontFamily: _line),
    11: IconData(0xe91d, fontFamily: _line),
    12: IconData(0xf6da, fontFamily: _line),
    13: IconData(0xf588, fontFamily: _line),
    14: IconData(0xeaac, fontFamily: _line),
    15: IconData(0xe3a1, fontFamily: _line),
  };

  static IconData present(int levelId) => _presents[levelId] ?? levels;
}

ThemeData buildGfTheme() {
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'InstrumentSans',
    fontFamilyFallback: const ['PlusJakartaSans', 'NotoSansKhmer'],
    colorScheme: ColorScheme.fromSeed(
      seedColor: GfColors.primary,
      primary: GfColors.primary,
      surface: GfColors.background,
    ),
    scaffoldBackgroundColor: GfColors.background,
  );
}
