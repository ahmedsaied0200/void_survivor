import 'dart:ui';

/// VOID SURVIVOR visual identity: realistic, gritty, desaturated.
///
/// Concrete greys, olive military greens, rust and dried-blood reds.
/// Names describe the colour's role so the whole game can be re-themed here.
class Palette {
  const Palette._();

  // Backgrounds / surfaces.
  static const Color void0 = Color(0xFF0E0F10);
  static const Color void1 = Color(0xFF17191A);
  static const Color void2 = Color(0xFF24272A);
  static const Color panel = Color(0xE6151718);
  static const Color panelBorder = Color(0x55A39C88);

  // Ground.
  static const Color concrete = Color(0xFF4A4A46);
  static const Color concreteDark = Color(0xFF3A3A37);
  static const Color concreteLight = Color(0xFF5A5954);
  static const Color dirt = Color(0xFF4B4234);
  static const Color grass = Color(0xFF3F4A2B);
  static const Color grid = Color(0xFF34342F); // slab seams
  static const Color gridBright = Color(0xFF2C2C28);

  // Roles.
  /// Primary UI accent (bone / worn khaki).
  static const Color accent = Color(0xFFC9BE9F);
  static const Color accentDim = Color(0xFF7A735F);

  /// Danger / primary action (dried blood red).
  static const Color blood = Color(0xFFA8231D);

  /// Neutral secondary accent (gun-metal).
  static const Color steel = Color(0xFF7D838A);

  /// Infection / toxic hazards (sickly yellow-green).
  static const Color toxin = Color(0xFF9BAA3C);
  static const Color toxinDark = Color(0xFF3E461C);

  static const Color amber = Color(0xFFC57B2E); // rust / warnings / explosions
  static const Color red = Color(0xFFC0342C);
  static const Color white = Color(0xFFE4DFD3);
  static const Color textDim = Color(0xFF8E8A80);
  static const Color coin = Color(0xFFD4AE45);
  static const Color xp = Color(0xFF9FB3BD);
  static const Color shield = Color(0xFF7895AE);
  static const Color health = Color(0xFF6E9B45);

  // Character colours.
  static const Color uniform = Color(0xFF4B5233);
  static const Color uniformDark = Color(0xFF353A24);
  static const Color vest = Color(0xFF2E3128);
  static const Color skin = Color(0xFFB98F6E);
  static const Color gunMetal = Color(0xFF2B2D30);
  static const Color bloodDark = Color(0xFF5E0F0C);
}
