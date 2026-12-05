import 'dart:ui';

import '../../models/boss_model.dart';
import '../theme/palette.dart';

/// Boss balancing data (GDD part 6). Attack-specific timings live with each
/// boss's attack table in [BossTuning].
class BossConfig {
  const BossConfig._();

  static const List<BossType> order = [
    BossType.abomination,
    BossType.plagueQueen,
    BossType.colossus,
    BossType.nightmare,
    BossType.necromancer,
    BossType.voidTitan,
  ];

  static const Map<BossType, BossDef> defs = {
    BossType.abomination: BossDef(
      type: BossType.abomination,
      name: 'THE ABOMINATION',
      title: 'Massive biological mutation',
      health: 5000,
      contactDamage: 30,
      speed: 45,
      coins: 250,
      xp: 250,
      radius: 54,
      color: Color(0xFF8A5A6A),
      accent: Color(0xFFB5463F),
      phaseThresholds: [0.70, 0.35],
    ),
    BossType.plagueQueen: BossDef(
      type: BossType.plagueQueen,
      name: 'THE PLAGUE QUEEN',
      title: 'Mother of the infection',
      health: 7000,
      contactDamage: 22,
      speed: 65,
      coins: 350,
      xp: 350,
      radius: 46,
      color: Color(0xFF4E7A3A),
      accent: Palette.toxin,
      phaseThresholds: [0.66, 0.33],
    ),
    BossType.colossus: BossDef(
      type: BossType.colossus,
      name: 'THE COLOSSUS',
      title: 'Armored mutation',
      health: 12000,
      contactDamage: 40,
      speed: 35,
      coins: 500,
      xp: 500,
      radius: 62,
      color: Color(0xFF5A6478),
      accent: Palette.amber,
      phaseThresholds: [0.66, 0.33],
    ),
    BossType.nightmare: BossDef(
      type: BossType.nightmare,
      name: 'THE NIGHTMARE',
      title: 'Shadow of the void',
      health: 9000,
      contactDamage: 35,
      speed: 115,
      coins: 650,
      xp: 650,
      radius: 34,
      color: Color(0xFF241E36),
      accent: Palette.blood,
      phaseThresholds: [0.66, 0.33],
    ),
    BossType.necromancer: BossDef(
      type: BossType.necromancer,
      name: 'THE NECROMANCER',
      title: 'Commander of the infected',
      health: 14000,
      contactDamage: 25,
      speed: 55,
      coins: 850,
      xp: 850,
      radius: 42,
      color: Color(0xFF2E3A5A),
      accent: Color(0xFF8FB4BE),
      phaseThresholds: [0.66, 0.33],
    ),
    BossType.voidTitan: BossDef(
      type: BossType.voidTitan,
      name: 'THE VOID TITAN',
      title: 'The final mutation',
      health: 25000,
      contactDamage: 45,
      speed: 60,
      coins: 1500,
      xp: 1500,
      radius: 70,
      color: Color(0xFF1E1436),
      accent: Color(0xFF8A6A9E),
      phaseThresholds: [0.70, 0.40, 0.15],
    ),
    BossType.paleKing: BossDef(
      type: BossType.paleKing,
      name: 'THE PALE KING',
      title: 'He watches the untouched',
      health: 16000,
      contactDamage: 38,
      speed: 85,
      coins: 2500,
      xp: 2500,
      radius: 38,
      color: Color(0xFFD8D4C8),
      accent: Color(0xFFE8D27A),
      phaseThresholds: [0.66, 0.33],
    ),
  };

  static BossDef of(BossType t) => defs[t]!;

  /// Boss for a given boss wave (5, 10, ... cycles after 30).
  static BossType forWave(int wave) => order[((wave ~/ 5) - 1) % order.length];
}

/// The secret boss: appears for players who stay untouched long enough.
class SecretBossConfig {
  const SecretBossConfig._();

  /// Kills in a row without taking any damage.
  static const int untouchedKills = 60;
  static const int fromWave = 8;
}

/// Attack timing knobs per boss. Cooldowns get multiplied by the difficulty
/// cycle multiplier and per-phase multipliers inside each boss.
class BossTuning {
  const BossTuning._();

  // Abomination
  static const double smashRadius = 120;
  static const double smashWindup = 0.9;
  static const double smashRecovery = 1.3;
  static const double smashDamage = 1.4; // x contact damage
  static const double doubleSmashSecondRadius = 175;
  static const double rageChargeSpeed = 520;
  static const double rageChargeWindup = 0.8;
  static const double rageChargeDuration = 1.2;

  // Plague Queen
  static const int acidRainDrops = 5;
  static const double acidDropRadius = 70;
  static const double acidWindup = 1.1;
  static const double plagueBurstRadius = 190;
  static const int queenSpawnCount = 4;
  static const int queenMaxSummons = 8;

  // Colossus
  static const double quakeRadius = 230;
  static const double quakeWindup = 1.2;
  static const double armorRushSpeed = 480;
  static const double armorShieldDuration = 4.5;
  static const double armorShieldReduction = 0.75; // 75% damage reduced

  // Nightmare
  static const double shadowDashWindup = 0.45;
  static const int multiDashCount = 3;
  static const double multiDashSpeed = 900;
  static const double vulnerabilityWindow = 1.1;
  static const double vulnerableDamageBonus = 1.5;
  static const int cloneCount = 3;
  static const double cloneDuration = 6;

  // Necromancer
  static const int armySize = 5;
  static const int necroMaxSummons = 12;
  static const double lifeDrainRange = 330;
  static const double lifeDrainDps = 18;
  static const double lifeDrainDuration = 3.5;
  static const int resurrectMax = 5;
  static const double corruptedZoneRadius = 80;

  // Void Titan
  static const double voidRingSpeed = 260;
  static const double voidRingMaxRadius = 520;
  static const int voidProjectileCount = 7;
  static const double voidProjectileSpeed = 260;
  static const double beamWindup = 1.3;
  static const double beamDuration = 1.2;
  static const double beamWidth = 46;
  static const double beamDps = 70;
  static const double voidExplosionRadius = 330;
  static const double voidExplosionWindup = 1.8;
  static const double coreExposedMultiplier = 1.6;
  static const int titanMaxSummons = 6;
}
