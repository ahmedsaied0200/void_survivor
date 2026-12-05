import 'dart:math' as math;
import 'dart:ui';

/// Extra power an elite infected carries. Each one changes how it plays and
/// has its own colour so players learn to read them.
enum EliteMod { armored, swift, regenerating, volatile }

extension EliteModInfo on EliteMod {
  String get label => switch (this) {
        EliteMod.armored => 'ARMORED',
        EliteMod.swift => 'SWIFT',
        EliteMod.regenerating => 'REGENERATING',
        EliteMod.volatile => 'VOLATILE',
      };

  Color get color => switch (this) {
        EliteMod.armored => const Color(0xFF9AA4AE),
        EliteMod.swift => const Color(0xFF6FB8E0),
        EliteMod.regenerating => const Color(0xFF7FC060),
        EliteMod.volatile => const Color(0xFFE0782E),
      };
}

class EliteConfig {
  const EliteConfig._();

  /// First wave elites can appear on.
  static const int startWave = 6;

  /// Chance a spawn becomes elite on [wave].
  static double chance(int wave) => wave < startWave ? 0 : math.min(0.12, 0.03 + 0.004 * (wave - startWave));

  /// Never more than this many alive at once.
  static const int maxAlive = 4;

  static const double healthMultiplier = 2.2;
  static const double rewardMultiplier = 3;
  static const double sizeMultiplier = 1.12;
  static const double dropChance = 0.6;

  // Modifier tuning.
  static const double armoredDamageTaken = 0.55;
  static const double swiftSpeed = 1.45;
  static const double regenPerSecond = 0.035; // of max health
  static const double regenDelay = 1.5; // seconds after a hit
  static const double volatileRadius = 90;
  static const double volatileDamage = 24;
}
