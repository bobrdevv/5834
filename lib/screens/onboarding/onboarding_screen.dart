import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../app_core/app_constants/app_assets.dart';
import '../../app_core/app_constants/app_routes.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../di.dart';
import '../../repositories/save_repository.dart';
import '../../widgets/components/app_background.dart';
import '../../widgets/components/app_button.dart';
import 'onboarding_cubit/onboarding_cubit.dart';
import 'onboarding_cubit/onboarding_state.dart';

const _pages = [
  _OnbPage(eyebrow: AppTexts.onb1Eyebrow, title: AppTexts.onb1Title, body: AppTexts.onb1Body, heroAsset: AppAssets.sub1),
  _OnbPage(eyebrow: AppTexts.onb2Eyebrow, title: AppTexts.onb2Title, body: AppTexts.onb2Body, heroAsset: AppAssets.chest),
  _OnbPage(eyebrow: AppTexts.onb3Eyebrow, title: AppTexts.onb3Title, body: AppTexts.onb3Body, heroAsset: AppAssets.compass),
];

class _OnbPage {
  const _OnbPage({required this.eyebrow, required this.title, required this.body, required this.heroAsset});
  final String eyebrow, title, body, heroAsset;
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  static const String routeName = AppRoutes.onboarding;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(di<SaveRepository>()),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView();
  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView> {
  late PageController _pageCtrl;

  @override
  void initState() {
    super.initState();
    _pageCtrl = PageController();
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  Future<void> _complete(BuildContext context) async {
    final router = GoRouter.of(context);
    await context.read<OnboardingCubit>().complete();
    if (!mounted) return;
    router.go(AppRoutes.explore);
  }

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.of(context).disableAnimations;
    return Scaffold(
      backgroundColor: AppColors.base.abyss,
      body: AppBackground(
      reduced: reduced,
      child: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          return SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (state.page < 2)
                        TextButton(
                          onPressed: () => _complete(context),
                          child: Text(AppTexts.skip,
                            style: context.textStyles.body.semi.copyWith(color: AppColors.base.inkSoft)),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageCtrl,
                    onPageChanged: (p) => context.read<OnboardingCubit>().setPage(p),
                    itemCount: 3,
                    itemBuilder: (_, i) => _PageContent(page: _pages[i], reduced: reduced),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(3, (i) => _Dot(active: i == state.page)),
                      ),
                      const SizedBox(height: 24),
                      AppButton(
                        title: state.page == 2 ? AppTexts.startDiving : AppTexts.next,
                        width: double.infinity,
                        onTap: () {
                          if (state.page == 2) {
                            _complete(context);
                          } else {
                            context.read<OnboardingCubit>().nextPage();
                            _pageCtrl.nextPage(
                              duration: reduced ? Duration.zero : const Duration(milliseconds: 350),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ),
    );
  }
}

class _PageContent extends StatelessWidget {
  const _PageContent({required this.page, required this.reduced});
  final _OnbPage page;
  final bool reduced;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          reduced
              ? Image.asset(page.heroAsset, height: 220)
              : TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.62, end: 1.0),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOut,
                  builder: (_, v, child) => Transform.scale(scale: v, child: child),
                  child: Image.asset(page.heroAsset, height: 220),
                ),
          const SizedBox(height: 32),
          Text(
            page.eyebrow.toUpperCase(),
            style: context.textStyles.body.eyebrow.copyWith(color: AppColors.brand.cyan),
          ),
          const SizedBox(height: 10),
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: context.textStyles.display.hXl.copyWith(color: AppColors.base.ink),
          ),
          const SizedBox(height: 12),
          Text(
            page.body,
            textAlign: TextAlign.center,
            style: context.textStyles.body.regular.copyWith(color: AppColors.base.inkSoft),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.active});
  final bool active;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: active ? 20 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: active ? AppColors.brand.cyan : AppColors.base.line,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
