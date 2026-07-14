import 'dart:math' as math;
import '../app_core/app_constants/test_mode.dart';
import '../app_core/models/dive_result.dart';
import 'catalog.dart';
import 'rng.dart';

DiveResult resolveDive({
  required ZoneModel zone,
  required Map<String, int> upgrades,
  required Map<String, int> collectionCounts,
  required int diveIndex,
  String? forcedEventId,
}) {
  if (kTestMode) return _testDive(zone, collectionCounts, diveIndex);

  final sonar   = upgrades['sonar']   ?? 1;
  final cargo   = upgrades['cargo']   ?? 1;
  final scanner = upgrades['scanner'] ?? 1;
  final hull    = upgrades['hull']    ?? 1;

  final seedStr = '${todayKey()}|${zone.id}|$diveIndex|$sonar';
  final rand = mulberry32(hashSeed(seedStr));

  final count = 2 + ((cargo - 1) ~/ 2);

  final reach = math.min(1.0, 0.40 + (hull - 1) * 0.075 + rand() * 0.14);
  final depth = (zone.dmin + (zone.dmax - zone.dmin) * reach).round();

  EventModel? event;
  if (forcedEventId != null) {
    event = kEvents[forcedEventId];
  } else {
    final evChance = 0.10 + (scanner - 1) * 0.045;
    if (rand() < evChance) {
      final eligible = kEvents.values
          .where((e) => e.minTier <= zone.tier)
          .toList();
      if (eligible.isNotEmpty) {
        final idx = (rand() * eligible.length).floor();
        event = eligible[idx];
      }
    }
  }

  final drops = <DroppedItem>[];

  if (event != null) {
    final bonusDrop = _weightedPick(zone.pool, sonar, rand, minOrder: event.rewardOrder);
    if (bonusDrop != null) {
      final isNew = (collectionCounts[bonusDrop.id] ?? 0) == 0;
      drops.add(DroppedItem(item: bonusDrop, isNew: isNew));
    }
  }

  for (int i = 0; i < count; i++) {
    final item = _weightedPick(zone.pool, sonar, rand);
    if (item != null) {
      final isNew = (collectionCounts[item.id] ?? 0) == 0;
      drops.add(DroppedItem(item: item, isNew: isNew));
    }
  }

  int pearls = 0;
  int frags = 0;

  for (final drop in drops) {
    if (drop.item.isFrag) {
      frags++;
    } else {
      final bonus = drop.isNew ? (drop.item.pearls * 0.5).round() : 0;
      pearls += drop.item.pearls + bonus;
    }
  }
  pearls += 10 + zone.tier * 6;

  final gems = drops.any((d) => d.item.id == 'gem') ? 1 : 0;

  return DiveResult(
    items: drops,
    pearls: pearls,
    frags: frags,
    depth: depth,
    zoneId: zone.id,
    event: event,
    gems: gems,
  );
}

DiveResult _testDive(
  ZoneModel zone,
  Map<String, int> collectionCounts,
  int diveIndex,
) {
  final drops = zone.pool
      .map((id) => kItems[id])
      .whereType<ItemModel>()
      .map((item) => DroppedItem(
            item: item,
            isNew: (collectionCounts[item.id] ?? 0) == 0,
          ))
      .toList();

  int pearls = 0;
  int frags = 0;
  for (final drop in drops) {
    if (drop.item.isFrag) {
      frags++;
    } else {
      final bonus = drop.isNew ? (drop.item.pearls * 0.5).round() : 0;
      pearls += drop.item.pearls + bonus;
    }
  }
  pearls += 10 + zone.tier * 6;

  final eligibleEvents =
      kEvents.values.where((e) => e.minTier <= zone.tier).toList();
  final event = eligibleEvents.isNotEmpty
      ? eligibleEvents[diveIndex % eligibleEvents.length]
      : null;

  return DiveResult(
    items: drops,
    pearls: pearls,
    frags: frags,
    depth: zone.dmax,
    zoneId: zone.id,
    event: event,
    gems: drops.any((d) => d.item.id == 'gem') ? 1 : 0,
  );
}

ItemModel? _weightedPick(
  List<String> pool,
  int sonarLvl,
  double Function() rand, {
  int minOrder = 0,
}) {
  final eligible = pool
      .map((id) => kItems[id])
      .whereType<ItemModel>()
      .where((item) => (kRarities[item.rarity]?.order ?? 0) >= minOrder)
      .toList();

  if (eligible.isEmpty) {
    final fallback = pool.map((id) => kItems[id]).whereType<ItemModel>().toList();
    if (fallback.isEmpty) return null;
    final idx = (rand() * fallback.length).floor();
    return fallback[idx];
  }

  final weights = eligible.map((item) {
    final r = kRarities[item.rarity]!;
    return r.weight * (1 + (sonarLvl - 1) * 0.14 * r.order);
  }).toList();
  final totalWeight = weights.fold(0.0, (sum, w) => sum + w);

  double pick = rand() * totalWeight;
  for (int i = 0; i < eligible.length; i++) {
    pick -= weights[i];
    if (pick <= 0) return eligible[i];
  }
  return eligible.last;
}

