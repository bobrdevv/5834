import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:anglera/app_core/models/game_state.dart';
import 'package:anglera/data/rng.dart';
import 'package:anglera/repositories/save_repository.dart';
import 'package:anglera/screens/profile/profile_cubit/profile_cubit.dart';
import 'package:anglera/screens/profile/profile_cubit/profile_state.dart';
import 'package:anglera/screens/tab_shell/game_cubit/game_cubit.dart';
import 'package:anglera/services/avatar_service.dart';

class MockSaveRepository extends Mock implements SaveRepository {}

class MockAvatarService extends Mock implements AvatarService {}

GameReady get _readyState => GameReady(
  pearls: 0, gems: 0, pirateFrags: 0, bermudaFrags: 0,
  onboarded: true, reducedMotion: false,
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
  late MockAvatarService avatarService;
  late GameCubit gameCubit;
  late ProfileCubit cubit;

  setUp(() async {
    repo = MockSaveRepository();
    avatarService = MockAvatarService();
    when(() => repo.load()).thenAnswer((_) async => _readyState);
    when(() => repo.save(any())).thenAnswer((_) async {});
    gameCubit = GameCubit(repo);
    await gameCubit.init();
    cubit = ProfileCubit(gameCubit: gameCubit, avatarService: avatarService);
  });

  test('pickAvatar success stores path in game state', () async {
    when(() => avatarService.pickAvatar(
          fromCamera: false,
          previousPath: any(named: 'previousPath'),
        )).thenAnswer((_) async => const AvatarPicked('/docs/avatar_1.jpg'));

    await cubit.pickAvatar(fromCamera: false);

    expect((gameCubit.state as GameReady).avatarPath, '/docs/avatar_1.jpg');
    expect(cubit.state, const ProfileState.idle());
  });

  test('pickAvatar permission denied emits permissionDenied then idle', () async {
    when(() => avatarService.pickAvatar(
          fromCamera: true,
          previousPath: any(named: 'previousPath'),
        )).thenAnswer((_) async => const AvatarPermissionDenied());

    final emitted = <ProfileState>[];
    final sub = cubit.stream.listen(emitted.add);

    await cubit.pickAvatar(fromCamera: true);
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();

    expect(emitted, contains(const ProfileState.permissionDenied()));
    expect(cubit.state, const ProfileState.idle());
    expect((gameCubit.state as GameReady).avatarPath, null);
  });

  test('pickAvatar cancelled leaves state untouched', () async {
    when(() => avatarService.pickAvatar(
          fromCamera: false,
          previousPath: any(named: 'previousPath'),
        )).thenAnswer((_) async => const AvatarCancelled());

    await cubit.pickAvatar(fromCamera: false);

    expect((gameCubit.state as GameReady).avatarPath, null);
    expect(cubit.state, const ProfileState.idle());
  });
}
