import 'dart:ui';

import '../../models/melee_model.dart';

/// Melee balancing. Prices and power rise in list order.
class MeleeConfig {
  const MeleeConfig._();

  /// Melee weapons appear in the shop once the player has survived this far
  /// in any classic run.
  static const int unlockWave = 5;

  static const int maxUpgradeLevel = 5;

  /// Each SHARPEN level: +18% damage and 6% faster strikes.
  static const double damagePerLevel = 0.18;
  static const double speedPerLevel = 0.06;
  static const List<double> costCurve = [1, 1.8, 3.0, 4.6, 7.0];

  static const Map<MeleeId, MeleeDef> defs = {
    MeleeId.knife: MeleeDef(
      id: MeleeId.knife,
      name: 'COMBAT KNIFE',
      role: 'Quick stabs',
      description: 'Fast, short jabs at anything that gets too close.',
      price: 600,
      damage: 22,
      cooldown: 0.45,
      reach: 40,
      arcDegrees: 80,
      knockback: 70,
      color: Color(0xFFB9BDC0),
      upgradeBaseCost: 120,
    ),
    MeleeId.machete: MeleeDef(
      id: MeleeId.machete,
      name: 'MACHETE',
      role: 'Wide cleave',
      description: 'A wide swing that cuts through every infected in front of you.',
      price: 1500,
      damage: 50,
      cooldown: 0.75,
      reach: 56,
      arcDegrees: 140,
      knockback: 170,
      color: Color(0xFFA8AAAC),
      upgradeBaseCost: 180,
    ),
    MeleeId.bat: MeleeDef(
      id: MeleeId.bat,
      name: 'BASEBALL BAT',
      role: 'Crowd control',
      description: 'Knocks the infected far back and stuns them for a moment.',
      price: 2600,
      damage: 58,
      cooldown: 0.8,
      reach: 60,
      arcDegrees: 130,
      knockback: 420,
      stunSeconds: 0.7,
      color: Color(0xFF9A7A4E),
      upgradeBaseCost: 240,
    ),
    MeleeId.axe: MeleeDef(
      id: MeleeId.axe,
      name: 'FIRE AXE',
      role: 'Heavy chop',
      description: 'Slow but brutal. One chop splits most infected in two.',
      price: 4000,
      damage: 130,
      cooldown: 1.15,
      reach: 62,
      arcDegrees: 110,
      knockback: 240,
      stunSeconds: 0.3,
      color: Color(0xFFB8322A),
      upgradeBaseCost: 300,
    ),
    MeleeId.chainsaw: MeleeDef(
      id: MeleeId.chainsaw,
      name: 'CHAINSAW',
      role: 'Never stops',
      description: 'Shreds everything in reach for as long as it stays there.',
      price: 6500,
      damage: 17,
      cooldown: 0.1,
      reach: 52,
      arcDegrees: 150,
      knockback: 25,
      continuous: true,
      tickSeconds: 0.1,
      color: Color(0xFFD9A441),
      upgradeBaseCost: 380,
    ),
  };

  static MeleeDef of(MeleeId id) => defs[id]!;

  static MeleeStats statsFor(MeleeId id, int level) {
    final d = of(id);
    final lv = level.clamp(0, maxUpgradeLevel);
    return MeleeStats(
      def: d,
      damage: d.damage * (1 + damagePerLevel * lv),
      cooldown: d.cooldown * (1 - speedPerLevel * lv),
    );
  }

  static int upgradeCost(MeleeId id, int level) =>
      level >= maxUpgradeLevel ? 0 : (of(id).upgradeBaseCost * costCurve[level] / 10).round() * 10;
}

/// Carrying a second firearm.
class SlotConfig {
  const SlotConfig._();

  /// Price of the second weapon slot (one-time purchase).
  static const int secondSlotPrice = 2500;
}
