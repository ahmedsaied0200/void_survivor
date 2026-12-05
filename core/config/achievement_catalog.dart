import '../../models/achievement_model.dart';
import '../../models/boss_model.dart';
import '../../models/enemy_model.dart';
import '../../models/metric.dart';
import '../../models/statistics_model.dart';
import '../../models/weapon_model.dart';
import 'boss_config.dart';
import 'enemy_config.dart';
import 'weapon_config.dart';

/// The 200 achievements. Built from compact tables so families stay
/// consistent; `test/achievement_catalog_test.dart` asserts the exact count
/// and unique IDs.
class AchievementCatalog {
  AchievementCatalog._();

  static final List<AchievementDef> all = List.unmodifiable(_build());
  static final Map<String, AchievementDef> byId = {for (final a in all) a.id: a};

  static List<AchievementDef> _build() {
    final out = <AchievementDef>[];
    void add(String id, String name, String desc, AchievementCategory cat, MetricRef m, double target,
        int coins, int xp) {
      out.add(AchievementDef(
          id: id, name: name, description: desc, category: cat, metric: m, target: target, coins: coins, xp: xp));
    }

    String fmt(num n) => n >= 1000 && n % 1000 == 0 ? '${n ~/ 1000},000' : '$n';

    // ---------------------------------------------------------- COMBAT (22)
    const killTiers = [
      (10, 'First Blood', 20, 10),
      (100, 'Zombie Slayer', 60, 40),
      (500, 'Exterminator', 150, 100),
      (1000, 'Thousand Cuts', 300, 200),
      (2500, 'Wave Breaker', 500, 350),
      (5000, 'Plague Cleanser', 900, 600),
      (10000, 'Extinction Event', 1600, 1000),
      (25000, 'Void Walker', 3000, 2000),
    ];
    for (final t in killTiers) {
      add('kills_${t.$1}', t.$2, 'Kill ${fmt(t.$1)} zombies.', AchievementCategory.combat,
          const MetricRef(Metric.kills), t.$1.toDouble(), t.$3, t.$4);
    }
    const basicKinds = [
      EnemyKind.walker,
      EnemyKind.runner,
      EnemyKind.brute,
      EnemyKind.spitter,
      EnemyKind.exploder,
      EnemyKind.stalker,
      EnemyKind.necromorph,
    ];
    for (final k in basicKinds) {
      final n = EnemyConfig.of(k).name;
      final low = k == EnemyKind.walker ? 100 : (k == EnemyKind.necromorph ? 25 : 50);
      final high = low * 5;
      add('kill_${k.name}_$low', '${_title(n)} Hunter', 'Kill $low ${_plural(n)}.', AchievementCategory.combat,
          MetricRef(Metric.killsOfKind, enemy: k), low.toDouble(), 80, 50);
      add('kill_${k.name}_$high', '${_title(n)} Bane', 'Kill $high ${_plural(n)}.', AchievementCategory.combat,
          MetricRef(Metric.killsOfKind, enemy: k), high.toDouble(), 300, 200);
    }

    // -------------------------------------------------- HYBRID HUNTING (10)
    const hybridTiers = [
      (1, 'Abomination of Nature', 50, 30),
      (25, 'Mutation Tracker', 200, 120),
      (100, 'Hybrid Hunter', 500, 300),
      (500, 'Gene Breaker', 1500, 900),
    ];
    for (final t in hybridTiers) {
      add('hybrid_kills_${t.$1}', t.$2, 'Kill ${t.$1} hybrid zombie${t.$1 == 1 ? '' : 's'}.',
          AchievementCategory.hunting, const MetricRef(Metric.hybridKills), t.$1.toDouble(), t.$3, t.$4);
    }
    for (final d in EnemyConfig.hybrids) {
      add('hybrid_${d.kind.name}_10', '${_title(d.name)} Down', 'Kill 10 ${_plural(d.name)}.',
          AchievementCategory.hunting, MetricRef(Metric.killsOfHybridKind, enemy: d.kind), 10, 250, 150);
    }

    // -------------------------------------------------------- SURVIVAL (18)
    const waveTiers = [
      (5, 'Still Breathing', 50, 30),
      (10, 'Hardened', 120, 80),
      (15, 'Veteran Survivor', 200, 130),
      (20, 'Iron Will', 300, 200),
      (25, 'Unbreakable', 450, 300),
      (30, 'Titan Slayer Path', 650, 420),
      (40, 'Beyond the Void', 900, 600),
      (50, 'Legend of the Zone', 1300, 850),
      (75, 'Immortal', 2000, 1300),
      (100, 'The Last Survivor', 3500, 2200),
    ];
    for (final t in waveTiers) {
      add('wave_${t.$1}', t.$2, 'Reach Wave ${t.$1}.', AchievementCategory.survival,
          const MetricRef(Metric.highestWave), t.$1.toDouble(), t.$3, t.$4);
    }
    add('survive_total_600', 'Time Served', 'Survive a total of 10 minutes.', AchievementCategory.survival,
        const MetricRef(Metric.survivalSeconds), 600, 60, 40);
    add('survive_total_3600', 'Hour of Dread', 'Survive a total of 1 hour.', AchievementCategory.survival,
        const MetricRef(Metric.survivalSeconds), 3600, 300, 200);
    add('survive_total_18000', 'Zone Resident', 'Survive a total of 5 hours.', AchievementCategory.survival,
        const MetricRef(Metric.survivalSeconds), 18000, 1200, 800);
    add('run_600', 'Endurance', 'Survive 10 minutes in a single run.', AchievementCategory.survival,
        const MetricRef(Metric.longestRunSeconds), 600, 250, 160);
    add('run_1200', 'Marathon of Death', 'Survive 20 minutes in a single run.', AchievementCategory.survival,
        const MetricRef(Metric.longestRunSeconds), 1200, 600, 400);
    add('waves_cleared_50', 'Wave Rider', 'Clear 50 waves in total.', AchievementCategory.survival,
        const MetricRef(Metric.wavesCleared), 50, 150, 100);
    add('waves_cleared_250', 'Tide Turner', 'Clear 250 waves in total.', AchievementCategory.survival,
        const MetricRef(Metric.wavesCleared), 250, 500, 320);
    add('waves_cleared_1000', 'Eternal Defender', 'Clear 1,000 waves in total.', AchievementCategory.survival,
        const MetricRef(Metric.wavesCleared), 1000, 1500, 1000);

    // ---------------------------------------------------------- BOSSES (15)
    for (final b in BossConfig.order) {
      final name = BossConfig.of(b).name;
      add('boss_${b.name}', '${_title(name.replaceFirst('THE ', ''))} Slain', 'Defeat $name.',
          AchievementCategory.bosses, MetricRef(Metric.bossKillsOfType, boss: b), 1, 200 + 100 * b.index, 150 + 80 * b.index);
    }
    for (final b in BossConfig.order) {
      final name = BossConfig.of(b).name;
      add('boss_${b.name}_3', '${_title(name.replaceFirst('THE ', ''))} Nemesis', 'Defeat $name 3 times.',
          AchievementCategory.bosses, MetricRef(Metric.bossKillsOfType, boss: b), 3, 400 + 150 * b.index, 250 + 100 * b.index);
    }
    add('bosses_10', 'Boss Hunter', 'Defeat 10 bosses.', AchievementCategory.bosses,
        const MetricRef(Metric.bossKills), 10, 500, 300);
    add('bosses_50', 'Apex Predator', 'Defeat 50 bosses.', AchievementCategory.bosses,
        const MetricRef(Metric.bossKills), 50, 2000, 1200);
    add('boss_cycle_2', 'The Cycle Returns', 'Defeat an empowered boss from the second cycle.',
        AchievementCategory.bosses, const MetricRef(Metric.highestBossCycleDefeated), 1, 1000, 700);

    // --------------------------------------------------------- WEAPONS (13)
    for (final w in WeaponConfig.classic) {
      final n = WeaponConfig.defs[w]!.name;
      add('weapon_${w.name}_100', '${_title(n)} Adept', 'Kill 100 enemies with the ${_title(n)}.',
          AchievementCategory.weapons, MetricRef(Metric.weaponKills, weapon: w), 100, 100, 60);
      add('weapon_${w.name}_1000', '${_title(n)} Master', 'Kill 1,000 enemies with the ${_title(n)}.',
          AchievementCategory.weapons, MetricRef(Metric.weaponKills, weapon: w), 1000, 600, 400);
    }
    add('arsenal_complete', 'Full Arsenal', 'Own all four weapons.', AchievementCategory.weapons,
        const MetricRef(Metric.weaponsOwned), 4, 800, 500);
    add('upgrade_max_one', 'Specialist', 'Reach level 5 in any weapon upgrade.', AchievementCategory.weapons,
        const MetricRef(Metric.maxUpgradeLevel), 5, 200, 120);
    add('upgrade_full_weapon', 'Perfected', 'Fully upgrade every category of one weapon.',
        AchievementCategory.weapons, const MetricRef(Metric.fullyUpgradedWeapons), 1, 1000, 600);
    add('upgrade_total_25', 'Gunsmith', 'Buy 25 weapon upgrade levels.', AchievementCategory.weapons,
        const MetricRef(Metric.totalUpgradeLevels), 25, 400, 250);
    add('upgrade_total_50', 'Armorer', 'Buy 50 weapon upgrade levels.', AchievementCategory.weapons,
        const MetricRef(Metric.totalUpgradeLevels), 50, 900, 550);

    // --------------------------------------------------------- SPECIAL (14)
    add('grenade_multi_3', 'Crowd Control', 'Kill 3 enemies with one grenade.', AchievementCategory.special,
        const MetricRef(Metric.bestGrenadeMultiKill), 3, 80, 50);
    add('grenade_multi_5', 'Fragmentation', 'Kill 5 enemies with one grenade.', AchievementCategory.special,
        const MetricRef(Metric.bestGrenadeMultiKill), 5, 200, 120);
    add('grenade_multi_10', 'Annihilator', 'Kill 10 enemies with one grenade.', AchievementCategory.special,
        const MetricRef(Metric.bestGrenadeMultiKill), 10, 600, 400);
    add('grenades_10', 'Pin Puller', 'Use 10 grenades.', AchievementCategory.special,
        const MetricRef(Metric.grenadesUsed), 10, 60, 40);
    add('grenades_100', 'Demolition Expert', 'Use 100 grenades.', AchievementCategory.special,
        const MetricRef(Metric.grenadesUsed), 100, 300, 200);
    add('grenades_500', 'Walking Arsenal', 'Use 500 grenades.', AchievementCategory.special,
        const MetricRef(Metric.grenadesUsed), 500, 900, 600);
    add('untouched_30', 'Untouchable', 'Survive 30 seconds in combat without taking damage.',
        AchievementCategory.special, const MetricRef(Metric.longestNoDamageSeconds), 30, 100, 60);
    add('untouched_60', 'Ghost', 'Survive 60 seconds in combat without taking damage.',
        AchievementCategory.special, const MetricRef(Metric.longestNoDamageSeconds), 60, 300, 180);
    add('untouched_120', 'Phantom', 'Survive 120 seconds in combat without taking damage.',
        AchievementCategory.special, const MetricRef(Metric.longestNoDamageSeconds), 120, 800, 500);
    add('speed_abomination', 'Butcher\'s Pace', 'Defeat the Abomination in under 60 seconds.',
        AchievementCategory.special, const MetricRef(Metric.fastestBossKillOfType, boss: BossType.abomination), 60, 400, 250);
    add('speed_any_boss', 'Executioner', 'Defeat any boss in under 40 seconds.', AchievementCategory.special,
        const MetricRef(Metric.fastestAnyBossKill), 40, 700, 450);
    add('low_health_clear', 'By a Thread', 'Clear a wave with less than 15% health.', AchievementCategory.special,
        const MetricRef(Metric.lowHealthWaveClears), 1, 150, 100);
    add('flawless_wave', 'Flawless', 'Clear a wave of Wave 5+ without taking damage.', AchievementCategory.special,
        const MetricRef(Metric.flawlessWaveClears), 1, 200, 120);
    add('shield_break', 'Last Line', 'Have your shield absorb damage until it breaks.', AchievementCategory.special,
        const MetricRef(Metric.shieldBreaks), 1, 80, 50);

    // ----------------------------------------------------- PROGRESSION (8)
    add('damage_100k', 'Heavy Hitter', 'Deal 100,000 total damage.', AchievementCategory.progression,
        const MetricRef(Metric.damageDealt), 100000, 200, 120);
    add('damage_1m', 'Overkill', 'Deal 1,000,000 total damage.', AchievementCategory.progression,
        const MetricRef(Metric.damageDealt), 1000000, 1000, 600);
    add('coins_1000', 'Scavenger', 'Earn 1,000 coins in total.', AchievementCategory.progression,
        const MetricRef(Metric.coinsEarned), 1000, 100, 60);
    add('coins_10000', 'Fortune Hunter', 'Earn 10,000 coins in total.', AchievementCategory.progression,
        const MetricRef(Metric.coinsEarned), 10000, 500, 300);
    const levelTiers = [(5, 'Rookie', 100, 0), (10, 'Soldier', 250, 0), (25, 'Commander', 700, 0), (50, 'Warlord', 2000, 0)];
    for (final t in levelTiers) {
      add('level_${t.$1}', t.$2, 'Reach player level ${t.$1}.', AchievementCategory.progression,
          const MetricRef(Metric.playerLevel), t.$1.toDouble(), t.$3, t.$4);
    }


    // =================================================== EXPANSION (100)
    // Achievements for melee, elites, the K9, events, escort, modes and
    // maps. Kept as tables of (target, name, coins, xp).
    void tiers(String id, String desc, AchievementCategory cat, MetricRef m, List<(num, String, int, int)> t) {
      for (final e in t) {
        add('${id}_${e.$1}', e.$2, desc.replaceAll('#', fmt(e.$1)), cat, m, e.$1.toDouble(), e.$3, e.$4);
      }
    }

    MetricRef counter(String key) => MetricRef(Metric.counter, key: key);
    MetricRef record(String key) => MetricRef(Metric.record, key: key);

    // MELEE (14)
    tiers('melee_kills', 'Kill # infected with a melee weapon.', AchievementCategory.melee, counter(StatKeys.meleeKills), const [
      (10, 'Up Close', 40, 20),
      (50, 'Knife Fighter', 80, 50),
      (100, 'Bladework', 140, 90),
      (250, 'Cleaver', 260, 160),
      (500, 'Bone Breaker', 450, 280),
      (1000, 'Chopping Block', 800, 500),
      (2500, 'Steel Storm', 1500, 900),
      (5000, 'Grim Harvest', 2600, 1600),
    ]);
    tiers('melee_owned', 'Own # melee weapons.', AchievementCategory.melee, const MetricRef(Metric.meleeOwned), const [
      (1, 'Sidearm Steel', 60, 30),
      (3, 'Tool Rack', 300, 150),
      (5, 'Armory of Edges', 1000, 500),
    ]);
    tiers('melee_cleave', 'Get a # kill streak.', AchievementCategory.melee, record(StatKeys.bestKillStreak), const [
      (10, 'On a Roll', 60, 30),
      (25, 'Rampage', 150, 90),
      (50, 'Unstoppable', 400, 250),
    ]);

    // ELITES (8)
    tiers('elite_kills', 'Kill # elite infected.', AchievementCategory.hunting, counter(StatKeys.eliteKills), const [
      (1, 'Marked Target', 50, 30),
      (10, 'Elite Breaker', 150, 90),
      (25, 'Champion Slayer', 300, 180),
      (50, 'Crown Taker', 500, 300),
      (100, 'Bane of Elites', 900, 550),
      (250, 'Alpha Culler', 1600, 1000),
      (500, 'Apex Hunter', 2500, 1500),
      (1000, 'Legend Killer', 4000, 2500),
    ]);

    // COMPANION (10)
    tiers('k9_kills', 'Your K9 finishes off # infected.', AchievementCategory.companion, counter(StatKeys.companionKills), const [
      (1, 'Good Boy', 50, 30),
      (25, 'Sharp Teeth', 120, 70),
      (100, 'Pack Hunter', 300, 180),
      (250, 'Loyal Fang', 550, 330),
      (500, 'War Dog', 900, 550),
      (1000, 'Hellhound', 1600, 1000),
      (2500, 'Best Friend', 3000, 1800),
    ]);
    tiers('k9_training', 'Buy # K9 upgrade levels.', AchievementCategory.companion, const MetricRef(Metric.companionUpgradeLevels), const [
      (5, 'Obedience School', 200, 100),
      (10, 'Field Trained', 500, 250),
      (15, 'Elite Handler', 1200, 600),
    ]);

    // OPERATIONS: events, escort, modes, maps (52)
    tiers('ambush', 'Survive # ambushes.', AchievementCategory.operations, counter(StatKeys.ambushesSurvived), const [
      (1, 'Not Today', 60, 30),
      (5, 'Surrounded', 200, 120),
      (15, 'Back to Back', 500, 300),
      (30, 'Trap Breaker', 900, 550),
      (60, 'Nowhere to Hide', 1600, 1000),
    ]);
    tiers('blackout', 'Survive # blackouts.', AchievementCategory.operations, counter(StatKeys.blackoutsSurvived), const [
      (1, 'Lights Out', 60, 30),
      (5, 'Night Eyes', 200, 120),
      (15, 'Darkness Walker', 500, 300),
      (30, 'Fear Nothing', 900, 550),
      (60, 'Born in the Dark', 1600, 1000),
    ]);
    tiers('escort_total', 'Reach # escort checkpoints in total.', AchievementCategory.operations, counter(StatKeys.escortCheckpoints), const [
      (1, 'First Step', 80, 40),
      (5, 'Safe Passage', 250, 150),
      (15, 'Shepherd', 600, 350),
      (30, 'Lifeline', 1000, 600),
      (60, 'Guardian Angel', 1800, 1100),
      (100, 'Evacuation Lead', 3000, 1800),
    ]);
    tiers('escort_run', 'Reach # checkpoints in one escort run.', AchievementCategory.operations, record(StatKeys.bestEscortCheckpoints), const [
      (3, 'Halfway Home', 200, 120),
      (6, 'Long Road', 600, 350),
      (10, 'Exodus', 1500, 900),
      (15, 'Promised Land', 3000, 1800),
    ]);
    tiers('hardcore', 'Reach wave # in Hardcore.', AchievementCategory.operations, record(StatKeys.modeBestWave('hardcore')), const [
      (5, 'No Safety Net', 200, 120),
      (10, 'Hardcore Proven', 500, 300),
      (20, 'No Mercy Asked', 1500, 900),
      (30, 'Hardcore Immortal', 3000, 1800),
    ]);
    tiers('bossrush', 'Reach wave # in Boss Rush.', AchievementCategory.operations, record(StatKeys.modeBestWave('bossRush')), const [
      (3, 'Gauntlet', 300, 180),
      (6, 'Titan Fall', 800, 500),
      (9, 'Endless Reckoning', 1600, 1000),
      (12, 'King of Monsters', 3000, 1800),
    ]);
    tiers('weekly_wave', 'Reach wave # in a Weekly Op.', AchievementCategory.operations, record(StatKeys.modeBestWave('weekly')), const [
      (5, 'New Rules', 150, 90),
      (10, 'Adaptable', 400, 250),
      (15, 'Rule Breaker', 900, 550),
    ]);
    tiers('weekly_bonus', 'Collect # weekly bonuses.', AchievementCategory.operations, counter(StatKeys.weeklyBonuses), const [
      (1, 'Paid in Full', 200, 100),
      (5, 'Regular Contractor', 800, 400),
    ]);
    tiers('escort_wave', 'Reach wave # in Escort.', AchievementCategory.operations, record(StatKeys.modeBestWave('escort')), const [
      (5, 'Bodyguard', 200, 120),
      (10, 'Convoy Chief', 600, 350),
      (20, 'Last Evac', 1500, 900),
    ]);
    const maps = [
      ('compound', 'Compound'),
      ('street', 'Dead Street'),
      ('hospital', 'Ward 13'),
      ('forest', 'Blackwood'),
    ];
    for (final m in maps) {
      add('map_${m.$1}_10', '${m.$2} Veteran', 'Reach wave 10 on ${m.$2}.', AchievementCategory.operations,
          record(StatKeys.mapBestWave(m.$1)), 10, 250, 150);
      add('map_${m.$1}_20', '${m.$2} Legend', 'Reach wave 20 on ${m.$2}.', AchievementCategory.operations,
          record(StatKeys.mapBestWave(m.$1)), 20, 800, 500);
    }

    // SPECIAL & PROGRESSION extras (16)
    tiers('perks', 'Pick # run perks.', AchievementCategory.special, counter(StatKeys.perksTaken), const [
      (10, 'Adapting', 60, 30),
      (50, 'Evolving', 200, 120),
      (150, 'Optimized', 500, 300),
      (400, 'Perfect Build', 1200, 700),
    ]);
    tiers('pickups', 'Collect # drops.', AchievementCategory.special, counter(StatKeys.pickupsCollected), const [
      (10, 'Looter', 50, 30),
      (50, 'Hoarder', 150, 90),
      (200, 'Supply Runner', 450, 280),
      (500, 'Quartermaster', 1000, 600),
    ]);
    tiers('barrels', 'Blow up # barrels.', AchievementCategory.special, counter(StatKeys.barrelsExploded), const [
      (5, 'Hot Stuff', 60, 30),
      (25, 'Powder Keg', 250, 150),
      (100, 'Pyromaniac', 800, 500),
    ]);
    tiers('streak_x', 'Get a # kill streak.', AchievementCategory.special, record(StatKeys.bestKillStreak), const [
      (100, 'Massacre', 900, 550),
      (200, 'Extinction Streak', 2000, 1200),
    ]);
    tiers('login', 'Log in # days in a row.', AchievementCategory.progression, const MetricRef(Metric.loginStreak), const [
      (3, 'Regular', 100, 50),
      (7, 'Dedicated', 400, 200),
    ]);
    tiers('locker', 'Own # cosmetic items.', AchievementCategory.progression, const MetricRef(Metric.cosmeticsOwned), const [
      (5, 'Dress Up', 150, 80),
      (15, 'Fashion Victim', 600, 300),
      (30, 'Wardrobe of the Dead', 1500, 800),
    ]);

    // New firearms (6)
    for (final w in const [WeaponId.crossbow, WeaponId.flamethrower, WeaponId.sniper]) {
      final n = _title(WeaponConfig.defs[w]!.name);
      add('weapon_${w.name}_100', '$n Initiate', 'Kill 100 infected with the $n.', AchievementCategory.weapons,
          MetricRef(Metric.weaponKills, weapon: w), 100, 120, 70);
      add('weapon_${w.name}_1000', '$n Virtuoso', 'Kill 1,000 infected with the $n.', AchievementCategory.weapons,
          MetricRef(Metric.weaponKills, weapon: w), 1000, 700, 450);
    }

    return out;
  }

  static String _title(String upper) => upper
      .toLowerCase()
      .split(' ')
      .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
      .join(' ');

  static String _plural(String upper) {
    final t = _title(upper);
    return t.endsWith('s') ? t : '${t}s';
  }
}
