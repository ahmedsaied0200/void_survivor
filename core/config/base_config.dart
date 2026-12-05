import 'dart:ui';

/// Buildings of the survivor camp (the main menu). Each opens a part of the
/// game and can be upgraded with scrap for a permanent bonus.
enum BuildingId { armory, barracks, quarters, kennel, command, radio }

class BuildingDef {
  const BuildingDef({
    required this.id,
    required this.name,
    required this.opens,
    required this.bonusLabel,
    required this.bonusPerLevel,
    required this.color,
  });

  final BuildingId id;
  final String name;

  /// What tapping it opens (shown under the name).
  final String opens;

  /// e.g. 'weapon damage' — shown as "+6% weapon damage".
  final String bonusLabel;

  /// Fraction added per level (0.03 = +3%).
  final double bonusPerLevel;
  final Color color;

  double bonus(int level) => bonusPerLevel * level;
  String describe(int level) => '+${(bonus(level) * 100).round()}% $bonusLabel';
}

class BaseConfig {
  const BaseConfig._();

  static const int maxLevel = 5;

  /// Scrap to go from level i to i+1.
  static const List<int> upgradeCosts = [40, 90, 160, 260, 400];

  static const List<BuildingDef> buildings = [
    BuildingDef(id: BuildingId.armory, name: 'ARMORY', opens: 'SHOP', bonusLabel: 'weapon damage', bonusPerLevel: 0.03, color: Color(0xFFD4AE45)),
    BuildingDef(id: BuildingId.barracks, name: 'BARRACKS', opens: 'LOADOUT', bonusLabel: 'max health', bonusPerLevel: 0.04, color: Color(0xFFC9BE9F)),
    BuildingDef(id: BuildingId.quarters, name: 'QUARTERS', opens: 'LOCKER', bonusLabel: 'pickup range', bonusPerLevel: 0.08, color: Color(0xFF9BAA3C)),
    BuildingDef(id: BuildingId.kennel, name: 'KENNEL', opens: 'K9', bonusLabel: 'K9 health & bite', bonusPerLevel: 0.08, color: Color(0xFFB0824A)),
    BuildingDef(id: BuildingId.command, name: 'COMMAND', opens: 'STORY', bonusLabel: 'XP from runs', bonusPerLevel: 0.05, color: Color(0xFFC0342C)),
    BuildingDef(id: BuildingId.radio, name: 'RADIO TOWER', opens: 'OPERATIONS', bonusLabel: 'coins from runs', bonusPerLevel: 0.04, color: Color(0xFF7FC8E8)),
  ];

  static BuildingDef of(BuildingId id) => buildings[id.index];

  /// Bonus fraction for a building at the profile's level.
  static double bonus(Map<BuildingId, int> levels, BuildingId id) => of(id).bonus(levels[id] ?? 0);
}

/// Where scrap comes from.
class ScrapConfig {
  const ScrapConfig._();

  /// Chance an ordinary kill drops 1 scrap.
  static const double killChance = 0.06;
  static const int eliteScrap = 3;
  static const int bossScrap = 25;

  /// Scrap for clearing a wave: 1 per this many waves.
  static const int wavesPerScrap = 3;

  static int storyFirstClear(int stageId) => 15 + stageId * 2;
  static const int dungeonClear = 60;
}
