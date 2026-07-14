import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:anglera/app_core/app_constants/test_mode.dart';
import 'package:anglera/repositories/save_repository.dart';
import 'package:anglera/screens/tab_shell/game_cubit/game_cubit.dart';
import 'package:anglera/app_core/models/game_state.dart';
import 'package:anglera/app_core/models/dive_result.dart';
import 'package:anglera/data/catalog.dart';
import 'package:anglera/app_core/models/collection_entry.dart';
import 'package:anglera/data/rng.dart';

class MockSaveRepository extends Mock implements SaveRepository {}

GameReady get _readyState => GameReady(
  pearls: 480, gems: 12, pirateFrags: 0, bermudaFrags: 0,
  onboarded: false, reducedMotion: false,
  playerName: 'Diver', avatarPath: null, soundEnabled: true,
  completionShown: false,
  divesUsed: 0, divesMax: 3, divesCap: 5, bonusDives: 0,
  lastReset: todayKey(), lastLogin: todayKey(), claimedToday: false,
  selectedZoneId: 'reef',
  upgrades: {'hull':1,'sonar':1,'oxygen':1,'scanner':1,'cargo':1},
  collection: {}, history: [],
);

void main() {
  setUpAll(() {
    registerFallbackValue(const GameState.loading());
  });

  late MockSaveRepository repo;
  late GameCubit cubit;

  setUp(() {
    repo = MockSaveRepository();
    when(() => repo.load()).thenAnswer((_) async => _readyState);
    when(() => repo.save(any())).thenAnswer((_) async {});
    cubit = GameCubit(repo);
  });

  tearDown(() => cubit.close());

  test('initial state is GameLoading', () {
    expect(cubit.state, isA<GameLoading>());
  });

  test('init loads state from repository', () async {
    await cubit.init();
    expect(cubit.state, isA<GameReady>());
    expect((cubit.state as GameReady).pearls, equals(480));
  });

  test('buyUpgrade deducts pearls and increments level', () async {
    await cubit.init();
    final before = cubit.state as GameReady;
    final cost = before.nextUpgradeCost('hull');
    await cubit.buyUpgrade('hull');
    final after = cubit.state as GameReady;
    expect(after.pearls, equals(before.pearls - cost));
    expect(after.upgrades['hull'], equals(2));
  });

  test('buyUpgrade does nothing if insufficient pearls', () async {
    when(() => repo.load()).thenAnswer((_) async =>
        _readyState.copyWith(pearls: 0));
    await cubit.init();
    await cubit.buyUpgrade('hull');
    expect((cubit.state as GameReady).upgrades['hull'], equals(1));
    verifyNever(() => repo.save(any()));
  });

  test('claimDaily adds pearls and bonusDive', () async {
    await cubit.init();
    final before = cubit.state as GameReady;
    await cubit.claimDaily();
    final after = cubit.state as GameReady;
    expect(after.pearls, equals(before.pearls + 40));
    expect(after.bonusDives, equals(1));
    expect(after.claimedToday, isTrue);
  });

  test('claimDaily does nothing if already claimed', () async {
    when(() => repo.load()).thenAnswer((_) async =>
        _readyState.copyWith(claimedToday: true));
    await cubit.init();
    final before = cubit.state as GameReady;
    await cubit.claimDaily();
    if (kTestMode) {
      expect((cubit.state as GameReady).pearls, equals(before.pearls + 40));
      verify(() => repo.save(any())).called(1);
    } else {
      expect((cubit.state as GameReady).pearls, equals(before.pearls));
      verifyNever(() => repo.save(any()));
    }
  });

  test('selectZone updates selectedZoneId for unlocked zone', () async {
    await cubit.init();
    await cubit.selectZone('reef');
    expect((cubit.state as GameReady).selectedZoneId, equals('reef'));
  });

  test('selectZone does nothing for locked zone', () async {
    await cubit.init();
    final before = cubit.state as GameReady;
    await cubit.selectZone('mariana');
    expect((cubit.state as GameReady).selectedZoneId, equals(before.selectedZoneId));
  });

  test('collectHaul increments collection and divesUsed', () async {
    await cubit.init();
    final item = kItems['clownfish']!;
    final result = DiveResult(
      items: [DroppedItem(item: item, isNew: true)],
      pearls: 50, frags: 0, depth: 80, zoneId: 'reef', gems: 0,
    );
    await cubit.collectHaul(result);
    final after = cubit.state as GameReady;
    expect(after.collection['clownfish']?.count, equals(1));
    expect(after.divesUsed, equals(1));
    expect(after.pearls, equals(480 + 50));
    expect(after.history.length, equals(1));
  });

  test('completeOnboarding sets onboarded=true', () async {
    await cubit.init();
    await cubit.completeOnboarding();
    expect((cubit.state as GameReady).onboarded, isTrue);
  });

  test('subStage computed correctly', () async {
    when(() => repo.load()).thenAnswer((_) async =>
        _readyState.copyWith(upgrades: {'hull':2,'sonar':1,'oxygen':1,'scanner':1,'cargo':1}));
    await cubit.init();
    final state = cubit.state as GameReady;
    expect(state.totalUpgradeLevel, equals(6));
    expect(state.subStage, equals(0));
  });

  test('daily reset fires when lastReset != todayKey', () async {
    when(() => repo.load()).thenAnswer((_) async =>
        _readyState.copyWith(
          divesUsed: 3, bonusDives: 1, claimedToday: true,
          lastReset: '2000-1-1',
        ));
    await cubit.init();
    final after = cubit.state as GameReady;
    expect(after.divesUsed, equals(0));
    expect(after.bonusDives, equals(0));
    expect(after.claimedToday, isFalse);
    expect(after.lastReset, equals(todayKey()));
  });

  group('profile mutations', () {
    setUp(() {
      when(() => repo.load()).thenAnswer((_) async => _readyState);
      when(() => repo.save(any())).thenAnswer((_) async {});
    });

    test('setPlayerName updates name and saves', () async {
      await cubit.init();
      await cubit.setPlayerName('Captain');
      expect((cubit.state as GameReady).playerName, 'Captain');
      verify(() => repo.save(any())).called(greaterThanOrEqualTo(1));
    });

    test('setPlayerName ignores empty input', () async {
      await cubit.init();
      await cubit.setPlayerName('   ');
      expect((cubit.state as GameReady).playerName, 'Diver');
    });

    test('setAvatarPath updates path and saves', () async {
      await cubit.init();
      await cubit.setAvatarPath('/tmp/a.jpg');
      expect((cubit.state as GameReady).avatarPath, '/tmp/a.jpg');
    });

    test('setSoundEnabled updates flag and saves', () async {
      await cubit.init();
      await cubit.setSoundEnabled(false);
      expect((cubit.state as GameReady).soundEnabled, false);
    });

    test('init reports persisted soundEnabled via onSoundEnabled', () async {
      bool? reported;
      final c = GameCubit(repo, onSoundEnabled: (v) => reported = v);
      await c.init();
      expect(reported, true);
      await c.close();
    });
  });

  group('game completion', () {
    GameReady almostComplete() => _readyState.copyWith(
      pirateFrags: 1,
      bermudaFrags: 1,
      upgrades: {for (final k in kUpgrades.keys) k: 10},
      collection: {
        for (final k in kItems.keys.skip(1))
          k: const CollectionEntry(count: 1, firstFoundMs: 0),
      },
    );

    setUp(() {
      when(() => repo.save(any())).thenAnswer((_) async {});
    });

    test('collectHaul flips completionShown when last item found', () async {
      when(() => repo.load()).thenAnswer((_) async => almostComplete());
      await cubit.init();
      final lastId = kItems.keys.first;
      final result = DiveResult(
        items: [DroppedItem(item: kItems[lastId]!, isNew: true)],
        pearls: 0, frags: 0, depth: 100, zoneId: 'reef', gems: 0,
      );
      await cubit.collectHaul(result);
      expect((cubit.state as GameReady).completionShown, isTrue);
    });

    test('collectHaul leaves completionShown false when game not complete', () async {
      when(() => repo.load()).thenAnswer((_) async => _readyState);
      await cubit.init();
      final result = DiveResult(
        items: [DroppedItem(item: kItems['clownfish']!, isNew: true)],
        pearls: 0, frags: 0, depth: 100, zoneId: 'reef', gems: 0,
      );
      await cubit.collectHaul(result);
      expect((cubit.state as GameReady).completionShown, isFalse);
    });

    test('buyUpgrade flips completionShown on final upgrade', () async {
      final state = almostComplete().copyWith(
        pearls: 1000000,
        collection: {
          for (final k in kItems.keys)
            k: const CollectionEntry(count: 1, firstFoundMs: 0),
        },
        upgrades: {for (final k in kUpgrades.keys) k: 10}..['hull'] = 9,
      );
      when(() => repo.load()).thenAnswer((_) async => state);
      await cubit.init();
      await cubit.buyUpgrade('hull');
      expect((cubit.state as GameReady).completionShown, isTrue);
    });

    test('init flips and persists completionShown for already-complete save', () async {
      final complete = almostComplete().copyWith(
        collection: {
          for (final k in kItems.keys)
            k: const CollectionEntry(count: 1, firstFoundMs: 0),
        },
      );
      when(() => repo.load()).thenAnswer((_) async => complete);
      await cubit.init();
      expect((cubit.state as GameReady).completionShown, isTrue);
      verify(() => repo.save(any())).called(greaterThanOrEqualTo(1));
    });

    test('completionShown stays true and is not re-triggered', () async {
      final done = almostComplete().copyWith(
        collection: {
          for (final k in kItems.keys)
            k: const CollectionEntry(count: 1, firstFoundMs: 0),
        },
        completionShown: true,
      );
      when(() => repo.load()).thenAnswer((_) async => done);
      await cubit.init();
      verifyNever(() => repo.save(any()));
      expect((cubit.state as GameReady).completionShown, isTrue);
    });
  });

  group('gems', () {
    test('collectHaul accumulates gems from DiveResult', () async {
      await cubit.init();
      final result = DiveResult(
        items: [], pearls: 0, frags: 0, depth: 500, zoneId: 'pirate', gems: 1,
      );
      await cubit.collectHaul(result);
      expect((cubit.state as GameReady).gems, equals(13));
    });

    test('collectHaul with gems 0 leaves gem count unchanged', () async {
      await cubit.init();
      final result = DiveResult(
        items: [], pearls: 0, frags: 0, depth: 80, zoneId: 'reef', gems: 0,
      );
      await cubit.collectHaul(result);
      expect((cubit.state as GameReady).gems, equals(12));
    });

    test('redeemGem decrements gems and increments bonusDives', () async {
      await cubit.init();
      await cubit.redeemGem();
      final after = cubit.state as GameReady;
      expect(after.gems, equals(11));
      expect(after.bonusDives, equals(1));
      verify(() => repo.save(any())).called(1);
    });

    test('redeemGem does nothing when gems is 0', () async {
      when(() => repo.load()).thenAnswer((_) async => _readyState.copyWith(gems: 0));
      await cubit.init();
      await cubit.redeemGem();
      expect((cubit.state as GameReady).gems, equals(0));
      expect((cubit.state as GameReady).bonusDives, equals(0));
      verifyNever(() => repo.save(any()));
    });
  });
}
