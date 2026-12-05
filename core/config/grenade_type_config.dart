import 'dart:ui';

/// What a thrown grenade does. The player picks one type to carry; the
/// count and the blast upgrades apply to every type.
enum GrenadeType { frag, molotov, flash, sticky, cluster }

class GrenadeTypeDef {
  const GrenadeTypeDef({
    required this.type,
    required this.name,
    required this.description,
    required this.price,
    required this.color,
  });

  final GrenadeType type;
  final String name;
  final String description;
  final int price;
  final Color color;
}

class GrenadeTypeConfig {
  const GrenadeTypeConfig._();

  static const Map<GrenadeType, GrenadeTypeDef> defs = {
    GrenadeType.frag: GrenadeTypeDef(
      type: GrenadeType.frag,
      name: 'FRAG',
      description: 'The classic. One big blast.',
      price: 0,
      color: Color(0xFFC57B2E),
    ),
    GrenadeType.molotov: GrenadeTypeDef(
      type: GrenadeType.molotov,
      name: 'MOLOTOV',
      description: 'Leaves a pool of fire that burns anything walking through it.',
      price: 1200,
      color: Color(0xFFE8762A),
    ),
    GrenadeType.flash: GrenadeTypeDef(
      type: GrenadeType.flash,
      name: 'FLASHBANG',
      description: 'Barely hurts, but freezes every infected in a wide area.',
      price: 1600,
      color: Color(0xFFE4E8EC),
    ),
    GrenadeType.sticky: GrenadeTypeDef(
      type: GrenadeType.sticky,
      name: 'STICKY BOMB',
      description: 'Sticks to the infected it hits and blows up harder.',
      price: 2000,
      color: Color(0xFF8FC060),
    ),
    GrenadeType.cluster: GrenadeTypeDef(
      type: GrenadeType.cluster,
      name: 'CLUSTER',
      description: 'Bursts into five bomblets that scatter and explode.',
      price: 2800,
      color: Color(0xFFB8322A),
    ),
  };

  static GrenadeTypeDef of(GrenadeType t) => defs[t]!;

  // Tuning (multipliers of the upgraded frag damage / radius).
  static const double molotovImpact = 0.35;
  static const double molotovRadius = 0.85;
  static const double molotovDps = 0.2; // of grenade damage, per second
  static const double molotovSeconds = 5;
  static const double flashImpact = 0.15;
  static const double flashRadius = 1.4;
  static const double flashStun = 2.5;
  static const double stickyDamage = 1.35;
  static const double stickyRadius = 0.8;
  static const double stickyFuse = 1.0;
  static const double clusterImpact = 0.55;
  static const double clusterRadius = 0.8;
  static const int bomblets = 5;
  static const double bombletDamage = 0.35;
  static const double bombletRadius = 0.5;
}
