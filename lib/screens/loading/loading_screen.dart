import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app_core/app_constants/app_routes.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../app_core/models/game_state.dart';
import '../../app_navigation/navigation_extensions.dart';
import '../../di.dart';
import '../../repositories/save_repository.dart';
import '../../widgets/components/app_background.dart';
import '../../widgets/components/sub_hero.dart';
import 'loading_cubit/loading_cubit.dart';
import 'loading_cubit/loading_state.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});
  static const String routeName = AppRoutes.loading;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoadingCubit(),
      child: const _LoadingView(),
    );
  }
}

class _LoadingView extends StatefulWidget {
  const _LoadingView();
  @override
  State<_LoadingView> createState() => _LoadingViewState();
}

class _LoadingViewState extends State<_LoadingView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LoadingCubit>().startLoading(_onDone);
    });
  }

  Future<void> _onDone() async {
    if (!mounted) return;
    final repo = di<SaveRepository>();
    final state = await repo.load();
    if (!mounted) return;
    final onboarded = state is GameReady ? state.onboarded : false;
    context.safeGo(onboarded ? AppRoutes.explore : AppRoutes.onboarding);
  }

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.of(context).disableAnimations;
    return Scaffold(
      backgroundColor: AppColors.base.abyss,
      body: AppBackground(
      reduced: reduced,
      child: SafeArea(
        child: BlocBuilder<LoadingCubit, LoadingState>(
          builder: (context, state) {
            final progress = state is LoadingInProgress ? state.progress : 1.0;
            final label = state is LoadingInProgress ? state.stageLabel : AppTexts.loadingStage3;
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SubHero(stage: 0, size: 160, reduced: reduced),
                const SizedBox(height: 32),
                ShaderMask(
                  shaderCallback: (bounds) => AppColors.gradients.wordmark.createShader(bounds),
                  child: Text(
                    AppTexts.platformAppName,
                    style: context.textStyles.display.wordmark.copyWith(color: AppColors.base.white),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  AppTexts.deepSeaLoot,
                  style: context.textStyles.body.eyebrow.copyWith(color: AppColors.brand.cyan),
                ),
                const SizedBox(height: 48),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(label, style: context.textStyles.body.regular.copyWith(color: AppColors.base.inkSoft)),
                          Text('${(progress * 100).round()}%',
                            style: context.textStyles.display.num(13).copyWith(color: AppColors.brand.cyan)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      _ProgressBar(progress: progress, reduced: reduced),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.progress, required this.reduced});
  final double progress;
  final bool reduced;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: SizedBox(
        height: 4,
        child: Stack(
          children: [
            Container(color: AppColors.base.mid),
            FractionallySizedBox(
              widthFactor: progress,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.brand.cyanDim, AppColors.brand.cyan],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
