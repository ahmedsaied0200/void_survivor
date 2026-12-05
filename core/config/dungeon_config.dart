import 'dart:math' as math;

import 'map_config.dart';
import 'mode_config.dart';
import 'story_config.dart';

/// Today's daily dungeon: a map, rule changes and a wave target, the same
/// for everyone on a given day.
class DungeonDef {
  const DungeonDef({required this.day, required this.map, required this.rules, required this.startWave, required this.stage});

  /// Day number (see `dayNumber`).
  final int day;
  final MapId map;
  final List<Mutator> rules;
  final int startWave;

  /// Objective in story form (clear N waves) so the story system runs it.
  final StageDef stage;
}

class DungeonConfig {
  const DungeonConfig._();

  static const int triesPerDay = 3;
  static const int wavesToClear = 5;
  static const int rewardCoins = 900;
  static const int ruleCount = 2;

  /// Best survival wave needed before the dungeon opens.
  static const int unlockWave = 6;

  /// Rules a dungeon can roll (harsher than the weekly pool).
  static const List<Mutator> rulePool = Mutator.values;

  static DungeonDef forDay(int day) {
    final rnd = math.Random(day * 104729 + 7);
    final map = MapId.values[rnd.nextInt(MapId.values.length)];
    final rules = (List.of(rulePool)..shuffle(rnd)).take(ruleCount).toList();
    final startWave = 5 + rnd.nextInt(6);
    return DungeonDef(
      day: day,
      map: map,
      rules: rules,
      startWave: startWave,
      stage: StageDef(
        id: 0,
        title: 'DAILY DUNGEON',
        brief: 'New ground and new rules every 24 hours.',
        map: map,
        goal: StoryGoal.waves,
        target: wavesToClear,
        startWave: startWave,
        reward: rewardCoins,
      ),
    );
  }
}
