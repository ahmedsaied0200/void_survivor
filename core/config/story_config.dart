import 'dart:ui';

import '../../models/boss_model.dart';
import '../../models/enemy_model.dart';
import 'map_config.dart';

/// What a story stage asks the player to do.
enum StoryGoal { survive, kills, killKind, hold, nests, escort, boss, waves }

class StageDef {
  const StageDef({
    required this.id,
    required this.title,
    required this.brief,
    required this.map,
    required this.goal,
    required this.startWave,
    required this.reward,
    this.target = 0,
    this.kind,
    this.boss,
  });

  /// 1..30, also the play order.
  final int id;
  final String title;
  final String brief;
  final MapId map;
  final StoryGoal goal;

  /// Seconds (survive, hold), kills, nests or checkpoints depending on [goal].
  final int target;

  /// The infected to hunt for [StoryGoal.killKind] (also spawned more often).
  final EnemyKind? kind;

  /// The boss to defeat for [StoryGoal.boss].
  final BossType? boss;

  /// Waves begin here, so later stages start hard.
  final int startWave;

  /// Coins for the first clear.
  final int reward;

  int get chapter => (id - 1) ~/ StoryConfig.stagesPerChapter;
}

class ChapterDef {
  const ChapterDef(this.name, this.subtitle, this.color);
  final String name;
  final String subtitle;
  final Color color;
}

class StoryConfig {
  const StoryConfig._();

  static const int stagesPerChapter = 6;
  static const int maxStars = 3;

  /// Extra pay for each star earned for the first time after the first.
  static const double starBonus = 0.3;

  /// Pay for clearing a stage again without new stars.
  static const double replayReward = 0.15;

  /// Share of spawns that become the hunted kind in kill-kind stages.
  static const double favorChance = 0.35;

  /// Health fraction for the second and third star.
  static const double starHealth = 0.5;

  static const double holdRadius = 120;
  static const double holdDistance = 520;

  static const double nestHealth = 520;
  static const double nestHealthPerWave = 0.08;
  static const double nestSpawnEvery = 3.5;
  static const int nestSpawnCap = 26;
  static const double nestRadius = 30;

  static const List<ChapterDef> chapters = [
    ChapterDef('OUTBREAK', 'The compound falls', Color(0xFF9BAA3C)),
    ChapterDef('STREETS', 'Through the dead city', Color(0xFFC57B2E)),
    ChapterDef('QUARANTINE', 'The hospital wards', Color(0xFF9FB3BD)),
    ChapterDef('DEEP WOODS', 'Nowhere left to hide', Color(0xFF6E9B45)),
    ChapterDef('THE VOID', 'End of the line', Color(0xFFC0342C)),
  ];

  static const List<StageDef> stages = [
    // ---- Chapter 1: OUTBREAK
    StageDef(id: 1, title: 'FIRST LIGHT', brief: 'The fences are down. Stay alive until help sees your flare.', map: MapId.compound, goal: StoryGoal.survive, target: 60, startWave: 1, reward: 150),
    StageDef(id: 2, title: 'CLEAN SWEEP', brief: 'Clear the yard so the others can get out.', map: MapId.compound, goal: StoryGoal.kills, target: 40, startWave: 2, reward: 200),
    StageDef(id: 3, title: 'RUNNERS', brief: 'Something fast is picking off the stragglers. Hunt them.', map: MapId.compound, goal: StoryGoal.killKind, target: 15, kind: EnemyKind.runner, startWave: 3, reward: 250),
    StageDef(id: 4, title: 'HOLD THE GATE', brief: 'Stand in the marked zone while the gate closes.', map: MapId.compound, goal: StoryGoal.hold, target: 30, startWave: 3, reward: 300),
    StageDef(id: 5, title: 'THE NEST', brief: 'They are breeding in the motor pool. Burn the nests.', map: MapId.compound, goal: StoryGoal.nests, target: 2, startWave: 4, reward: 350),
    StageDef(id: 6, title: 'ABOMINATION', brief: 'The thing that broke the fence is back.', map: MapId.compound, goal: StoryGoal.boss, boss: BossType.abomination, startWave: 5, reward: 600),
    // ---- Chapter 2: STREETS
    StageDef(id: 7, title: 'RUSH HOUR', brief: 'The street is packed. Hold out until the bridge clears.', map: MapId.street, goal: StoryGoal.survive, target: 90, startWave: 6, reward: 400),
    StageDef(id: 8, title: 'DOG DAYS', brief: 'Infected packs are hunting the alleys. Thin them out.', map: MapId.street, goal: StoryGoal.killKind, target: 18, kind: EnemyKind.zombieDog, startWave: 6, reward: 450),
    StageDef(id: 9, title: 'THE MEDIC', brief: 'Walk the medic to the pharmacy. Keep them breathing.', map: MapId.street, goal: StoryGoal.escort, target: 2, startWave: 6, reward: 500),
    StageDef(id: 10, title: 'SPITTING DISTANCE', brief: 'Spitters have the rooftops. Take them down.', map: MapId.street, goal: StoryGoal.killKind, target: 12, kind: EnemyKind.spitter, startWave: 7, reward: 500),
    StageDef(id: 11, title: 'BARRICADE', brief: 'Guard the barricade while it is welded shut.', map: MapId.street, goal: StoryGoal.hold, target: 45, startWave: 8, reward: 550),
    StageDef(id: 12, title: 'PLAGUE QUEEN', brief: 'Her brood fills the sewers. End her.', map: MapId.street, goal: StoryGoal.boss, boss: BossType.plagueQueen, startWave: 10, reward: 900),
    // ---- Chapter 3: QUARANTINE
    StageDef(id: 13, title: 'QUARANTINE', brief: 'The wards are crawling with nests. Destroy them all.', map: MapId.hospital, goal: StoryGoal.nests, target: 3, startWave: 11, reward: 600),
    StageDef(id: 14, title: 'SCREAMING HALLS', brief: 'The screamers keep calling more. Silence them.', map: MapId.hospital, goal: StoryGoal.killKind, target: 10, kind: EnemyKind.screamer, startWave: 11, reward: 650),
    StageDef(id: 15, title: 'BODY COUNT', brief: 'Clear the main hall, whatever it takes.', map: MapId.hospital, goal: StoryGoal.kills, target: 120, startWave: 12, reward: 650),
    StageDef(id: 16, title: 'GET UP AGAIN', brief: 'The dead here do not stay down. Make sure of it.', map: MapId.hospital, goal: StoryGoal.killKind, target: 12, kind: EnemyKind.reviver, startWave: 12, reward: 700),
    StageDef(id: 17, title: 'EVACUATION', brief: 'Get the last doctor to the helipad.', map: MapId.hospital, goal: StoryGoal.escort, target: 3, startWave: 13, reward: 800),
    StageDef(id: 18, title: 'COLOSSUS', brief: 'It tore through the east wing. Stop it here.', map: MapId.hospital, goal: StoryGoal.boss, boss: BossType.colossus, startWave: 15, reward: 1200),
    // ---- Chapter 4: DEEP WOODS
    StageDef(id: 19, title: 'DEEP WOODS', brief: 'Lost in the trees. Last until dawn.', map: MapId.forest, goal: StoryGoal.survive, target: 150, startWave: 16, reward: 800),
    StageDef(id: 20, title: 'UNDERGROUND', brief: 'They come up through the soil. Dig them out.', map: MapId.forest, goal: StoryGoal.killKind, target: 12, kind: EnemyKind.burrower, startWave: 16, reward: 850),
    StageDef(id: 21, title: 'RIOT LINE', brief: 'The old riot squad still holds the road. Break it.', map: MapId.forest, goal: StoryGoal.killKind, target: 12, kind: EnemyKind.riot, startWave: 17, reward: 850),
    StageDef(id: 22, title: 'HIVE CLEARING', brief: 'A clearing full of nests. Burn every one.', map: MapId.forest, goal: StoryGoal.nests, target: 4, startWave: 18, reward: 900),
    StageDef(id: 23, title: 'LAST LIGHT', brief: 'Keep the signal fire lit. Stay in the zone.', map: MapId.forest, goal: StoryGoal.hold, target: 60, startWave: 18, reward: 950),
    StageDef(id: 24, title: 'NIGHTMARE', brief: 'Something hunts in the dark between the trees.', map: MapId.forest, goal: StoryGoal.boss, boss: BossType.nightmare, startWave: 20, reward: 1500),
    // ---- Chapter 5: THE VOID
    StageDef(id: 25, title: 'GROUND ZERO', brief: 'Back where it began. Clear the compound for good.', map: MapId.compound, goal: StoryGoal.kills, target: 200, startWave: 21, reward: 1000),
    StageDef(id: 26, title: 'CONVOY', brief: 'Lead the last survivors out of the city.', map: MapId.street, goal: StoryGoal.escort, target: 4, startWave: 22, reward: 1100),
    StageDef(id: 27, title: 'WARD 13', brief: 'The source of the plague is here. Burn the nests.', map: MapId.hospital, goal: StoryGoal.nests, target: 5, startWave: 23, reward: 1100),
    StageDef(id: 28, title: 'THE LONG NIGHT', brief: 'No rescue is coming. Survive anyway.', map: MapId.forest, goal: StoryGoal.survive, target: 180, startWave: 24, reward: 1200),
    StageDef(id: 29, title: 'NECROMANCER', brief: 'The one raising the dead walks the streets.', map: MapId.street, goal: StoryGoal.boss, boss: BossType.necromancer, startWave: 25, reward: 1800),
    StageDef(id: 30, title: 'VOID TITAN', brief: 'The end of everything. Or the end of it.', map: MapId.compound, goal: StoryGoal.boss, boss: BossType.voidTitan, startWave: 30, reward: 3000),
  ];

  static StageDef stage(int id) => stages[id - 1];
  static StageDef? next(StageDef s) => s.id < stages.length ? stages[s.id] : null;
  static List<StageDef> chapter(int i) => stages.sublist(i * stagesPerChapter, (i + 1) * stagesPerChapter);

  /// Short objective line, e.g. "KILL 15 RUNNERS".
  static String objective(StageDef s, {String Function(EnemyKind)? kindName}) => switch (s.goal) {
        StoryGoal.survive => 'SURVIVE ${_time(s.target)}',
        StoryGoal.kills => 'KILL ${s.target} INFECTED',
        StoryGoal.killKind => 'KILL ${s.target} ${kindName?.call(s.kind!) ?? s.kind!.name.toUpperCase()}',
        StoryGoal.hold => 'HOLD THE ZONE FOR ${s.target}s',
        StoryGoal.nests => 'DESTROY ${s.target} NESTS',
        StoryGoal.escort => 'ESCORT THE SURVIVOR: ${s.target} CHECKPOINTS',
        StoryGoal.boss => 'DEFEAT THE ${s.boss!.name.toUpperCase()}',
        StoryGoal.waves => 'CLEAR ${s.target} WAVES',
      };

  static String _time(int s) => s >= 60 ? '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}' : '${s}s';

  /// Stars for a clear: 1 for finishing, 2 for ending above half health,
  /// 3 for never dropping below half health.
  static int starsFor({required double endHealth, required double minHealth}) {
    if (minHealth >= starHealth) return 3;
    if (endHealth >= starHealth) return 2;
    return 1;
  }

  /// Coins for a clear given the best stars held before it.
  static int payout(StageDef s, {required int previousStars, required int stars}) {
    if (previousStars == 0) {
      return s.reward + (s.reward * starBonus * (stars - 1)).round();
    }
    final fresh = stars - previousStars;
    if (fresh > 0) return (s.reward * starBonus * fresh).round();
    return (s.reward * replayReward).round();
  }
}

/// Outcome of a cleared stage, shown on the result screen.
class StageResult {
  const StageResult({required this.stars, required this.coins, required this.firstClear, required this.newBest, this.dungeon = false});

  /// A daily dungeon win (no stars).
  final bool dungeon;
  final int stars;
  final int coins;
  final bool firstClear;
  final bool newBest;
}
