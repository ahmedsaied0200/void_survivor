/// How the top-down simulation is presented on screen (3/4 view).
///
/// Gameplay still runs on the flat ground plane: every position is where a
/// character's feet touch the floor and collisions use ground circles.
/// Only drawing adds height, so these values never affect balance.
class ViewConfig {
  const ViewConfig._();

  /// Height above the ground at which bullets fly and hit effects appear
  /// (chest height of a standing survivor).
  static const double bodyLift = 34;

  /// The camera looks slightly above the player's feet so the whole body
  /// sits in the middle of the screen.
  static const double cameraLift = 26;

  /// Standing height of a humanoid relative to its ground radius.
  static const double humanoidHeight = 3.15;

  /// Hostiles whose feet are this far outside the view are not drawn.
  static const double cullMargin = 40;
}
