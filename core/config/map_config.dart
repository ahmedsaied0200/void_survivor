import 'dart:ui';

/// Battlegrounds. Each one has its own floor, cover layout and a twist.
enum MapId { compound, street, hospital, forest }

enum ObstacleKind { car, truck, barrier, crate, barrel, tree, rock, log, bed, pillar, wall }

class MapDef {
  const MapDef({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.unlockWave,
    required this.floorDark,
    required this.floorLight,
    required this.accent,
    required this.obstacles,
    this.fog = 0,
    this.toxicPools = 0,
    this.vignette = 1,
  });

  final MapId id;
  final String name;
  final String tagline;
  final String description;

  /// Best survival wave needed to unlock (0 = always available).
  final int unlockWave;
  final Color floorDark;
  final Color floorLight;
  final Color accent;

  /// How many of each obstacle to scatter.
  final Map<ObstacleKind, int> obstacles;

  /// 0..1 strength of the drifting fog layer (forest).
  final double fog;

  /// Permanent toxic puddles (hospital).
  final int toxicPools;

  /// Multiplier on the HUD edge darkening (hospital is darker).
  final double vignette;
}

class MapConfig {
  const MapConfig._();

  static const Map<MapId, MapDef> defs = {
    MapId.compound: MapDef(
      id: MapId.compound,
      name: 'THE COMPOUND',
      tagline: 'Fortified yard',
      description: 'Open concrete with scattered cover. A fair fight.',
      unlockWave: 0,
      floorDark: Color(0xFF4A4843),
      floorLight: Color(0xFF6A675F),
      accent: Color(0xFFC9BE9F),
      obstacles: {
        ObstacleKind.barrier: 8,
        ObstacleKind.crate: 8,
        ObstacleKind.barrel: 8,
        ObstacleKind.truck: 2,
      },
    ),
    MapId.street: MapDef(
      id: MapId.street,
      name: 'DEAD STREET',
      tagline: 'Abandoned avenue',
      description: 'Burnt-out cars and plenty of fuel barrels. Explosive.',
      unlockWave: 5,
      floorDark: Color(0xFF34353A),
      floorLight: Color(0xFF4A4C52),
      accent: Color(0xFFD9A441),
      obstacles: {
        ObstacleKind.car: 11,
        ObstacleKind.truck: 2,
        ObstacleKind.barrier: 6,
        ObstacleKind.barrel: 16,
        ObstacleKind.crate: 3,
      },
    ),
    MapId.hospital: MapDef(
      id: MapId.hospital,
      name: 'WARD 13',
      tagline: 'Quarantine hospital',
      description: 'Tight corridors, dim light and toxic spills on the floor.',
      unlockWave: 10,
      floorDark: Color(0xFF55605C),
      floorLight: Color(0xFF7E8A84),
      accent: Color(0xFF9BAA3C),
      obstacles: {
        ObstacleKind.wall: 10,
        ObstacleKind.bed: 12,
        ObstacleKind.pillar: 8,
        ObstacleKind.crate: 4,
        ObstacleKind.barrel: 5,
      },
      toxicPools: 9,
      vignette: 1.45,
    ),
    MapId.forest: MapDef(
      id: MapId.forest,
      name: 'BLACKWOOD',
      tagline: 'Fog-bound forest',
      description: 'Trees and rocks to hide behind. Fog hides what is coming.',
      unlockWave: 15,
      floorDark: Color(0xFF2E3524),
      floorLight: Color(0xFF465034),
      accent: Color(0xFF8FA04A),
      obstacles: {
        ObstacleKind.tree: 30,
        ObstacleKind.rock: 12,
        ObstacleKind.log: 6,
        ObstacleKind.barrel: 3,
      },
      fog: 0.75,
    ),
  };

  static MapDef of(MapId id) => defs[id]!;

  // ---- Obstacles.
  static const double barrelHealth = 30;
  static const double barrelRadius = 120;
  static const double barrelDamage = 170;
  static const double barrelPlayerDamage = 28;
  static const double barrelFuse = 0.16;

  /// Nothing is placed this close to the player's starting point.
  static const double spawnClearRadius = 230;

  /// Minimum gap between obstacles so the infected can always get through.
  static const double minGap = 64;

  // ---- Toxic pools (hospital).
  static const double poolRadius = 62;
  static const double poolDps = 9;
}
