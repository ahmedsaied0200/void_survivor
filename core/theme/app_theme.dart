import 'package:flutter/material.dart';

import 'palette.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData build() {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: Palette.void0,
      colorScheme: base.colorScheme.copyWith(
        primary: Palette.accent,
        secondary: Palette.blood,
        surface: Palette.void1,
      ),
      textTheme: base.textTheme.apply(bodyColor: Palette.white, displayColor: Palette.white),
      sliderTheme: const SliderThemeData(
        activeTrackColor: Palette.accent,
        thumbColor: Palette.accent,
        inactiveTrackColor: Palette.void2,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Palette.accent : Palette.textDim),
        trackColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? Palette.accent.withValues(alpha: 0.35) : Palette.void2),
      ),
    );
  }

  static const TextStyle label = TextStyle(
    color: Palette.textDim,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 2,
  );

  static const TextStyle title = TextStyle(
    color: Palette.white,
    fontSize: 22,
    fontWeight: FontWeight.w900,
    letterSpacing: 4,
  );

  static const TextStyle value = TextStyle(
    color: Palette.white,
    fontSize: 16,
    fontWeight: FontWeight.w900,
    letterSpacing: 1,
  );
}
