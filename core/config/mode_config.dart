import 'dart:math' as math;
import 'dart:ui';

/// Day and night in the classic modes: a few waves of day, then night
/// waves where the infected are stronger and pay more.
class DayNightConfig {
  const DayNightConfig._();

  static const int dayWaves = 3;
  static const int nightWaves = 2;
  static int get cycle => dayWaves + nightWaves;

  static const double nightSpeed = 1.12;
  static const double nightDamage = 1.15;
  static const double nightCoins = 1.25;

  /// How dark the screen gets at full night and the light around the player.
  static const double nightShade = 0.55;
  static const double lightRadius = 300;

  /// Waves 4-5, 9-10, ... are night.
  static bool isNightWave(int wave) => wave > 0 && (wave - 1) % cycle >= dayWaves;
}

/// Ways to play a run.
enum GameMode { survival, hardcore, bossRush, weekly, escort }

/// Rule changes used by the weekly challenge.
enum Mutator { horde, brutes, frenzy, heavyHitters, glassCannon, scarcity, eliteSurge, darkness, volatile, noHealing }

class ModeDef {
  const ModeDef({
    required this.mode,
    required this.name,
    required this.tagline,
    required this.description,
    required this.unlockWave,
    required this.color,
  });

  final GameMode mode;
  final String name;
  final String tagline;
  final String description;

  /// Best survival wave needed to unlock (0 = always available).
  final int unlockWave;
  final Color color;
}

class MutatorDef {
  const MutatorDef(this.id, this.name, this.description);
  final Mutator id;
  final String name;
  final String description;
}

class ModeConfig {
  const ModeConfig._();

  static const Map<GameMode, ModeDef> defs = {
    GameMode.survival: ModeDef(
      mode: GameMode.survival,
      name: 'SURVIVAL',
      tagline: 'The classic',
      description: 'Endless waves. A boss every 5th wave.',
      unlockWave: 0,
      color: Color(0xFFC9BE9F),
    ),
    GameMode.hardcore: ModeDef(
      mode: GameMode.hardcore,
      name: 'HARDCORE',
      tagline: 'No second chances',
      description: 'No shield, no healing of any kind, infected hit 25% harder. +50% coins.',
      unlockWave: 8,
      color: Color(0xFFB8322A),
    ),
    GameMode.bossRush: ModeDef(
      mode: GameMode.bossRush,
      name: 'BOSS RUSH',
      tagline: 'Back to back',
      description: 'Every wave is a boss. How many can you put down?',
      unlockWave: 10,
      color: Color(0xFFD9A441),
    ),
    GameMode.escort: ModeDef(
      mode: GameMode.escort,
      name: 'ESCORT',
      tagline: 'Get them out alive',
      description: 'A bigger map. Guide a survivor to random checkpoints; they only move while you stay close. If they die, the run ends.',
      unlockWave: 12,
      color: Color(0xFF6FA8C7),
    ),
    GameMode.weekly: ModeDef(
      mode: GameMode.weekly,
      name: 'WEEKLY OP',
      tagline: 'New rules every week',
      description: 'Two rule changes that rotate every Monday. Reach the target wave for a bonus.',
      unlockWave: 5,
      color: Color(0xFF8FA04A),
    ),
  };

  static ModeDef of(GameMode m) => defs[m]!;

  // ---- Hardcore.
  static const double hardcoreEnemyDamage = 1.25;
  static const double hardcoreCoins = 1.5;

  // ---- Boss rush.
  static const double bossRushCoins = 0.7;

  // ---- Weekly.
  static const int weeklyTargetWave = 10;
  static const int weeklyRewardCoins = 600;
  static const double weeklyCoins = 1.25;
  static const int weeklyMutatorCount = 2;

  static const double hordeSpawns = 1.4;
  static const double brutesHealth = 1.35;
  static const double frenzySpeed = 1.18;
  static const double heavyHittersDamage = 1.3;
  static const double glassCannonDamage = 2.0;
  static const double glassCannonHealth = 0.5;

  static const List<MutatorDef> mutators = [
    MutatorDef(Mutator.horde, 'THE HORDE', '+40% infected in every wave'),
    MutatorDef(Mutator.brutes, 'THICK HIDES', 'Infected have +35% health'),
    MutatorDef(Mutator.frenzy, 'FRENZY', 'Infected move 18% faster'),
    MutatorDef(Mutator.heavyHitters, 'HEAVY HITTERS', 'Infected deal +30% damage'),
    MutatorDef(Mutator.glassCannon, 'GLASS CANNON', 'You deal double damage but have half health'),
    MutatorDef(Mutator.scarcity, 'SCARCITY', 'Nothing drops from the infected'),
    MutatorDef(Mutator.eliteSurge, 'ELITE SURGE', 'Elites show up four times as often'),
    MutatorDef(Mutator.darkness, 'ETERNAL NIGHT', 'Permanent blackout: only a small pool of light'),
    MutatorDef(Mutator.volatile, 'VOLATILE DEAD', 'Every infected bursts when it dies'),
    MutatorDef(Mutator.noHealing, 'NO MEDICINE', 'No healing of any kind'),
  ];

  /// Rules the weekly challenge rotates through.
  static const List<Mutator> weeklyPool = [
    Mutator.horde,
    Mutator.brutes,
    Mutator.frenzy,
    Mutator.heavyHitters,
    Mutator.glassCannon,
    Mutator.scarcity,
  ];

  static const double eliteSurgeChance = 4;
  static const double volatileRadius = 55;
  static const double volatileDamage = 7;

  static MutatorDef mutator(Mutator m) => mutators.firstWhere((d) => d.id == m);

  /// Monday-based week number (same for the whole week, in local dates).
  static int weekKey(DateTime now) {
    final day = DateTime.utc(now.year, now.month, now.day);
    return day.difference(DateTime.utc(2024, 1, 1)).inDays ~/ 7; // 2024-01-01 was a Monday
  }

  /// The rule changes for a given week (stable for everyone that week).
  static List<Mutator> weeklyMutators(int weekKey) {
    final pool = List.of(weeklyPool)..shuffle(math.Random(weekKey * 7919 + 13));
    return pool.take(weeklyMutatorCount).toList();
  }

  /// Days left until the weekly challenge rotates.
  static int daysLeftInWeek(DateTime now) => 8 - now.weekday;
}
