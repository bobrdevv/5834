import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app_core/app_constants/app_routes.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_constants/upgrade_keys.dart';
import '../../utils/color_utils.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../app_navigation/navigation_extensions.dart';
import '../../data/catalog.dart';
import '../../screens/tab_shell/game_cubit/game_cubit.dart';
import '../../screens/tab_shell/tab_shell_screen.dart';
import '../../app_core/models/game_state.dart';
import '../../widgets/components/app_card.dart';
import '../../widgets/components/dive_button.dart';
import '../../widgets/components/sub_hero.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});
  static const String routeName = AppRoutes.explore;

  @override
  Widget build(BuildContext context) {
    return const _ExploreView();
  }
}

class _ExploreView extends StatelessWidget {
  const _ExploreView();

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.of(context).disableAnimations;
    return BlocBuilder<GameCubit, GameState>(
      builder: (context, gameState) {
        if (gameState is! GameReady) return const SizedBox.shrink();
        final zone = kZones[gameState.selectedZoneId]!;
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 94 + MediaQuery.of(context).padding.top)),
            SliverToBoxAdapter(
              child: Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(colors: [
                          ColorUtils.fromHex(zone.tint).withValues(alpha: 0.25),
                          AppColors.base.transparent,
                        ]),
                      ),
                    ),
                    SubHero(stage: gameState.subStage, size: 180, reduced: reduced),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    DiveButton(
                      divesLeft: gameState.divesLeft,
                      reduced: reduced,
                      onTap: () {
                        final gameCubit = context.read<GameCubit>();
                        final result = gameCubit.startDive();
                        context.safePush(AppRoutes.dive, extra: (result, gameCubit));
                      },
                    ),
                    const SizedBox(height: 12),
                    _DivePips(
                      used: gameState.divesUsed,
                      max: gameState.divesMax + gameState.bonusDives,
                      bonusStart: gameState.divesMax,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      gameState.divesLeft > 0
                          ? AppTexts.divesLeftLabel(gameState.divesLeft, gameState.divesMax + gameState.bonusDives)
                          : AppTexts.refillNote,
                      style: context.textStyles.body.regular.copyWith(color: AppColors.base.inkFaint),
                    ),
                    const SizedBox(height: 20),
                    _SpecCard(state: gameState),
                    const SizedBox(height: 12),
                    _ZoneStrip(zone: zone),
                    const SizedBox(height: 12),
                    _QuickStats(state: gameState),
                    SizedBox(height: 96 + MediaQuery.of(context).padding.bottom),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

}

class _DivePips extends StatelessWidget {
  const _DivePips({required this.used, required this.max, required this.bonusStart});
  final int used, max, bonusStart;

  static const _kMaxPips = 8;

  @override
  Widget build(BuildContext context) {
    final visible = max.clamp(0, _kMaxPips);
    final overflow = max - visible;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ...List.generate(visible, (i) {
          final Color color;
          if (i < used) {
            color = AppColors.base.inkFaint;
          } else if (i < bonusStart) {
            color = AppColors.brand.cyan;
          } else {
            color = AppColors.brand.gold;
          }
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: 8,
            height: 8,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          );
        }),
        if (overflow > 0) ...[
          const SizedBox(width: 4),
          Text(
            '+$overflow',
            style: context.textStyles.body.regular
                .copyWith(color: AppColors.base.inkFaint),
          ),
        ],
      ],
    );
  }
}

class _SpecCard extends StatelessWidget {
  const _SpecCard({required this.state});
  final GameReady state;

  @override
  Widget build(BuildContext context) {
    final markName = kSubMarkNames[state.subStage];
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(markName, style: context.textStyles.display.hMd.copyWith(color: AppColors.base.ink)),
              Text(
                AppTexts.stageLabel(state.subStage),
                style: context.textStyles.body.regular.copyWith(color: AppColors.base.inkSoft),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _StatItem(label: AppTexts.maxDepth, value: '${state.upgradeEffect(UpgradeKeys.hull)} m'),
              _StatItem(label: AppTexts.lootPerDive, value: '${state.upgradeEffect(UpgradeKeys.cargo)}'),
              _StatItem(label: AppTexts.rareBoost, value: '+${state.upgradeEffect(UpgradeKeys.sonar)}%'),
            ],
          ),
          const SizedBox(height: 12),
          _ModuleRail(state: state),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.label, required this.value});
  final String label, value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: context.textStyles.display.num(16).copyWith(color: AppColors.brand.cyan)),
        Text(label, style: context.textStyles.body.regular.copyWith(color: AppColors.base.inkFaint)),
      ],
    );
  }
}

class _ModuleRail extends StatelessWidget {
  const _ModuleRail({required this.state});
  final GameReady state;

  @override
  Widget build(BuildContext context) {
    final keys = UpgradeKeys.all;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: keys.map((key) {
        final lvl = state.upgradeLevel(key);
        final glow = (lvl - 1) / 9.0;
        return GestureDetector(
          onTap: () => TabSwitcherScope.of(context).switchTab(3),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.brand.cyan.withValues(alpha: 0.2 + glow * 0.6),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.brand.cyan.withValues(alpha: glow * 0.4),
                  blurRadius: 8,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                kUpgrades[key]!.img,
                fit: BoxFit.contain,
                width: 30,
                height: 30,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _ZoneStrip extends StatelessWidget {
  const _ZoneStrip({required this.zone});
  final ZoneModel zone;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => TabSwitcherScope.of(context).switchTab(1),
      child: AppCard(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(zone.img, width: 48, height: 48, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppTexts.selectedZone,
                  style: context.textStyles.body.regular.copyWith(color: AppColors.base.inkFaint),
                ),
                Text(
                  zone.name,
                  style: context.textStyles.display.hMd.copyWith(color: AppColors.base.ink),
                ),
                Text(
                  zone.depth,
                  style: context.textStyles.body.regular.copyWith(color: AppColors.base.inkSoft),
                ),
              ],
            ),
            const Spacer(),
            Icon(Icons.chevron_right, color: AppColors.base.inkFaint),
          ],
        ),
      ),
    );
  }
}

class _QuickStats extends StatelessWidget {
  const _QuickStats({required this.state});
  final GameReady state;

  String _fragProgress(GameReady s) {
    if (s.bermudaFrags >= 1) return AppTexts.fragComplete;
    if (s.pirateFrags >= 1) return '1/1 → Bermuda';
    return '0/1';
  }

  @override
  Widget build(BuildContext context) {
    final total = kItems.length;
    final found = state.collection.length;
    return Row(
      children: [
        Expanded(child: _StatTile(label: AppTexts.collection, value: '$found/$total')),
        const SizedBox(width: 10),
        Expanded(child: _StatTile(label: AppTexts.gems, value: '${state.gems}')),
        const SizedBox(width: 10),
        Expanded(child: _StatTile(label: AppTexts.fragments, value: _fragProgress(state))),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});
  final String label, value;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Text(value, style: context.textStyles.display.num(18).copyWith(color: AppColors.brand.cyan)),
          const SizedBox(height: 4),
          Text(
            label,
            style: context.textStyles.body.regular.copyWith(color: AppColors.base.inkFaint),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
