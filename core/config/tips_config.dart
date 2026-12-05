import 'dart:math' as math;

/// Short hints and bits of the world's story, shown while a run loads and
/// on the result screen.
class TipsConfig {
  const TipsConfig._();

  static const List<String> tips = [
    'Infected crowd you from every side now. Keep moving so they cannot close the ring.',
    'Hit a waiting pack and it charges at once. Throw a grenade into it first.',
    'Spitters hide behind brutes. Kill the brute and the spitter has nowhere to go.',
    'Riot shields block bullets from the front. Flank them, or use explosives.',
    'Burrowers cannot be hit underground. Watch for the moving mound of dirt.',
    'A reviver gets back up once. Stay ready when it falls.',
    'Screamers make everyone around them faster. Take them out early.',
    'The infected adapt to how you fight. Change your style to throw them off.',
    'Night waves are harder, but every coin is worth 25% more.',
    'Supply drops vanish. If one lands close, it is usually worth the run.',
    'Spend your skill points from the level badge in the camp.',
    'Camp buildings give permanent bonuses. Scrap is kept even when you die.',
    'Keys open supply crates at the camp. Bosses drop them half the time.',
    'Special ammo runs out mid-run. Your guns go back to normal rounds.',
    'The daily dungeon gives three tries a day, and pays only for a win.',
    'Weekly missions unlock one after another. Finish all five for a big bonus.',
    'Barrels hurt everyone nearby, you included, unless you are a demolitionist.',
    'Cover blocks bullets both ways. Use cars and walls to break their lines.',
    'Elites glow. Armored ones take less damage; volatile ones explode.',
    'You can move and resize every touch button in Settings.',
    'Turn gore down or off in Settings if it is not your thing.',
    'The engineer\'s turret appears on its own. Fight near it.',
    'The scout sees further when the lights go out.',
    'Story stars: finish above half health for two, never drop below half for three.',
  ];

  static const List<String> lore = [
    'Day 1: The fences held for six hours. The Abomination did not need six.',
    'Radio log: "If anyone can hear this, the hospital is lost. Do not come here."',
    'Nobody knows where the void came from. Everybody knows what it does.',
    'The dogs were the first to turn. The handlers were the second.',
    'Some say a pale figure watches those who are never touched.',
    'The riot squad held the road for a week. They are still holding it.',
    'Burned on a wall: "They learn. Do not fight the same way twice."',
    'The camp fire has not gone out in forty days. Nobody wants to be the one who lets it.',
    'Every survivor carries a key they found on a body. Nobody asks whose.',
    'The Necromancer was a doctor once. Now he raises his patients.',
  ];

  /// A random tip or story line, with a label for which one it is.
  static (String, String) pick([math.Random? rnd]) {
    final r = rnd ?? math.Random();
    if (r.nextDouble() < 0.3) return ('FROM THE WASTES', lore[r.nextInt(lore.length)]);
    return ('TIP', tips[r.nextInt(tips.length)]);
  }
}
