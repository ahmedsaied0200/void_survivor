/// The K9 companion: bought once in the shop, upgraded per stat.
enum DogStat { bite, speed, toughness }

extension DogStatInfo on DogStat {
  String get label => switch (this) {
        DogStat.bite => 'BITE',
        DogStat.speed => 'SPEED',
        DogStat.toughness => 'TOUGHNESS',
      };
}

/// Effective companion stats for one run.
class DogStats {
  const DogStats({required this.biteDamage, required this.speed, required this.maxHealth});

  final double biteDamage;
  final double speed;
  final double maxHealth;
}

class DogConfig {
  const DogConfig._();

  static const int price = 3000;
  static const int maxLevel = 5;

  static const double baseBite = 32;
  static const double bitePerLevel = 0.22;
  static const double baseSpeed = 250;
  static const double speedPerLevel = 0.08;
  static const double baseHealth = 140;
  static const double healthPerLevel = 0.3;

  static const List<int> upgradeCosts = [400, 800, 1400, 2200, 3400];

  /// Seconds between bites.
  static const double biteCooldown = 0.55;
  static const double biteReach = 14;

  /// The dog only chases infected this close to the player.
  static const double aggroRange = 330;

  /// It runs back when it strays further than this from the player.
  static const double leash = 460;

  /// Drops within this range of the player get fetched when it is calm.
  static const double fetchRange = 380;

  /// Seconds the dog stays down after its health runs out.
  static const double downSeconds = 8;
  static const double reviveHealth = 0.5;

  /// Damage per second from each infected touching it (scaled by wave).
  static const double contactDps = 9;
  static const double bossContactDps = 28;

  /// [bonus] is the kennel's extra bite and health (0.16 = +16%).
  static DogStats statsFor(Map<DogStat, int> levels, {double bonus = 0}) {
    int lv(DogStat s) => (levels[s] ?? 0).clamp(0, maxLevel);
    return DogStats(
      biteDamage: baseBite * (1 + bitePerLevel * lv(DogStat.bite)) * (1 + bonus),
      speed: baseSpeed * (1 + speedPerLevel * lv(DogStat.speed)),
      maxHealth: baseHealth * (1 + healthPerLevel * lv(DogStat.toughness)) * (1 + bonus),
    );
  }
}
