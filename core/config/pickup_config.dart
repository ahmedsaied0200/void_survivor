/// Drops left by killed infected, and the kill-streak bonus.
library;

enum PickupKind { medkit, ammo, doubleDamage, haste, infiniteAmmo, coins }

extension PickupInfo on PickupKind {
  String get label => switch (this) {
        PickupKind.medkit => 'MEDKIT',
        PickupKind.ammo => 'AMMO + GRENADE',
        PickupKind.doubleDamage => 'DOUBLE DAMAGE',
        PickupKind.haste => 'ADRENALINE',
        PickupKind.infiniteAmmo => 'ENDLESS AMMO',
        PickupKind.coins => 'COIN STASH',
      };

  /// Relative drop weight.
  int get weight => switch (this) {
        PickupKind.medkit => 30,
        PickupKind.ammo => 22,
        PickupKind.doubleDamage => 12,
        PickupKind.haste => 12,
        PickupKind.infiniteAmmo => 10,
        PickupKind.coins => 20,
      };

  bool get isHealing => this == PickupKind.medkit;
}

class PickupConfig {
  const PickupConfig._();

  static const double dropChance = 0.06;
  static const double hybridDropChance = 0.30;
  static const int bossDrops = 3;

  /// A drop is forced after this many kills without one.
  static const int pityKills = 28;

  /// Seconds a drop stays on the ground (blinks during the last 4).
  static const double lifetime = 14;
  static const int maxOnField = 14;

  /// Distance at which a drop is collected, and at which it starts
  /// sliding toward the player.
  static const double collectRadius = 34;
  static const double attractRadius = 90;
  static const double attractSpeed = 420;

  static const double buffSeconds = 10;

  /// Movement multiplier while the adrenaline buff is active.
  static const double hasteSpeed = 1.35;
  static const double medkitFraction = 0.25;
  static const int coinsBase = 25;
  static const int coinsPerWave = 6;
}

class StreakConfig {
  const StreakConfig._();

  /// Seconds allowed between kills before the streak resets.
  static const double window = 3.0;

  /// Shown on the HUD from this many kills.
  static const int showFrom = 5;

  /// +5% coins from kills for every 5 kills in the streak, up to +50%.
  static const int step = 5;
  static const double bonusPerStep = 0.05;
  static const double maxBonus = 0.5;

  static const List<int> milestones = [10, 25, 50, 100, 200];

  static double coinBonus(int streak) {
    final b = (streak ~/ step) * bonusPerStep;
    return b > maxBonus ? maxBonus : b;
  }
}
