import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../app_core/models/game_state.dart';
import '../../../services/avatar_service.dart';
import '../../tab_shell/game_cubit/game_cubit.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({required GameCubit gameCubit, required AvatarService avatarService})
      : _gameCubit = gameCubit,
        _avatarService = avatarService,
        super(const ProfileState.idle());

  final GameCubit _gameCubit;
  final AvatarService _avatarService;

  Future<void> pickAvatar({required bool fromCamera}) async {
    if (state is ProfilePicking) return;
    emit(const ProfileState.picking());
    final gameState = _gameCubit.state;
    final previousPath = gameState is GameReady ? gameState.avatarPath : null;
    final result = await _avatarService.pickAvatar(
      fromCamera: fromCamera,
      previousPath: previousPath,
    );
    switch (result) {
      case AvatarPicked(:final path):
        await _gameCubit.setAvatarPath(path);
        emit(const ProfileState.idle());
      case AvatarPermissionDenied():
        emit(const ProfileState.permissionDenied());
        emit(const ProfileState.idle());
      case AvatarCancelled():
        emit(const ProfileState.idle());
    }
  }

  Future<void> openSystemSettings() => _avatarService.openSystemSettings();
}
