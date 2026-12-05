/// Global, non-entity gameplay configuration.
///
/// Every balancing value lives in `core/config/*`. Gameplay code reads from
/// these classes instead of hardcoding numbers.
library;

class WorldConfig {
  const WorldConfig._();

  /// Arena size in world units (every map). Zombies spawn just off screen
  /// around the player, so a bigger arena never delays them.
  static const double baseWidth = 5600;
  static const double baseHeight = 3600;

  /// The escort mode plays on an even larger arena.
  static const double largeScale = 1.3;

  /// Arena size the original layouts (cover counts, floor detail) were
  /// tuned for; densities scale from this.
  static const double referenceWidth = 2800;
  static const double referenceHeight = 1800;

  /// Size of the current run's arena. Set once per run by
  /// [configure] before anything reads it.
  static double width = baseWidth;
  static double height = baseHeight;

  /// Area relative to the standard arena (scales cover and hazards).
  static double get areaScale => width * height / (referenceWidth * referenceHeight);

  static void configure({required bool large}) {
    width = large ? baseWidth * largeScale : baseWidth;
    height = large ? baseHeight * largeScale : baseHeight;
  }

  /// Perimeter wall + sandbags; nothing walks inside this margin.
  static const double wallInset = 52;

  /// Height of the visible area in world units. The visible width adapts to
  /// the device aspect ratio, so wide phones simply see more horizontally.
  static const double visibleHeight = 430;

  /// Size of one background grid tile.
  static const double gridCell = 80;

  /// Cell size of the spatial hash used for enemy queries.
  static const double spatialCell = 128;
}

class CameraConfig {
  const CameraConfig._();

  /// Exponential follow smoothing (higher = snappier).
  static const double followSharpness = 7.5;

  /// Shake decay per second.
  static const double shakeDecay = 5.0;
  static const double maxShake = 18.0;
}

class PlayerConfig {
  const PlayerConfig._();

  static const double radius = 18;
  static const double baseMaxHealth = 100;
  static const double baseSpeed = 210;

  /// Fraction of incoming damage removed (0 = none, 0.5 = half).
  static const double baseDamageResistance = 0.0;

  /// Invulnerability window after taking a hit, prevents damage stacking
  /// from a crowd hitting in the same frame.
  static const double hitInvulnerability = 0.25;

  /// How fast the movement vector approaches the joystick target
  /// (smooth directional transitions).
  static const double acceleration = 14.0;

  /// Body rotation speed toward aim/move direction (radians/sec).
  static const double turnSpeed = 14.0;

  static const int startingGrenades = 3;
}

class TimingConfig {
  const TimingConfig._();

  /// Seconds between wave end and next wave start.
  static const double waveTransition = 3.0;

  /// Seconds the death animation plays before the game over screen.
  static const double deathSequence = 1.6;

  /// Clamp for frame delta, prevents tunnelling after app resume.
  static const double maxFrameDt = 1 / 20;
}
