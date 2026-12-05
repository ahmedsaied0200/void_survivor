import 'dart:math' as math;

/// Separate scaling curves for each difficulty dimension (GDD part 23).
/// None of these are a single shared multiplier.
class DifficultyConfig {
  const DifficultyConfig._();

  static const int bossEvery = 5;
  static const int bossCount = 6;

  // ---- Normal enemies ----
  static double enemyHealth(int wave) {
    final w = wave - 1;
    return 1 + 0.085 * w + 0.0022 * w * w;
  }

  static double enemyDamage(int wave) =>
      math.min(3.5, 1 + 0.045 * (wave - 1));

  static double enemySpeed(int wave) =>
      1 + math.min(0.22, 0.006 * (wave - 1));

  /// Enemies that must be killed to clear a normal wave.
  static int spawnCount(int wave) =>
      math.min(160, (7 + 3.0 * wave + 0.05 * wave * wave).round());

  /// Seconds between spawn groups.
  static double spawnInterval(int wave) =>
      math.max(0.32, 1.7 * math.pow(0.945, wave - 1).toDouble());

  /// Enemies per spawn group.
  static int groupSize(int wave) => math.min(5, 1 + wave ~/ 6);

  /// Cap of simultaneously alive enemies (performance + fairness).
  static int maxAlive(int wave) => math.min(70, 16 + 2 * wave);

  // ---- Hybrids ----
  static const int hybridStartWave = 7;

  /// Chance a spawn slot becomes a hybrid (if any are unlocked).
  static double hybridChance(int wave) => wave < hybridStartWave
      ? 0
      : math.min(0.28, 0.05 + 0.011 * (wave - hybridStartWave));

  static int maxActiveHybrids(int wave) => math.min(8, 2 + wave ~/ 8);

  // ---- Bosses ----
  /// Which repetition of the six-boss cycle (0 = first time).
  static int bossCycle(int wave) => (wave ~/ bossEvery - 1) ~/ bossCount;

  static double bossHealth(int cycle) => 1 + 0.75 * cycle + 0.1 * cycle * cycle;
  static double bossDamage(int cycle) => 1 + 0.22 * cycle;
  static double bossSpeed(int cycle) => 1 + math.min(0.3, 0.07 * cycle);

  /// Attack cooldown multiplier (lower = more frequent).
  static double bossCooldown(int cycle) => math.max(0.6, 1 - 0.1 * cycle);

  /// Extra support enemies summoned per summon ability.
  static int bossExtraSupport(int cycle) => math.min(6, cycle * 2);

  static double bossRewardMultiplier(int cycle) => 1 + 0.5 * cycle;

  /// Low-intensity trickle of enemies during repeated boss waves.
  static double bossTrickleInterval(int cycle) =>
      cycle == 0 ? 0 : math.max(2.0, 6.0 - cycle);
}
