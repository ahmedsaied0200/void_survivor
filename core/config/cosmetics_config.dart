import 'dart:ui';

import '../../models/boss_model.dart';

/// How a cosmetic is obtained.
enum UnlockKind { free, coins, bestWave, bossKills, achievements, playerLevel, bossTrophy }

class Unlock {
  const Unlock.free()
      : kind = UnlockKind.free,
        value = 0,
        boss = null;
  const Unlock.coins(this.value)
      : kind = UnlockKind.coins,
        boss = null;
  const Unlock.bestWave(this.value)
      : kind = UnlockKind.bestWave,
        boss = null;
  const Unlock.bossKills(this.value)
      : kind = UnlockKind.bossKills,
        boss = null;
  const Unlock.achievements(this.value)
      : kind = UnlockKind.achievements,
        boss = null;
  const Unlock.playerLevel(this.value)
      : kind = UnlockKind.playerLevel,
        boss = null;

  /// Earned the first time the player defeats [boss].
  const Unlock.bossTrophy(BossType this.boss)
      : kind = UnlockKind.bossTrophy,
        value = 1;

  final UnlockKind kind;
  final int value;
  final BossType? boss;

  String get label => switch (kind) {
        UnlockKind.free => 'FREE',
        UnlockKind.coins => '$value',
        UnlockKind.bestWave => 'REACH WAVE $value',
        UnlockKind.bossKills => 'DEFEAT $value BOSSES',
        UnlockKind.achievements => 'UNLOCK $value ACHIEVEMENTS',
        UnlockKind.playerLevel => 'REACH LEVEL $value',
        UnlockKind.bossTrophy => 'BOSS TROPHY',
      };
}

/// The four kinds of cosmetics the locker offers.
enum CosmeticSlot { outfit, headgear, back, finish }

/// Anything the player can own and equip in the locker.
abstract class CosmeticDef {
  const CosmeticDef({required this.id, required this.name, required this.description, required this.unlock});

  final String id;
  final String name;
  final String description;
  final Unlock unlock;
}

/// How an outfit is built, beyond its colours.
enum OutfitStyle {
  /// Fatigues with a plate carrier.
  soldier,

  /// Torn civilian clothes, grey skin and blood: blends in with the horde.
  zombie,

  /// Sealed suit with its own hood and mask (hides headgear).
  hazmat,

  /// Black riot armor with large shoulder guards.
  riot,

  /// Camouflage suit covered in strips of cloth and leaves.
  ghillie,
}

/// Colours of the survivor's outfit.
class SkinDef extends CosmeticDef {
  const SkinDef({
    required super.id,
    required super.name,
    required super.description,
    required super.unlock,
    required this.uniform,
    required this.uniformDark,
    required this.vest,
    required this.pouch,
    required this.helmet,
    required this.helmetLight,
    this.boots = const Color(0xFF26231E),
    this.gloves = const Color(0xFF2A2620),
    this.trim,
    this.style = OutfitStyle.soldier,
    this.skinTone,
  });

  final OutfitStyle style;

  /// Skin colour override (zombie disguise).
  final Color? skinTone;
  final Color uniform;
  final Color uniformDark;
  final Color vest;
  final Color pouch;
  final Color helmet;
  final Color helmetLight;
  final Color boots;
  final Color gloves;

  /// Optional stripe across the vest (medic cross colour, gold trim...).
  final Color? trim;
}

/// Paint job applied to every weapon.
class FinishDef extends CosmeticDef {
  const FinishDef({
    required super.id,
    required super.name,
    required super.description,
    required super.unlock,
    required this.metal,
    required this.dark,
    required this.highlight,
  });

  final Color metal;
  final Color dark;
  final Color highlight;
}

enum HeadgearStyle { helmet, none, cap, beanie, bandana, gasMask, riot, crown, titanHelm, hood }

/// Something worn on the head, combined freely with any outfit.
class HeadgearDef extends CosmeticDef {
  const HeadgearDef({
    required super.id,
    required super.name,
    required super.description,
    required super.unlock,
    required this.style,
    this.color = const Color(0xFF3E4430),
  });

  final HeadgearStyle style;
  final Color color;
}

enum BackStyle { none, backpack, radio, medic, spine, halo }

/// Gear carried on the back.
class BackDef extends CosmeticDef {
  const BackDef({
    required super.id,
    required super.name,
    required super.description,
    required super.unlock,
    required this.style,
    this.color = const Color(0xFF4F5638),
  });

  final BackStyle style;
  final Color color;
}

class CosmeticsConfig {
  const CosmeticsConfig._();

  static const String defaultSkin = 'ranger';
  static const String defaultFinish = 'gunmetal';
  static const String defaultHeadgear = 'helmet';
  static const String defaultBack = 'none';

  static List<CosmeticDef> items(CosmeticSlot slot) => switch (slot) {
        CosmeticSlot.outfit => skins,
        CosmeticSlot.headgear => headgear,
        CosmeticSlot.back => backs,
        CosmeticSlot.finish => finishes,
      };

  static String defaultId(CosmeticSlot slot) => switch (slot) {
        CosmeticSlot.outfit => defaultSkin,
        CosmeticSlot.headgear => defaultHeadgear,
        CosmeticSlot.back => defaultBack,
        CosmeticSlot.finish => defaultFinish,
      };

  static CosmeticDef find(CosmeticSlot slot, String id) {
    // A plain loop: the lists are typed per slot (List<SkinDef> etc.), so
    // `firstWhere(orElse:)` with a CosmeticDef fallback would fail at runtime.
    final list = items(slot);
    for (final d in list) {
      if (d.id == id) return d;
    }
    return list.first;
  }

  static bool exists(CosmeticSlot slot, String id) => items(slot).any((d) => d.id == id);

  static const List<HeadgearDef> headgear = [
    HeadgearDef(
      id: 'helmet',
      name: 'COMBAT HELMET',
      description: 'Standard issue. Matches your outfit.',
      unlock: Unlock.free(),
      style: HeadgearStyle.helmet,
    ),
    HeadgearDef(id: 'none', name: 'BARE HEAD', description: 'Nothing but hair.', unlock: Unlock.free(), style: HeadgearStyle.none),
    HeadgearDef(
      id: 'cap',
      name: 'BALL CAP',
      description: 'Faded cap with a short brim.',
      unlock: Unlock.coins(400),
      style: HeadgearStyle.cap,
      color: Color(0xFF3A4A5E),
    ),
    HeadgearDef(
      id: 'beanie',
      name: 'WOOL BEANIE',
      description: 'Knitted cap with a folded rim.',
      unlock: Unlock.coins(500),
      style: HeadgearStyle.beanie,
      color: Color(0xFF6B2E28),
    ),
    HeadgearDef(
      id: 'bandana',
      name: 'BANDANA',
      description: 'Cloth over the face against the stench.',
      unlock: Unlock.coins(800),
      style: HeadgearStyle.bandana,
      color: Color(0xFF8E2A1E),
    ),
    HeadgearDef(
      id: 'gasmask',
      name: 'GAS MASK',
      description: 'Full face mask with a filter canister.',
      unlock: Unlock.coins(1600),
      style: HeadgearStyle.gasMask,
      color: Color(0xFF2E3032),
    ),
    HeadgearDef(
      id: 'riot',
      name: 'RIOT HELMET',
      description: 'Black helmet with a clear visor.',
      unlock: Unlock.bestWave(12),
      style: HeadgearStyle.riot,
      color: Color(0xFF1C1D20),
    ),
    HeadgearDef(
      id: 'plague_crown',
      name: 'PLAGUE CROWN',
      description: 'Glowing growths torn from the Plague Queen.',
      unlock: Unlock.bossTrophy(BossType.plagueQueen),
      style: HeadgearStyle.crown,
      color: Color(0xFF9BAA3C),
    ),
    HeadgearDef(
      id: 'colossus_helm',
      name: 'COLOSSUS HELM',
      description: 'The armored helm of the Colossus, visor still glowing.',
      unlock: Unlock.bossTrophy(BossType.colossus),
      style: HeadgearStyle.titanHelm,
      color: Color(0xFFC57B2E),
    ),
    HeadgearDef(
      id: 'necro_hood',
      name: 'NECROMANCER HOOD',
      description: 'A deep hood that keeps the face in shadow.',
      unlock: Unlock.bossTrophy(BossType.necromancer),
      style: HeadgearStyle.hood,
      color: Color(0xFF8FB4BE),
    ),
    HeadgearDef(
      id: 'pale_crown',
      name: 'PALE CROWN',
      description: 'The bone crown of the Pale King. Few have ever seen him.',
      unlock: Unlock.bossTrophy(BossType.paleKing),
      style: HeadgearStyle.crown,
      color: Color(0xFFE8D27A),
    ),
  ];

  /// The trophy each boss leaves behind the first time it is defeated.
  static (CosmeticSlot, CosmeticDef) trophyFor(BossType boss) {
    for (final slot in CosmeticSlot.values) {
      for (final d in items(slot)) {
        if (d.unlock.kind == UnlockKind.bossTrophy && d.unlock.boss == boss) return (slot, d);
      }
    }
    throw StateError('No trophy for $boss');
  }

  static const List<BackDef> backs = [
    BackDef(id: 'none', name: 'NOTHING', description: 'Travel light.', unlock: Unlock.free(), style: BackStyle.none),
    BackDef(
      id: 'backpack',
      name: 'FIELD PACK',
      description: 'Rucksack with a rolled sleeping mat.',
      unlock: Unlock.coins(900),
      style: BackStyle.backpack,
    ),
    BackDef(
      id: 'radio',
      name: 'RADIO PACK',
      description: 'Field radio with a whip antenna.',
      unlock: Unlock.coins(1600),
      style: BackStyle.radio,
      color: Color(0xFF3A3D32),
    ),
    BackDef(
      id: 'medic',
      name: 'MEDIC BAG',
      description: 'White bag with a red cross, for those who keep others alive.',
      unlock: Unlock.achievements(25),
      style: BackStyle.medic,
      color: Color(0xFFBDBBB0),
    ),
    BackDef(
      id: 'abom_spine',
      name: 'ABOMINATION SPINE',
      description: 'Bone spikes ripped from the Abomination, strapped to your back.',
      unlock: Unlock.bossTrophy(BossType.abomination),
      style: BackStyle.spine,
      color: Color(0xFFD8CBB0),
    ),
    BackDef(
      id: 'void_halo',
      name: 'VOID HALO',
      description: 'A ring of void energy that hovers behind you.',
      unlock: Unlock.bossTrophy(BossType.voidTitan),
      style: BackStyle.halo,
      color: Color(0xFF8A6A9E),
    ),
  ];

  static const List<SkinDef> skins = [
    SkinDef(
      id: 'ranger',
      name: 'RANGER',
      description: 'Standard issue olive fatigues.',
      unlock: Unlock.free(),
      uniform: Color(0xFF4F5638),
      uniformDark: Color(0xFF3B4129),
      vest: Color(0xFF2E3226),
      pouch: Color(0xFF3A3D32),
      helmet: Color(0xFF3E4430),
      helmetLight: Color(0xFF4F563C),
    ),
    SkinDef(
      id: 'desert',
      name: 'DUST DEVIL',
      description: 'Desert tan for open ground.',
      unlock: Unlock.coins(800),
      uniform: Color(0xFF9A8762),
      uniformDark: Color(0xFF75664A),
      vest: Color(0xFF6B5C42),
      pouch: Color(0xFF7D6C4E),
      helmet: Color(0xFF85754F),
      helmetLight: Color(0xFFA08E66),
      boots: Color(0xFF4A3E2C),
    ),
    SkinDef(
      id: 'urban',
      name: 'CONCRETE',
      description: 'Grey urban camouflage.',
      unlock: Unlock.coins(1200),
      uniform: Color(0xFF6C7075),
      uniformDark: Color(0xFF4E5257),
      vest: Color(0xFF3A3D42),
      pouch: Color(0xFF484C52),
      helmet: Color(0xFF55595F),
      helmetLight: Color(0xFF6E737A),
    ),
    SkinDef(
      id: 'nightops',
      name: 'NIGHT OPS',
      description: 'Blacked-out gear for the dark.',
      unlock: Unlock.coins(2200),
      uniform: Color(0xFF24262A),
      uniformDark: Color(0xFF17181B),
      vest: Color(0xFF101113),
      pouch: Color(0xFF1C1D20),
      helmet: Color(0xFF1B1C1F),
      helmetLight: Color(0xFF2C2E33),
      boots: Color(0xFF0E0E0F),
      gloves: Color(0xFF0E0E0F),
    ),
    SkinDef(
      id: 'hazmat',
      name: 'QUARANTINE',
      description: 'Quarantine crew yellow.',
      unlock: Unlock.coins(3200),
      uniform: Color(0xFFB59A2E),
      uniformDark: Color(0xFF8A7522),
      vest: Color(0xFF3A3A34),
      pouch: Color(0xFF4A4A42),
      helmet: Color(0xFFA08828),
      helmetLight: Color(0xFFC2A83C),
      gloves: Color(0xFF2E3A2A),
      trim: Color(0xFF1C1C1A),
    ),
    SkinDef(
      id: 'medic',
      name: 'FIELD MEDIC',
      description: 'White coat, red cross. Earned on the front line.',
      unlock: Unlock.bestWave(15),
      uniform: Color(0xFFBDBBB0),
      uniformDark: Color(0xFF94928A),
      vest: Color(0xFF8A887F),
      pouch: Color(0xFF9E9C92),
      helmet: Color(0xFFA9A79D),
      helmetLight: Color(0xFFCCCABF),
      trim: Color(0xFFB02A22),
    ),
    SkinDef(
      id: 'slayer',
      name: 'BOSS SLAYER',
      description: 'Blood-red armor taken from the fallen.',
      unlock: Unlock.bossKills(20),
      uniform: Color(0xFF5E1A16),
      uniformDark: Color(0xFF42110E),
      vest: Color(0xFF241210),
      pouch: Color(0xFF331A17),
      helmet: Color(0xFF3A1210),
      helmetLight: Color(0xFF6E211C),
      trim: Color(0xFF0E0A0A),
    ),
    SkinDef(
      id: 'legend',
      name: 'LEGEND',
      description: 'Gold-trimmed gear for those who have done it all.',
      unlock: Unlock.achievements(50),
      uniform: Color(0xFF2A2A2E),
      uniformDark: Color(0xFF1B1B1E),
      vest: Color(0xFF16161A),
      pouch: Color(0xFFB8922E),
      helmet: Color(0xFF8E7024),
      helmetLight: Color(0xFFD4AE44),
      trim: Color(0xFFD4AE44),
    ),
    SkinDef(
      id: 'zombie',
      name: 'WALKING DEAD',
      description: 'Torn clothes, grey skin and dried blood. Blend in with the horde.',
      unlock: Unlock.coins(2000),
      style: OutfitStyle.zombie,
      skinTone: Color(0xFF8FA39A),
      uniform: Color(0xFF4A3B34),
      uniformDark: Color(0xFF2F3440),
      vest: Color(0xFF3A2E28),
      pouch: Color(0xFF3A2E28),
      helmet: Color(0xFF3E3A34),
      helmetLight: Color(0xFF55504A),
      boots: Color(0xFF2A2420),
      gloves: Color(0xFF7E928A),
    ),
    SkinDef(
      id: 'hazmat_suit',
      name: 'HAZMAT SUIT',
      description: 'Sealed yellow suit with its own hood and gas mask.',
      unlock: Unlock.coins(3400),
      style: OutfitStyle.hazmat,
      uniform: Color(0xFFC9A82E),
      uniformDark: Color(0xFFAA8C22),
      vest: Color(0xFFB8992A),
      pouch: Color(0xFF3A3A34),
      helmet: Color(0xFFC9A82E),
      helmetLight: Color(0xFFE0C24A),
      boots: Color(0xFF1E1E1E),
      gloves: Color(0xFF1E1E1E),
    ),
    SkinDef(
      id: 'riot',
      name: 'RIOT ARMOR',
      description: 'Black body armor with heavy shoulder and knee guards.',
      unlock: Unlock.coins(4200),
      style: OutfitStyle.riot,
      uniform: Color(0xFF26282C),
      uniformDark: Color(0xFF1C1D20),
      vest: Color(0xFF3A3D42),
      pouch: Color(0xFF2E3034),
      helmet: Color(0xFF1C1D20),
      helmetLight: Color(0xFF34373C),
      boots: Color(0xFF111112),
      gloves: Color(0xFF151618),
    ),
    SkinDef(
      id: 'ghillie',
      name: 'GHILLIE SUIT',
      description: 'Sniper camouflage covered in strips of cloth and leaves.',
      unlock: Unlock.bestWave(20),
      style: OutfitStyle.ghillie,
      uniform: Color(0xFF4A5530),
      uniformDark: Color(0xFF3A4226),
      vest: Color(0xFF3F4A2A),
      pouch: Color(0xFF55603A),
      helmet: Color(0xFF4A5530),
      helmetLight: Color(0xFF5E6A3E),
      boots: Color(0xFF2A2A1E),
      gloves: Color(0xFF3A3A2A),
    ),
    SkinDef(
      id: 'shadow_skin',
      name: 'SHADOW SKIN',
      description: 'Woven from what the Nightmare left behind. Red eyes in the dark.',
      unlock: Unlock.bossTrophy(BossType.nightmare),
      uniform: Color(0xFF1A1426),
      uniformDark: Color(0xFF120E1C),
      vest: Color(0xFF241E36),
      pouch: Color(0xFF15111F),
      helmet: Color(0xFF15111F),
      helmetLight: Color(0xFF2A2240),
      boots: Color(0xFF0A080E),
      gloves: Color(0xFF0A080E),
      trim: Color(0xFFA8231D),
    ),
  ];

  static const List<FinishDef> finishes = [
    FinishDef(
      id: 'gunmetal',
      name: 'GUNMETAL',
      description: 'Factory finish.',
      unlock: Unlock.free(),
      metal: Color(0xFF2C2E31),
      dark: Color(0xFF1C1D1F),
      highlight: Color(0x33FFFFFF),
    ),
    FinishDef(
      id: 'rust',
      name: 'RUSTED',
      description: 'Scavenged and weathered.',
      unlock: Unlock.coins(600),
      metal: Color(0xFF6E3F22),
      dark: Color(0xFF3E2414),
      highlight: Color(0x44E0A070),
    ),
    FinishDef(
      id: 'bone',
      name: 'BONE',
      description: 'Pale ceramic coating.',
      unlock: Unlock.coins(1600),
      metal: Color(0xFFC9BE9F),
      dark: Color(0xFF8A8370),
      highlight: Color(0x66FFFFFF),
    ),
    FinishDef(
      id: 'crimson',
      name: 'CRIMSON',
      description: 'Painted in warning red.',
      unlock: Unlock.coins(2600),
      metal: Color(0xFF8E2A1E),
      dark: Color(0xFF4A1610),
      highlight: Color(0x44FFB0A0),
    ),
    FinishDef(
      id: 'veteran',
      name: 'VETERAN',
      description: 'Olive drab, earned through service.',
      unlock: Unlock.playerLevel(15),
      metal: Color(0xFF4F5638),
      dark: Color(0xFF2E3222),
      highlight: Color(0x44DDE8B0),
    ),
    FinishDef(
      id: 'gold',
      name: 'GOLD',
      description: 'Pure excess.',
      unlock: Unlock.achievements(75),
      metal: Color(0xFFD4AE44),
      dark: Color(0xFF8E7024),
      highlight: Color(0x88FFFFFF),
    ),
  ];

  static SkinDef skin(String id) => skins.firstWhere((s) => s.id == id, orElse: () => skins.first);
  static FinishDef finish(String id) => finishes.firstWhere((s) => s.id == id, orElse: () => finishes.first);
  static HeadgearDef hat(String id) => headgear.firstWhere((s) => s.id == id, orElse: () => headgear.first);
  static BackDef back(String id) => backs.firstWhere((s) => s.id == id, orElse: () => backs.first);
}
