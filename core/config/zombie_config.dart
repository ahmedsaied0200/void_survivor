/// Tuning for the special mechanics of the newer infected kinds.
class ZombieConfig {
  const ZombieConfig._();

  // Reviver: falls at its first death, gets back up enraged.
  static const double reviveDelay = 2.5;
  static const double reviveHealth = 0.55;
  static const double revivedSpeed = 1.7;
  static const double revivedDamage = 1.2;

  // Burrower: travels underground, bursts out next to the player.
  static const double tunnelSpeed = 2.3;
  static const double emergeRange = 95;
}
