/// Seven-day login reward track. Missing a day restarts it.
class DailyRewardConfig {
  const DailyRewardConfig._();

  static const List<int> coins = [100, 150, 200, 300, 400, 500, 1000];

  /// Grenades handed out with a day's reward (up to capacity).
  static const List<int> grenades = [0, 0, 1, 0, 2, 0, 3];

  static int get days => coins.length;
}
