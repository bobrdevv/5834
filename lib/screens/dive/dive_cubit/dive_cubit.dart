import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../app_core/models/dive_result.dart';
import '../../../screens/tab_shell/game_cubit/game_cubit.dart';
import 'dive_state.dart';

class DiveCubit extends Cubit<DiveState> {
  DiveCubit({required this.gameCubit, required DiveResult initialResult})
      : super(const DiveState.idle()) {
    _startDescent(initialResult);
  }

  final GameCubit gameCubit;

  void _startDescent(DiveResult result) {
    emit(DiveState.descent(
        targetDepth: result.depth, progress: 0.0, result: result));
  }

  void updateProgress(double p) {
    final s = state;
    if (s is DiveDescent) {
      emit(DiveState.descent(
          targetDepth: s.targetDepth, progress: p, result: s.result));
    }
  }

  void onDescentComplete() {
    final s = state;
    if (s is! DiveDescent) return;
    final result = s.result;
    if (result.event != null) {
      emit(DiveState.event(event: result.event!, result: result));
    } else {
      emit(DiveState.reveal(result: result, collected: false));
    }
  }

  void acknowledgeEvent() {
    final s = state;
    if (s is DiveEvent) {
      emit(DiveState.reveal(result: s.result, collected: false));
    }
  }

  Future<void> collect() async {
    final s = state;
    if (s is! DiveReveal || s.collected) return;
    emit(DiveState.reveal(result: s.result, collected: true));
    await gameCubit.collectHaul(s.result);
  }

  Future<void> diveAgain() async {
    final s = state;
    if (s is! DiveReveal) return;
    await gameCubit.collectHaul(s.result);
    final next = gameCubit.startDive();
    _startDescent(next);
  }
}
