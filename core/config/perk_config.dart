import 'dart:ui';

/// Run-only upgrades offered after every cleared wave. They are lost when
/// the run ends.
enum PerkId {
  hollowPoints,
  rapidFire,
  quickHands,
  extendedMags,
  piercing,
  critical,
  sprinter,
  thickSkin,
  armorPlates,
  fieldMedic,
  vampire,
  patchUp,
  scavenger,
  demolition,
  magnet,
  lastStand,
}

/// Icon drawn on the card (mapped to a Material icon by the UI).
enum PerkGlyph { damage, fireRate, reload, magazine, pierce, crit, speed, health, armor, regen, leech, heal, coins, grenade, magnet, skull }

class PerkDef {
  const PerkDef({
    required this.id,
    required this.name,
    required this.description,
    required this.maxStacks,
    required this.color,
    required this.glyph,
    this.instant = false,
  });

  final PerkId id;
  final String name;
  final String description;

  /// How many times it can be picked in one run (0 = unlimited).
  final int maxStacks;
  final Color color;
  final PerkGlyph glyph;

  /// Applied once when picked, no lasting stat (e.g. healing).
  final bool instant;
}

class PerkConfig {
  const PerkConfig._();

  /// Cards shown per offer.
  static const int choices = 3;

  /// Seconds before a random card is picked automatically.
  static const double pickSeconds = 10;

  /// Delay after "wave complete" before the cards appear.
  static const double offerDelay = 1.1;

  // Per-stack values.
  static const double damagePerStack = 0.20;
  static const double fireRatePerStack = 0.12;
  static const double reloadPerStack = 0.15;
  static const double magazinePerStack = 0.25;
  static const double critPerStack = 0.10;
  static const double critMultiplier = 2.0;
  static const double speedPerStack = 0.08;
  static const double healthPerStack = 25;
  static const double resistancePerStack = 0.08;
  static const double regenPerStack = 1.5; // hp per second
  static const double leechPerStack = 1.5; // hp per kill
  static const double patchUpFraction = 0.4;
  static const double coinsPerStack = 0.25;
  static const double grenadeRadiusPerStack = 0.15;
  static const double magnetPerStack = 0.6;
  static const double lastStandThreshold = 0.3;
  static const double lastStandBonus = 0.4;

  static const _steel = Color(0xFFB9B2A0);
  static const _red = Color(0xFFB8322A);
  static const _green = Color(0xFF8FA04A);
  static const _amber = Color(0xFFD9A441);

  static const List<PerkDef> defs = [
    PerkDef(id: PerkId.hollowPoints, name: 'HOLLOW POINTS', description: '+20% weapon damage', maxStacks: 5, color: _red, glyph: PerkGlyph.damage),
    PerkDef(id: PerkId.rapidFire, name: 'RAPID FIRE', description: '+12% fire rate', maxStacks: 5, color: _amber, glyph: PerkGlyph.fireRate),
    PerkDef(id: PerkId.quickHands, name: 'QUICK HANDS', description: '15% faster reload', maxStacks: 4, color: _steel, glyph: PerkGlyph.reload),
    PerkDef(id: PerkId.extendedMags, name: 'EXTENDED MAGS', description: '+25% magazine size', maxStacks: 3, color: _steel, glyph: PerkGlyph.magazine),
    PerkDef(id: PerkId.piercing, name: 'PIERCING ROUNDS', description: 'Bullets pass through +1 enemy', maxStacks: 3, color: _amber, glyph: PerkGlyph.pierce),
    PerkDef(id: PerkId.critical, name: 'DEAD EYE', description: '+10% chance to deal double damage', maxStacks: 4, color: _red, glyph: PerkGlyph.crit),
    PerkDef(id: PerkId.sprinter, name: 'SPRINTER', description: '+8% movement speed', maxStacks: 4, color: _green, glyph: PerkGlyph.speed),
    PerkDef(id: PerkId.thickSkin, name: 'THICK SKIN', description: '+25 max health and heal 25', maxStacks: 5, color: _green, glyph: PerkGlyph.health),
    PerkDef(id: PerkId.armorPlates, name: 'ARMOR PLATES', description: 'Take 8% less damage', maxStacks: 4, color: _steel, glyph: PerkGlyph.armor),
    PerkDef(id: PerkId.fieldMedic, name: 'FIELD MEDIC', description: 'Regenerate 1.5 health per second', maxStacks: 3, color: _green, glyph: PerkGlyph.regen),
    PerkDef(id: PerkId.vampire, name: 'BLOODTHIRST', description: 'Heal 1.5 health per kill', maxStacks: 3, color: _red, glyph: PerkGlyph.leech),
    PerkDef(id: PerkId.patchUp, name: 'PATCH UP', description: 'Restore 40% health right now', maxStacks: 0, color: _green, glyph: PerkGlyph.heal, instant: true),
    PerkDef(id: PerkId.scavenger, name: 'SCAVENGER', description: '+25% coins from everything', maxStacks: 4, color: _amber, glyph: PerkGlyph.coins),
    PerkDef(id: PerkId.demolition, name: 'DEMOLITION', description: '+1 grenade every wave, +15% blast radius', maxStacks: 3, color: _amber, glyph: PerkGlyph.grenade),
    PerkDef(id: PerkId.magnet, name: 'LONG REACH', description: 'Collect drops from +60% further away', maxStacks: 3, color: _steel, glyph: PerkGlyph.magnet),
    PerkDef(id: PerkId.lastStand, name: 'LAST STAND', description: '+40% damage while under 30% health', maxStacks: 1, color: _red, glyph: PerkGlyph.skull),
  ];

  static PerkDef of(PerkId id) => defs.firstWhere((d) => d.id == id);
}
