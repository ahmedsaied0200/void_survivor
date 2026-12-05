import 'dart:ui';

/// Special rounds loaded into every gun for a run until they run out.
enum AmmoType { incendiary, armorPiercing, explosive, cryo }

class AmmoDef {
  const AmmoDef({
    required this.type,
    required this.name,
    required this.description,
    required this.packPrice,
    required this.color,
  });

  final AmmoType type;
  final String name;
  final String description;

  /// Coins for one pack of [AmmoConfig.packSize] rounds.
  final int packPrice;
  final Color color;
}

class AmmoConfig {
  const AmmoConfig._();

  /// Rounds per pack; one round is used per trigger pull (a shotgun blast
  /// counts as one).
  static const int packSize = 100;

  /// Most rounds of one type the player can stock.
  static const int maxStock = 600;

  // Incendiary: sets targets on fire (burn dps = share of bullet damage).
  static const double burnShare = 0.4;
  static const double burnSeconds = 2.5;

  // Armor-piercing: passes through more bodies, hits harder.
  static const int extraPierce = 3;
  static const double piercingDamage = 1.2;

  // Explosive: small blast on impact.
  static const double blastRadius = 46;
  static const double blastDamage = 0.5;

  // Cryo: slows hard.
  static const double slowFactor = 0.5;
  static const double slowSeconds = 1.6;

  static const List<AmmoDef> defs = [
    AmmoDef(
      type: AmmoType.incendiary,
      name: 'INCENDIARY',
      description: 'Rounds set the infected on fire. Great against crowds.',
      packPrice: 350,
      color: Color(0xFFE8862E),
    ),
    AmmoDef(
      type: AmmoType.armorPiercing,
      name: 'ARMOR-PIERCING',
      description: 'Punch through 3 extra bodies and hit 20% harder.',
      packPrice: 400,
      color: Color(0xFFB8C4CC),
    ),
    AmmoDef(
      type: AmmoType.explosive,
      name: 'EXPLOSIVE',
      description: 'Every hit bursts in a small blast that hurts everything around.',
      packPrice: 550,
      color: Color(0xFFD9C441),
    ),
    AmmoDef(
      type: AmmoType.cryo,
      name: 'CRYO',
      description: 'Freezing rounds slow the infected to half speed.',
      packPrice: 300,
      color: Color(0xFF7FC8E8),
    ),
  ];

  static AmmoDef of(AmmoType t) => defs[t.index];
}
