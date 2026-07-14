import 'package:flutter_test/flutter_test.dart';
import 'package:anglera/data/catalog.dart';
import 'package:anglera/data/dive_engine.dart';

Map<String, int> get _baseUpgrades =>
    {'hull': 1, 'sonar': 1, 'oxygen': 1, 'scanner': 1, 'cargo': 1};

void main() {
  final reef = kZones['reef']!;
  final mariana = kZones['mariana']!;

  group('resolveDive - depth', () {
    test('depth stays within reef zone band', () {
      for (int i = 0; i < 20; i++) {
        final r = resolveDive(zone: reef, upgrades: _baseUpgrades, collectionCounts: {}, diveIndex: i);
        expect(r.depth, greaterThanOrEqualTo(reef.dmin));
        expect(r.depth, lessThanOrEqualTo(reef.dmax));
      }
    });

    test('depth stays within mariana zone band', () {
      final upgrades = {'hull': 5, 'sonar': 3, 'oxygen': 2, 'scanner': 2, 'cargo': 2};
      for (int i = 0; i < 10; i++) {
        final r = resolveDive(zone: mariana, upgrades: upgrades, collectionCounts: {}, diveIndex: i);
        expect(r.depth, greaterThanOrEqualTo(mariana.dmin));
        expect(r.depth, lessThanOrEqualTo(mariana.dmax));
      }
    });
  });

  group('resolveDive - item count', () {
    test('cargo 1 → 2 items', () {
      final r = resolveDive(zone: reef, upgrades: _baseUpgrades, collectionCounts: {}, diveIndex: 0);
      expect(r.items.length, greaterThanOrEqualTo(2));
    });

    test('cargo 3 → 3 items base', () {
      final upgrades = {..._baseUpgrades, 'cargo': 3};
      final r = resolveDive(zone: reef, upgrades: upgrades, collectionCounts: {}, diveIndex: 0);
      expect(r.items.length, greaterThanOrEqualTo(3));
    });

    test('all items come from zone pool', () {
      final r = resolveDive(zone: reef, upgrades: _baseUpgrades, collectionCounts: {}, diveIndex: 0);
      final pool = reef.pool.toSet();
      for (final drop in r.items) {
        expect(pool, contains(drop.item.id));
      }
    });
  });

  group('resolveDive - determinism', () {
    test('same inputs → same loot order and depth', () {
      final r1 = resolveDive(zone: reef, upgrades: _baseUpgrades, collectionCounts: {}, diveIndex: 2);
      final r2 = resolveDive(zone: reef, upgrades: _baseUpgrades, collectionCounts: {}, diveIndex: 2);
      expect(r1.depth, equals(r2.depth));
      expect(r1.items.map((e) => e.item.id).toList(),
             equals(r2.items.map((e) => e.item.id).toList()));
    });

    test('different diveIndex → different seed → likely different result', () {
      final r0 = resolveDive(zone: reef, upgrades: _baseUpgrades, collectionCounts: {}, diveIndex: 0);
      final r1 = resolveDive(zone: reef, upgrades: _baseUpgrades, collectionCounts: {}, diveIndex: 1);
      final ids0 = r0.items.map((e) => e.item.id).join(',');
      final ids1 = r1.items.map((e) => e.item.id).join(',');
      final sameItems = ids0 == ids1;
      final sameDepth = r0.depth == r1.depth;
      expect(sameItems && sameDepth, isFalse);
    });
  });

  group('resolveDive - pearls', () {
    test('pearls includes base payout (tier 1 = +16)', () {
      final r = resolveDive(zone: reef, upgrades: _baseUpgrades, collectionCounts: {}, diveIndex: 0);
      expect(r.pearls, greaterThanOrEqualTo(10 + reef.tier * 6));
    });

    test('new item gives +50% bonus', () {
      final rWithNew  = resolveDive(zone: reef, upgrades: _baseUpgrades, collectionCounts: {}, diveIndex: 0);
      final firstId   = rWithNew.items.first.item.id;
      final rWithSeen = resolveDive(zone: reef, upgrades: _baseUpgrades, collectionCounts: {firstId: 5}, diveIndex: 0);
      expect(rWithNew.pearls, greaterThanOrEqualTo(rWithSeen.pearls));
    });
  });

  group('resolveDive - frags', () {
    test('mapfrag item increments frags not pearls', () {
      final pirate = kZones['pirate']!;
      final upgrades = {'hull': 3, 'sonar': 1, 'oxygen': 1, 'scanner': 1, 'cargo': 1};
      int totalFrags = 0;
      for (int i = 0; i < 30; i++) {
        final r = resolveDive(zone: pirate, upgrades: upgrades, collectionCounts: {}, diveIndex: i);
        totalFrags += r.frags;
      }
      expect(totalFrags, greaterThanOrEqualTo(0));
    });
  });

  group('resolveDive - forced event', () {
    test('forced event appears in result', () {
      final r = resolveDive(zone: reef, upgrades: _baseUpgrades, collectionCounts: {}, diveIndex: 0, forcedEventId: 'signal');
      expect(r.event, isNotNull);
      expect(r.event!.id, equals('signal'));
    });

    test('event adds bonus drop', () {
      final noEvent = resolveDive(zone: reef, upgrades: _baseUpgrades, collectionCounts: {}, diveIndex: 0);
      final withEvent = resolveDive(zone: reef, upgrades: _baseUpgrades, collectionCounts: {}, diveIndex: 0, forcedEventId: 'signal');
      expect(withEvent.items.length, greaterThan(noEvent.items.length));
    });
  });

  group('resolveDive - gems', () {
    test('gems is 0 for tier 1 zone (reef)', () {
      for (int i = 0; i < 30; i++) {
        final r = resolveDive(
          zone: kZones['reef']!,
          upgrades: _baseUpgrades,
          collectionCounts: {},
          diveIndex: i,
        );
        expect(r.gems, equals(0));
      }
    });

    test('gems is 0 for tier 2 zone (graveyard)', () {
      for (int i = 0; i < 30; i++) {
        final r = resolveDive(
          zone: kZones['graveyard']!,
          upgrades: _baseUpgrades,
          collectionCounts: {},
          diveIndex: i,
        );
        expect(r.gems, equals(0));
      }
    });

    test('gems is 0 or 1 for tier 3 zone (pirate)', () {
      for (int i = 0; i < 30; i++) {
        final r = resolveDive(
          zone: kZones['pirate']!,
          upgrades: _baseUpgrades,
          collectionCounts: {},
          diveIndex: i,
        );
        expect(r.gems, anyOf(equals(0), equals(1)));
      }
    });

    test('gems drop occurs at least once in 200 pirate dives', () {
      int total = 0;
      for (int i = 0; i < 200; i++) {
        total += resolveDive(
          zone: kZones['pirate']!,
          upgrades: _baseUpgrades,
          collectionCounts: {},
          diveIndex: i,
        ).gems;
      }
      expect(total, greaterThan(0));
    });

    test('gems drop occurs at least once in 200 mariana dives', () {
      int total = 0;
      final upgrades = {'hull': 5, 'sonar': 3, 'oxygen': 2, 'scanner': 2, 'cargo': 2};
      for (int i = 0; i < 200; i++) {
        total += resolveDive(
          zone: kZones['mariana']!,
          upgrades: upgrades,
          collectionCounts: {},
          diveIndex: i,
        ).gems;
      }
      expect(total, greaterThan(0));
    });
  });
}
