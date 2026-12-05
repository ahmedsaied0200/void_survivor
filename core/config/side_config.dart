import '../../models/enemy_model.dart';

/// Optional objectives that pop up during a wave.
enum SideKind { supplyDrop, radio }

class SideConfig {
  const SideConfig._();

  /// First wave they can appear and the chance per regular wave.
  static const int fromWave = 3;
  static const double chance = 0.35;

  /// Seconds into the wave before it appears (random in range).
  static const double delayMin = 4;
  static const double delayMax = 10;

  /// How far from the player it appears.
  static const double distMin = 380;
  static const double distMax = 620;

  // Supply drop: reach the crate in time.
  static const double supplyTime = 25;
  static const double supplyReach = 50;
  static int supplyCoins(int wave) => 30 + wave * 10;
  static const double supplyKeyChance = 0.15;

  // Radio: stand by the transmitter long enough before time runs out.
  static const double radioTime = 35;
  static const double radioHold = 8;
  static const double radioRadius = 95;
  static int radioCoins(int wave) => 40 + wave * 12;
  static const int radioScrap = 6;
  static int radioXp(int wave) => 30 + wave * 5;

  static String title(SideKind k) => switch (k) {
        SideKind.supplyDrop => 'SUPPLY DROP',
        SideKind.radio => 'DISTRESS SIGNAL',
      };
}

/// Supply crates opened at the camp with keys.
class KeyConfig {
  const KeyConfig._();

  /// Chance a boss drops a key, and the keys other sources give.
  static const double bossChance = 0.5;
  static const double eliteChance = 0.03;
  static const int dungeonKeys = 2;
  static const int chainKeys = 3;
  static const int maxKeys = 99;
}

/// Waves with a twist that break the routine now and then.
enum SpecialWave { hounds, swarm, elites, heavies, fog }

class SpecialWaveDef {
  const SpecialWaveDef({
    required this.id,
    required this.name,
    required this.subtitle,
    this.kinds = const [],
    this.countMul = 1,
    this.healthMul = 1,
    this.allElite = false,
    this.darkness = 0,
  });

  final SpecialWave id;
  final String name;
  final String subtitle;

  /// Only these infected spawn (empty = the usual mix).
  final List<EnemyKind> kinds;
  final double countMul;
  final double healthMul;
  final bool allElite;

  /// Screen darkness (fog wave).
  final double darkness;
}

class SpecialWaveConfig {
  const SpecialWaveConfig._();

  static const int fromWave = 7;
  static const double chance = 0.18;

  /// Regular waves between two special ones at least.
  static const int minGap = 4;
  static const double rewardMul = 1.6;

  static const List<SpecialWaveDef> defs = [
    SpecialWaveDef(id: SpecialWave.hounds, name: 'THE HOUNDS', subtitle: 'ONLY DOGS AND RUNNERS • FAST AND MANY', kinds: [EnemyKind.zombieDog, EnemyKind.runner], countMul: 1.3),
    SpecialWaveDef(id: SpecialWave.swarm, name: 'THE SWARM', subtitle: 'TWICE AS MANY • HALF AS TOUGH', kinds: [EnemyKind.walker, EnemyKind.runner], countMul: 2, healthMul: 0.5),
    SpecialWaveDef(id: SpecialWave.elites, name: 'ELITE GUARD', subtitle: 'FEWER INFECTED • EVERY ONE AN ELITE', countMul: 0.45, allElite: true),
    SpecialWaveDef(id: SpecialWave.heavies, name: 'HEAVY HITTERS', subtitle: 'BRUTES AND RIOT SHIELDS ONLY', kinds: [EnemyKind.brute, EnemyKind.riot], countMul: 0.5),
    SpecialWaveDef(id: SpecialWave.fog, name: 'THE FOG', subtitle: 'YOU CAN BARELY SEE • THEY CAN SMELL YOU', darkness: 0.65),
  ];

  static SpecialWaveDef of(SpecialWave w) => defs[w.index];
}
