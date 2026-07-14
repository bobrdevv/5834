import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app_core/app_constants/app_routes.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../app_core/models/dive_result.dart';
import '../../app_navigation/navigation_extensions.dart';
import '../../data/catalog.dart';
import '../../app_core/models/game_state.dart';
import '../../screens/tab_shell/game_cubit/game_cubit.dart';
import '../../utils/color_utils.dart';
import '../../widgets/components/app_background.dart';
import '../../widgets/components/app_button.dart';
import '../../widgets/components/depth_gauge.dart';
import '../../widgets/components/loot_card.dart';
import '../../widgets/components/pearl_icon.dart';
import '../../widgets/components/sonar_loader.dart';
import '../../widgets/components/sub_hero.dart';
import 'dive_cubit/dive_cubit.dart';
import 'dive_cubit/dive_state.dart';

class DiveScreen extends StatelessWidget {
  const DiveScreen({super.key, required this.result, required this.gameCubit});
  static const String routeName = AppRoutes.dive;
  final DiveResult result;
  final GameCubit gameCubit;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: gameCubit),
        BlocProvider(
          create: (_) => DiveCubit(gameCubit: gameCubit, initialResult: result),
        ),
      ],
      child: const _DiveView(),
    );
  }
}

class _DiveView extends StatelessWidget {
  const _DiveView();

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.of(context).disableAnimations;
    return BlocConsumer<DiveCubit, DiveState>(
      listener: (context, state) {
        if (state is DiveReveal && state.collected) {
          context.safePop();
        }
      },
      builder: (context, state) {
        return switch (state) {
          DiveIdle() => const _DescentView(
              progress: 0, targetDepth: 0, result: null, reduced: false),
          DiveDescent() => _DescentView(
              progress: state.progress,
              targetDepth: state.targetDepth,
              result: state.result,
              reduced: reduced),
          DiveEvent() => _EventView(event: state.event),
          DiveReveal() =>
            _RevealView(result: state.result, reduced: reduced),
        };
      },
    );
  }
}

class _DescentView extends StatefulWidget {
  const _DescentView({
    required this.progress,
    required this.targetDepth,
    required this.result,
    required this.reduced,
  });
  final double progress;
  final int targetDepth;
  final DiveResult? result;
  final bool reduced;

  @override
  State<_DescentView> createState() => _DescentViewState();
}

class _DescentViewState extends State<_DescentView>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: widget.reduced
          ? Duration.zero
          : const Duration(milliseconds: 2600),
    )
      ..addListener(() {
        context.read<DiveCubit>().updateProgress(_ctrl.value);
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          context.read<DiveCubit>().onDescentComplete();
        }
      });
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final depth = (widget.targetDepth * widget.progress).round();
    final gameState = context.read<GameCubit>().state;
    final stage = gameState is GameReady ? gameState.subStage : 0;
    return Scaffold(
      backgroundColor: AppColors.base.abyss,
      body: AppBackground(
        reduced: widget.reduced,
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                left: 16,
                top: 0,
                bottom: 0,
                child: widget.result != null
                    ? DepthGauge(
                        maxDepth: widget.result!.depth,
                        currentDepth: depth,
                        progress: widget.progress,
                      )
                    : const SizedBox.shrink(),
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: Duration.zero,
                      margin: EdgeInsets.only(top: widget.progress * 100),
                      child: Transform.rotate(
                        angle: widget.progress * 0.1,
                        child: SubHero(
                            stage: stage, size: 140, reduced: widget.reduced),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      AppTexts.depthLabel(depth),
                      style: context.textStyles.display
                          .num(48)
                          .copyWith(color: AppColors.brand.cyan),
                    ),
                    const SizedBox(height: 48),
                    SonarLoader(size: 100, reduced: widget.reduced),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EventView extends StatelessWidget {
  const _EventView({required this.event});
  final EventModel event;

  @override
  Widget build(BuildContext context) {
    final tintColor = ColorUtils.fromHex(event.tint);
    return Scaffold(
      backgroundColor: AppColors.base.abyss,
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: tintColor.withValues(alpha: 0.15),
                    border: Border.all(
                      color: tintColor.withValues(alpha: 0.45),
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      _EventImage(img: event.img, tintColor: tintColor, isGlow: event.id == 'ghostsub'),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.bolt, size: 14, color: tintColor),
                          const SizedBox(width: 4),
                          Text(
                            AppTexts.randomEvent,
                            style: context.textStyles.body.eyebrow
                                .copyWith(color: tintColor),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        event.name,
                        textAlign: TextAlign.center,
                        style: context.textStyles.display.hXl
                            .copyWith(color: AppColors.base.ink),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        event.desc,
                        textAlign: TextAlign.center,
                        style: context.textStyles.body.regular
                            .copyWith(color: AppColors.base.inkSoft),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                AppButton(
                  title: AppTexts.investigate,
                  onTap: () => context.read<DiveCubit>().acknowledgeEvent(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RevealView extends StatelessWidget {
  const _RevealView({required this.result, required this.reduced});
  final DiveResult result;
  final bool reduced;

  DroppedItem get _hero {
    return result.items.reduce((a, b) {
      final ao = kRarities[a.item.rarity]!.order;
      final bo = kRarities[b.item.rarity]!.order;
      return ao >= bo ? a : b;
    });
  }

  @override
  Widget build(BuildContext context) {
    final gameCubit = context.read<GameCubit>();
    final divesLeft = gameCubit.state is GameReady
        ? (gameCubit.state as GameReady).divesLeft
        : 0;
    final zone = kZones[result.zoneId];
    return Scaffold(
      backgroundColor: AppColors.base.abyss,
      body: AppBackground(
        reduced: reduced,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 16),
                Text(
                  AppTexts.expeditionComplete,
                  style: context.textStyles.display.hXl
                      .copyWith(color: AppColors.base.ink),
                ),
                Text(
                  AppTexts.diveDepthZoneLabel(
                      result.depth, zone?.name ?? result.zoneId),
                  style: context.textStyles.body.regular
                      .copyWith(color: AppColors.base.inkSoft),
                ),
                const SizedBox(height: 32),
                reduced
                    ? LootCard(drop: _hero, isHero: true, reduced: true)
                    : TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0.55, end: 1.0),
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.elasticOut,
                        builder: (_, v, child) =>
                            Transform.scale(scale: v, child: child),
                        child: LootCard(drop: _hero, isHero: true),
                      ),
                const SizedBox(height: 24),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: result.items
                        .where((d) => d != _hero)
                        .toList()
                        .asMap()
                        .entries
                        .map((e) {
                      final delay = e.key * 80;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: reduced
                            ? LootCard(drop: e.value)
                            : TweenAnimationBuilder<double>(
                                tween: Tween(begin: 0.0, end: 1.0),
                                duration:
                                    Duration(milliseconds: 300 + delay),
                                curve: Curves.easeOut,
                                builder: (_, v, child) =>
                                    Opacity(opacity: v, child: child),
                                child: LootCard(drop: e.value),
                              ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 24),
                _RewardsSummary(result: result),
                const SizedBox(height: 32),
                Row(
                  children: [
                    if (divesLeft > 0) ...[
                      Expanded(
                        child: AppButton(
                          title: AppTexts.diveAgain,
                          backgroundGradient: LinearGradient(colors: [
                            AppColors.brand.aqua,
                            AppColors.brand.cyan
                          ]),
                          onTap: () =>
                              context.read<DiveCubit>().diveAgain(),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      child: AppButton(
                        title: AppTexts.collectHaul,
                        onTap: () => context.read<DiveCubit>().collect(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RewardsSummary extends StatelessWidget {
  const _RewardsSummary({required this.result});
  final DiveResult result;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.base.mid.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.base.line),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(children: [
            const PearlIcon(size: 16),
            const SizedBox(width: 6),
            Text(
              AppTexts.pearlsGained(result.pearls),
              style: context.textStyles.display
                  .num(16)
                  .copyWith(color: AppColors.brand.gold),
            ),
          ]),
          Text(
            AppTexts.itemCountLabel(result.items.length),
            style: context.textStyles.body.semi
                .copyWith(color: AppColors.base.inkSoft),
          ),
          if (result.frags > 0)
            Text(
              AppTexts.fragsGained(result.frags),
              style: context.textStyles.body.semi
                  .copyWith(color: AppColors.brand.aqua),
            ),
        ],
      ),
    );
  }
}

class _EventImage extends StatelessWidget {
  const _EventImage({required this.img, required this.tintColor, required this.isGlow});
  final String img;
  final Color tintColor;
  final bool isGlow;

  @override
  Widget build(BuildContext context) {
    if (!isGlow) return Image.asset(img, height: 160);
    return SizedBox(
      height: 190,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ImageFiltered(
            imageFilter: ui.ImageFilter.blur(sigmaX: 22, sigmaY: 22),
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(tintColor.withValues(alpha: 0.88), BlendMode.srcATop),
              child: Image.asset(img, height: 160),
            ),
          ),
          ColorFiltered(
            colorFilter: ColorFilter.mode(tintColor.withValues(alpha: 0.18), BlendMode.srcATop),
            child: Image.asset(img, height: 160),
          ),
        ],
      ),
    );
  }
}
