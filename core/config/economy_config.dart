import 'dart:math' as math;

/// Equipment upgrades that are not weapons (shop "Other equipment").
enum GearId { vitality, armor, boots }

/// Grenade upgrade tracks (kept separate from weapon upgrades).
enum GrenadeUpgrade { damage, radius, capacity }

class GrenadeConfig {
  const GrenadeConfig._();

  static const int maxLevel = 5;
  static const double baseDamage = 160;
  static const double damagePerLevel = 0.20;
  static const double baseRadius = 120;
  static const double radiusPerLevel = 0.10;
  static const int baseCapacity = 5;

  /// Most grenades a run can hold after pickups and perks.
  static const int runCap = 12;
  static const int capacityPerLevel = 1;

  /// Bosses take reduced grenade damage so grenades don't trivialize them.
  static const double bossDamageMultiplier = 0.5;

  static const double fuse = 0.55;
  static const double throwDistance = 240;
  static const double cooldown = 0.6;

  static const int pricePerGrenade = 60;
  static const int packSize = 3;
  static const List<int> upgradeCosts = [250, 480, 820, 1300, 2000];

  static double damage(int lv) => baseDamage * (1 + damagePerLevel * lv);
  static double radius(int lv) => baseRadius * (1 + radiusPerLevel * lv);
  static int capacity(int lv) => baseCapacity + capacityPerLevel * lv;
}

class ShieldConfig {
  const ShieldConfig._();

  static const int maxLevel = 5;
  static const double baseCapacity = 60;
  static const double capacityPerLevel = 25;

  /// Price of buying a shield charge (destroyed on death).
  static const int basePrice = 300;
  static const int pricePerLevel = 60;
  static const List<int> upgradeCosts = [400, 750, 1200, 1800, 2700];

  static double capacity(int lv) => baseCapacity + capacityPerLevel * lv;
  static int price(int lv) => basePrice + pricePerLevel * lv;
}

class GearConfig {
  const GearConfig._();

  static const int maxLevel = 5;

  static const Map<GearId, String> names = {
    GearId.vitality: 'VITALITY SERUM',
    GearId.armor: 'COMBAT ARMOR',
    GearId.boots: 'SPRINT BOOTS',
  };

  static const Map<GearId, String> descriptions = {
    GearId.vitality: '+15 max health per level.',
    GearId.armor: '+4% damage resistance per level.',
    GearId.boots: '+5% movement speed per level.',
  };

  static const Map<GearId, List<int>> costs = {
    GearId.vitality: [300, 600, 1000, 1600, 2500],
    GearId.armor: [400, 800, 1350, 2100, 3200],
    GearId.boots: [250, 500, 850, 1350, 2100],
  };

  static double maxHealthBonus(int lv) => 15.0 * lv;
  static double resistanceBonus(int lv) => 0.04 * lv;
  static double speedMultiplier(int lv) => 1 + 0.05 * lv;
}

/// Player level curve and rewards.
class LevelConfig {
  const LevelConfig._();

  static const int maxLevel = 100;

  /// XP needed to go from [level] to level+1.
  static int xpToNext(int level) => (120 * math.pow(level, 1.35)).round();

  /// Coins granted when reaching [level].
  static int levelUpCoins(int level) => 40 + level * 15;

  /// Permanent max health bonus per player level.
  static const double healthPerLevel = 2;
}

/// Run reward tuning.
class RewardConfig {
  const RewardConfig._();

  static int waveClearCoins(int wave) => 10 + wave * 3;
  static int waveClearXp(int wave) => 8 + wave * 4;

  /// Slight coin growth with wave number so late waves stay rewarding.
  static double coinMultiplier(int wave) => 1 + 0.02 * (wave - 1);
  static double xpMultiplier(int wave) => 1 + 0.03 * (wave - 1);
}
