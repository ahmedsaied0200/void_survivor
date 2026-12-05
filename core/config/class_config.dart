import 'dart:ui';

/// Playable classes. Each one changes a few run stats with passives that
/// work on their own; the soldier is the free, balanced default.
enum PlayerClass { soldier, medic, scout, demolitionist, engineer }

class ClassDef {
  const ClassDef({
    required this.id,
    required this.name,
    required this.tagline,
    required this.traits,
    required this.price,
    required this.color,
    this.healthMul = 1,
    this.speedMul = 1,
    this.damageMul = 1,
    this.regen = 0,
    this.medkitMul = 1,
    this.rangeMul = 1,
    this.lightMul = 1,
    this.grenadesPerWave = 0,
    this.grenadeDamageMul = 1,
    this.blastTakenMul = 1,
    this.barrelImmune = false,
    this.turret = false,
  });

  final PlayerClass id;
  final String name;
  final String tagline;

  /// Short lines for the class card (+ good, - bad).
  final List<String> traits;
  final int price;

  /// Armband colour.
  final Color color;

  final double healthMul;
  final double speedMul;
  final double damageMul;

  /// Health per second (stops in modes without healing).
  final double regen;
  final double medkitMul;
  final double rangeMul;

  /// Size of the light pool during blackouts.
  final double lightMul;
  final int grenadesPerWave;
  final double grenadeDamageMul;

  /// Damage taken from explosions.
  final double blastTakenMul;
  final bool barrelImmune;

  /// Deploys an auto-turret by itself.
  final bool turret;
}

class ClassConfig {
  const ClassConfig._();

  /// The free default class.
  static const ClassDef soldier = ClassDef(
    id: PlayerClass.soldier,
    name: 'SOLDIER',
    tagline: 'Balanced. No weak spots.',
    traits: ['+ Standard health and speed', '+ Full damage'],
    price: 0,
    color: Color(0xFF6E7F4A),
  );

  static const List<ClassDef> defs = [
    soldier,
    ClassDef(
      id: PlayerClass.medic,
      name: 'MEDIC',
      tagline: 'Patches up on the move.',
      traits: ['+ Regenerates 1.5 HP/s', '+ Medkits heal 60% more', '- 10% less damage'],
      price: 3000,
      color: Color(0xFFE8E4DA),
      regen: 1.5,
      medkitMul: 1.6,
      damageMul: 0.9,
    ),
    ClassDef(
      id: PlayerClass.scout,
      name: 'SCOUT',
      tagline: 'Fast, sharp-eyed, fragile.',
      traits: ['+ 18% faster', '+ 15% more weapon range', '+ Sees further in blackouts', '- 15% less health'],
      price: 3500,
      color: Color(0xFF3FA7C9),
      speedMul: 1.18,
      rangeMul: 1.15,
      lightMul: 1.6,
      healthMul: 0.85,
    ),
    ClassDef(
      id: PlayerClass.demolitionist,
      name: 'DEMOLITIONIST',
      tagline: 'Lives for the boom.',
      traits: ['+ 1 grenade every wave', '+ Grenades hit 35% harder', '+ Barrels never hurt you, other blasts half', '- 5% slower'],
      price: 4500,
      color: Color(0xFFE08A2E),
      grenadesPerWave: 1,
      grenadeDamageMul: 1.35,
      blastTakenMul: 0.5,
      barrelImmune: true,
      speedMul: 0.95,
    ),
    ClassDef(
      id: PlayerClass.engineer,
      name: 'ENGINEER',
      tagline: 'Lets the machines do the work.',
      traits: ['+ Drops an auto-turret every ${TurretConfig.cooldown ~/ 1}s', '+ Turret lasts ${TurretConfig.life ~/ 1}s', '- 5% less damage'],
      price: 5000,
      color: Color(0xFFD9C441),
      turret: true,
      damageMul: 0.95,
    ),
  ];

  static ClassDef of(PlayerClass c) => defs[c.index];
}

/// Engineer's auto-turret.
class TurretConfig {
  const TurretConfig._();

  static const double cooldown = 20;
  static const double life = 14;
  static const double firstDelay = 4;
  static const double range = 340;
  static const double fireInterval = 0.2;
  static const double baseDamage = 9;

  /// Extra damage per wave (fraction of base).
  static const double damagePerWave = 0.07;
  static const Color color = Color(0xFFD9C441);
}
