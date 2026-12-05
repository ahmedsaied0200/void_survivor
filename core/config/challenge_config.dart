import '../../models/challenge_model.dart';
import '../../models/enemy_model.dart';
import '../../models/weapon_model.dart';
import 'boss_config.dart';
import 'enemy_config.dart';
import 'weapon_config.dart';

/// Daily challenge tuning.
class ChallengeConfig {
  const ChallengeConfig._();

  static const int perDay = 3;

  /// Target ranges & rewards scale gently with the player's best wave so
  /// challenges stay achievable for new players and meaningful later.
  static double scale(int highestWave) => 1 + (highestWave / 20).clamp(0, 2.5);

  static ChallengeCategory categoryOf(ChallengeType t) => switch (t) {
        ChallengeType.killAny || ChallengeType.killKind || ChallengeType.killHybrids => ChallengeCategory.combat,
        ChallengeType.surviveWaves || ChallengeType.reachWave => ChallengeCategory.survival,
        ChallengeType.killWithWeapon => ChallengeCategory.weapon,
        ChallengeType.defeatBoss => ChallengeCategory.boss,
        ChallengeType.useGrenades || ChallengeType.dealDamage || ChallengeType.grenadeMultiKill =>
          ChallengeCategory.special,
      };

  static String describe(ChallengeInstance c) => switch (c.type) {
        ChallengeType.killAny => 'Kill ${c.target} zombies',
        ChallengeType.killKind => 'Kill ${c.target} ${_plural(EnemyConfig.of(c.enemy!).name)}',
        ChallengeType.killHybrids => 'Kill ${c.target} hybrid enemies',
        ChallengeType.defeatBoss => c.boss == null
            ? 'Defeat ${c.target} boss${c.target == 1 ? '' : 'es'}'
            : 'Defeat ${_title(BossConfig.of(c.boss!).name)}',
        ChallengeType.surviveWaves => 'Clear ${c.target} waves',
        ChallengeType.useGrenades => 'Use ${c.target} grenades',
        ChallengeType.killWithWeapon => 'Kill ${c.target} enemies with the ${_title(WeaponConfig.defs[c.weapon!]!.name)}',
        ChallengeType.reachWave => 'Reach Wave ${c.target} in one run',
        ChallengeType.dealDamage => 'Deal ${c.target} damage',
        ChallengeType.grenadeMultiKill => 'Kill ${c.target} enemies with a single grenade',
      };

  /// Basic kinds that can appear in "kill N of kind" challenges, with the
  /// base target count.
  static const Map<EnemyKind, int> kindTargets = {
    EnemyKind.walker: 50,
    EnemyKind.runner: 25,
    EnemyKind.exploder: 12,
    EnemyKind.brute: 10,
    EnemyKind.spitter: 12,
    EnemyKind.stalker: 10,
    EnemyKind.necromorph: 5,
  };

  static const Map<WeaponId, int> weaponTargets = {
    WeaponId.pistol: 40,
    WeaponId.shotgun: 35,
    WeaponId.rifle: 50,
    WeaponId.pulseLaser: 40,
    WeaponId.flamethrower: 45,
    WeaponId.sniper: 25,
    WeaponId.crossbow: 30,

  };

  static String _title(String s) => s
      .toLowerCase()
      .split(' ')
      .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
      .join(' ');

  static String _plural(String s) {
    final t = _title(s);
    return t.endsWith('s') ? t : '${t}s';
  }
}
