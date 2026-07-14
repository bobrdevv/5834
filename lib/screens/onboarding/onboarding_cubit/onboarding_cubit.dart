import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../app_core/models/game_state.dart';
import '../../../repositories/save_repository.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._repo) : super(const OnboardingState());

  final SaveRepository _repo;

  void nextPage() => emit(state.copyWith(page: (state.page + 1).clamp(0, 2)));
  void setPage(int p) => emit(state.copyWith(page: p));

  Future<void> complete() async {
    final loaded = await _repo.load();
    if (loaded is! GameReady) return;
    await _repo.save(loaded.copyWith(onboarded: true));
  }
}
