import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../app_core/app_constants/app_texts.dart';
import 'loading_state.dart';

class LoadingCubit extends Cubit<LoadingState> {
  LoadingCubit() : super(const LoadingState.loading(progress: 0.0, stageLabel: AppTexts.loadingStage0));

  static const _stages = [
    AppTexts.loadingStage0,
    AppTexts.loadingStage1,
    AppTexts.loadingStage2,
    AppTexts.loadingStage3,
  ];

  void startLoading(Future<void> Function() onComplete) {
    const intervalMs = 600;
    int step = 0;
    Timer.periodic(const Duration(milliseconds: intervalMs), (timer) {
      step++;
      final progress = (step / 4).clamp(0.0, 1.0);
      final label = _stages[(step - 1).clamp(0, 3)];
      if (step >= 4) {
        timer.cancel();
        emit(const LoadingState.done());
        onComplete();
      } else {
        emit(LoadingState.loading(progress: progress, stageLabel: label));
      }
    });
  }
}
