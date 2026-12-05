import 'dart:ui';

/// Permanent skill tree: one point per survivor level, spent on four
/// branches. Deeper skills in a branch open once enough points are in it.
enum SkillBranch { gunnery, survival, demolition, support }

enum SkillId {
  // Gunnery.
  steadyAim,
  quickHands,
  deadEye,
  hairTrigger,
  // Survival.
  toughness,
  thickSkin,
  secondWind,
  adrenaline,
  // Demolition.
  bigBoom,
  wideBlast,
  fastFuse,
  munitions,
  // Support.
  magnetism,
  luckyFind,
  packLeader,
  fieldMedic,
}

class SkillDef {
  const SkillDef({
    required this.id,
    required this.branch,
    required this.tier,
    required this.name,
    required this.perRank,
    required this.unit,
    required this.what,
  });

  final SkillId id;
  final SkillBranch branch;

  /// 0..3: position in the branch (deeper needs more branch points).
  final int tier;
  final String name;

  /// Effect added per rank (fraction, or flat for [unit] == 'hp/s').
  final double perRank;

  /// '%' or 'hp/s'.
  final String unit;

  /// e.g. 'weapon damage'.
  final String what;

  double value(int rank) => perRank * rank;

  String describe(int rank) => unit == '%' ? '+${(value(rank) * 100).round()}% $what' : '+${value(rank).toStringAsFixed(1)} $unit $what';
}

class BranchDef {
  const BranchDef(this.branch, this.name, this.color);
  final SkillBranch branch;
  final String name;
  final Color color;
}

class SkillConfig {
  const SkillConfig._();

  static const int maxRank = 5;

  /// Branch points needed for each tier.
  static const int pointsPerTier = 3;

  /// Coins to take every point back: base + per point spent.
  static const int respecBase = 300;
  static const int respecPerPoint = 40;

  static const List<BranchDef> branches = [
    BranchDef(SkillBranch.gunnery, 'GUNNERY', Color(0xFFC0342C)),
    BranchDef(SkillBranch.survival, 'SURVIVAL', Color(0xFF6E9B45)),
    BranchDef(SkillBranch.demolition, 'DEMOLITION', Color(0xFFE08A2E)),
    BranchDef(SkillBranch.support, 'SUPPORT', Color(0xFF7FC8E8)),
  ];

  static const List<SkillDef> defs = [
    SkillDef(id: SkillId.steadyAim, branch: SkillBranch.gunnery, tier: 0, name: 'STEADY AIM', perRank: 0.03, unit: '%', what: 'weapon damage'),
    SkillDef(id: SkillId.quickHands, branch: SkillBranch.gunnery, tier: 1, name: 'QUICK HANDS', perRank: 0.05, unit: '%', what: 'faster reloads'),
    SkillDef(id: SkillId.deadEye, branch: SkillBranch.gunnery, tier: 2, name: 'DEAD EYE', perRank: 0.02, unit: '%', what: 'critical hit chance'),
    SkillDef(id: SkillId.hairTrigger, branch: SkillBranch.gunnery, tier: 3, name: 'HAIR TRIGGER', perRank: 0.03, unit: '%', what: 'fire rate'),
    SkillDef(id: SkillId.toughness, branch: SkillBranch.survival, tier: 0, name: 'TOUGHNESS', perRank: 0.04, unit: '%', what: 'max health'),
    SkillDef(id: SkillId.thickSkin, branch: SkillBranch.survival, tier: 1, name: 'THICK SKIN', perRank: 0.02, unit: '%', what: 'damage resistance'),
    SkillDef(id: SkillId.secondWind, branch: SkillBranch.survival, tier: 2, name: 'SECOND WIND', perRank: 0.3, unit: 'hp/s', what: 'regeneration'),
    SkillDef(id: SkillId.adrenaline, branch: SkillBranch.survival, tier: 3, name: 'ADRENALINE', perRank: 0.03, unit: '%', what: 'move speed'),
    SkillDef(id: SkillId.bigBoom, branch: SkillBranch.demolition, tier: 0, name: 'BIG BOOM', perRank: 0.06, unit: '%', what: 'grenade damage'),
    SkillDef(id: SkillId.wideBlast, branch: SkillBranch.demolition, tier: 1, name: 'WIDE BLAST', perRank: 0.05, unit: '%', what: 'grenade radius'),
    SkillDef(id: SkillId.fastFuse, branch: SkillBranch.demolition, tier: 2, name: 'FAST FUSE', perRank: 0.08, unit: '%', what: 'shorter grenade cooldown'),
    SkillDef(id: SkillId.munitions, branch: SkillBranch.demolition, tier: 3, name: 'MUNITIONS', perRank: 0.1, unit: '%', what: 'chance of a grenade each wave'),
    SkillDef(id: SkillId.magnetism, branch: SkillBranch.support, tier: 0, name: 'MAGNETISM', perRank: 0.08, unit: '%', what: 'pickup range'),
    SkillDef(id: SkillId.luckyFind, branch: SkillBranch.support, tier: 1, name: 'LUCKY FIND', perRank: 0.06, unit: '%', what: 'more drops'),
    SkillDef(id: SkillId.packLeader, branch: SkillBranch.support, tier: 2, name: 'PACK LEADER', perRank: 0.06, unit: '%', what: 'K9 health & bite'),
    SkillDef(id: SkillId.fieldMedic, branch: SkillBranch.support, tier: 3, name: 'FIELD MEDIC', perRank: 0.08, unit: '%', what: 'medkit healing'),
  ];

  static SkillDef of(SkillId id) => defs[id.index];
  static BranchDef branch(SkillBranch b) => branches[b.index];
  static List<SkillDef> inBranch(SkillBranch b) => [for (final d in defs) if (d.branch == b) d];

  /// Effect of [id] for a set of ranks.
  static double value(Map<SkillId, int> ranks, SkillId id) => of(id).value(ranks[id] ?? 0);

  static int pointsEarned(int level) => (level - 1).clamp(0, 999);
  static int respecCost(int spent) => respecBase + respecPerPoint * spent;
}
