import 'dart:math' as math;

import 'dart:ui';

import '../../models/weapon_model.dart';

/// Weapon balancing values and upgrade curves.
class WeaponConfig {
  const WeaponConfig._();

  static const int maxUpgradeLevel = 5;

  /// Ordered from weakest to strongest; prices and upgrade costs rise in the
  /// same order (rough single-target DPS: 75, 92, 113, 152, 170+burn, 180,
  /// 190, plus piercing on the later guns).
  static const Map<WeaponId, WeaponDef> defs = {
    WeaponId.pistol: WeaponDef(
      id: WeaponId.pistol,
      name: 'PISTOL',
      role: 'Reliable sidearm',
      description: 'Accurate single shots, quick reload. Never lets you down.',
      price: 0,
      damage: 25,
      magazine: 12,
      reloadTime: 1.2,
      fireRate: 3,
      range: 350,
      projectileSpeed: 900,
      spreadDegrees: 1.5,
      color: Color(0xFFE6D39C),
      gunLength: 14,
      gunWidth: 5,
      upgradeBaseCost: 90,
    ),
    WeaponId.shotgun: WeaponDef(
      id: WeaponId.shotgun,
      name: 'SHOTGUN',
      role: 'Close-range devastation',
      description: '7 pellets in a wide cone. Brutal up close, weak at range.',
      price: 900,
      damage: 12,
      pellets: 7,
      spreadDegrees: 26,
      minFalloff: 0.4,
      magazine: 6,
      reloadTime: 2.0,
      fireRate: 1.1,
      range: 220,
      projectileSpeed: 800,
      color: Color(0xFFE0A35A),
      projectileLength: 9,
      gunLength: 20,
      gunWidth: 7,
      shake: 0.12,
      knockback: 70,
      upgradeBaseCost: 130,
    ),
    WeaponId.crossbow: WeaponDef(
      id: WeaponId.crossbow,
      name: 'CROSSBOW',
      role: 'Silent and crippling',
      description: 'Bolts pierce and slow the infected. From DAMAGE level 3 they explode.',
      price: 1800,
      style: GunStyle.crossbow,
      damage: 75,
      magazine: 6,
      reloadTime: 1.7,
      fireRate: 1.5,
      range: 480,
      projectileSpeed: 1000,
      spreadDegrees: 0.8,
      pierce: 2,
      slowFactor: 0.4,
      slowSeconds: 1.8,
      knockback: 90,
      explosiveFromDamageLevel: 3,
      explosiveRadius: 70,
      color: Color(0xFF9FB36A),
      projectileLength: 22,
      projectileWidth: 2.5,
      gunLength: 20,
      gunWidth: 6,
      upgradeBaseCost: 170,
    ),
    WeaponId.rifle: WeaponDef(
      id: WeaponId.rifle,
      name: 'RIFLE',
      role: 'Sustained automatic fire',
      description: 'High fire rate, long range, large magazine.',
      price: 3000,
      damage: 19,
      magazine: 30,
      reloadTime: 1.8,
      fireRate: 8,
      range: 450,
      projectileSpeed: 1150,
      spreadDegrees: 4,
      color: Color(0xFFEFC26E),
      projectileLength: 18,
      projectileWidth: 2.5,
      gunLength: 24,
      gunWidth: 6,
      shake: 0.02,
      upgradeBaseCost: 210,
    ),
    WeaponId.flamethrower: WeaponDef(
      id: WeaponId.flamethrower,
      name: 'FLAMETHROWER',
      role: 'Crowd burner',
      description: 'Short-range stream of fire. Everything it touches keeps burning.',
      price: 4500,
      kind: WeaponKind.flame,
      style: GunStyle.flamethrower,
      damage: 8.5,
      magazine: 100,
      reloadTime: 2.4,
      fireRate: 16,
      range: 200,
      projectileSpeed: 430,
      spreadDegrees: 14,
      pierce: 3,
      burnDps: 12,
      burnSeconds: 2.5,
      knockback: 0,
      color: Color(0xFFE8862E),
      projectileLength: 10,
      projectileWidth: 9,
      gunLength: 22,
      gunWidth: 8,
      upgradeBaseCost: 250,
    ),
    WeaponId.sniper: WeaponDef(
      id: WeaponId.sniper,
      name: 'SNIPER',
      role: 'One shot, one line',
      description: 'Huge damage that punches through a whole row. Slow to fire.',
      price: 6500,
      style: GunStyle.sniper,
      damage: 200,
      magazine: 5,
      reloadTime: 2.6,
      fireRate: 0.9,
      range: 720,
      projectileSpeed: 2300,
      spreadDegrees: 0.2,
      pierce: 4,
      knockback: 160,
      color: Color(0xFFD8E0E6),
      projectileLength: 46,
      projectileWidth: 3.5,
      gunLength: 30,
      gunWidth: 5,
      shake: 0.14,
      upgradeBaseCost: 290,
    ),
    WeaponId.pulseLaser: WeaponDef(
      id: WeaponId.pulseLaser,
      name: 'PULSE LASER',
      role: 'Advanced energy weapon',
      description: 'Rapid piercing energy pulses that tear through lines of infected.',
      price: 9000,
      damage: 76,
      magazine: 12,
      reloadTime: 2.3,
      fireRate: 2.5,
      range: 520,
      projectileSpeed: 1400,
      spreadDegrees: 0.5,
      pierce: 4,
      color: Color(0xFFE0583C),
      projectileLength: 34,
      projectileWidth: 5,
      gunLength: 22,
      gunWidth: 8,
      shake: 0.06,
      upgradeBaseCost: 330,
    ),
  };

  /// The four weapons of the original design (per-weapon achievements).
  static const List<WeaponId> classic = [WeaponId.pistol, WeaponId.shotgun, WeaponId.rifle, WeaponId.pulseLaser];

  /// Per-level bonuses (cumulative per level).
  static const double damagePerLevel = 0.15; // +15% damage per level
  static const double magazinePerLevel = 0.20; // +20% capacity per level
  static const double reloadPerLevel = 0.10; // -10% reload time per level
  static const double fireRatePerLevel = 0.10; // +10% fire rate per level
  static const double rangePerLevel = 0.08; // +8% range per level

  /// Price multipliers for levels 1..5.
  static const List<double> costCurve = [1, 1.9, 3.2, 5.0, 7.6];

  static int upgradeCost(WeaponId id, UpgradeStat stat, int currentLevel) {
    if (currentLevel >= maxUpgradeLevel) return 0;
    final base = defs[id]!.upgradeBaseCost;
    // Damage & fire rate are the most impactful, so they cost a bit more.
    final statMul = switch (stat) {
      UpgradeStat.damage => 1.25,
      UpgradeStat.fireRate => 1.2,
      UpgradeStat.magazine => 0.85,
      UpgradeStat.reloadSpeed => 0.9,
      UpgradeStat.range => 0.8,
    };
    return (base * statMul * costCurve[currentLevel] / 10).round() * 10;
  }

  static WeaponStats statsFor(WeaponId id, Map<UpgradeStat, int> levels) {
    final d = defs[id]!;
    int lv(UpgradeStat s) => math.min(maxUpgradeLevel, levels[s] ?? 0);
    return WeaponStats(
      def: d,
      damage: d.damage * (1 + damagePerLevel * lv(UpgradeStat.damage)),
      magazine: (d.magazine * (1 + magazinePerLevel * lv(UpgradeStat.magazine))).round(),
      reloadTime: d.reloadTime * (1 - reloadPerLevel * lv(UpgradeStat.reloadSpeed)),
      fireRate: d.fireRate * (1 + fireRatePerLevel * lv(UpgradeStat.fireRate)),
      range: d.range * (1 + rangePerLevel * lv(UpgradeStat.range)),
      explosiveRadius: d.explosiveFromDamageLevel > 0 && lv(UpgradeStat.damage) >= d.explosiveFromDamageLevel
          ? d.explosiveRadius
          : 0,
    );
  }

  /// Human-readable value of a stat at a level, for the shop.
  static String describe(WeaponId id, UpgradeStat stat, int level) {
    final s = statsFor(id, {stat: level});
    return switch (stat) {
      UpgradeStat.damage => s.def.pellets > 1
          ? '${s.damage.toStringAsFixed(1)} x${s.def.pellets}'
          : s.damage.toStringAsFixed(1),
      UpgradeStat.magazine => '${s.magazine}',
      UpgradeStat.reloadSpeed => '${s.reloadTime.toStringAsFixed(2)}s',
      UpgradeStat.fireRate => '${s.fireRate.toStringAsFixed(1)}/s',
      UpgradeStat.range => s.range.toStringAsFixed(0),
    };
  }
}
