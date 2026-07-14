import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app_core/app_constants/app_routes.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_constants/upgrade_keys.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../app_core/models/game_state.dart';
import '../../data/catalog.dart';
import '../../screens/tab_shell/game_cubit/game_cubit.dart';
import '../../widgets/components/upgrade_row.dart';

class UpgradesScreen extends StatelessWidget {
  const UpgradesScreen({super.key});
  static const String routeName = AppRoutes.upgrades;

  @override
  Widget build(BuildContext context) => const _UpgradesView();
}

class _UpgradesView extends StatelessWidget {
  const _UpgradesView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameCubit, GameState>(
      builder: (context, gameState) {
        if (gameState is! GameReady) return const SizedBox.shrink();
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 94 + MediaQuery.of(context).padding.top)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppTexts.upgrades,
                      style: context.textStyles.display.hXl.copyWith(color: AppColors.base.ink)),
                    Text(AppTexts.engineeringBay,
                      style: context.textStyles.body.eyebrow.copyWith(color: AppColors.brand.cyan)),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, i) {
                    final key = UpgradeKeys.all[i];
                    final upgrade = kUpgrades[key]!;
                    final level = gameState.upgradeLevel(key);
                    final cost = gameState.nextUpgradeCost(key);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: UpgradeRow(
                        upgrade: upgrade,
                        level: level,
                        nextCost: cost,
                        canAfford: gameState.pearls >= cost && level < 10,
                        onBuy: () => context.read<GameCubit>().buyUpgrade(key),
                      ),
                    );
                  },
                  childCount: UpgradeKeys.all.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 96)),
          ],
        );
      },
    );
  }
}
