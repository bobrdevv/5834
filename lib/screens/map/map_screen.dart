import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app_core/app_constants/app_routes.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../app_core/models/game_state.dart';
import '../../data/catalog.dart';
import '../../screens/tab_shell/game_cubit/game_cubit.dart';
import '../../screens/tab_shell/tab_shell_screen.dart';
import '../../widgets/components/app_button.dart';
import '../../widgets/components/zone_card.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});
  static const String routeName = AppRoutes.map;

  @override
  Widget build(BuildContext context) {
    return const _MapView();
  }
}

class _MapView extends StatelessWidget {
  const _MapView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameCubit, GameState>(
      builder: (context, gameState) {
        if (gameState is! GameReady) return const SizedBox.shrink();
        final zones = kZones.values.toList();
        final selected = gameState.selectedZoneId;
        final selectedZone = kZones[selected]!;
        return Stack(
          children: [
            CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: SizedBox(height: 94 + MediaQuery.of(context).padding.top)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppTexts.oceanMap,
                          style: context.textStyles.display.hXl.copyWith(color: AppColors.base.ink),
                        ),
                        Text(
                          AppTexts.chooseDescent,
                          style: context.textStyles.body.eyebrow.copyWith(color: AppColors.brand.cyan),
                        ),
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
                        final zone = zones[i];
                        final locked = !gameState.isZoneUnlocked(zone.id);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ZoneCard(
                            zone: zone,
                            isSelected: zone.id == selected,
                            isLocked: locked,
                            unlockText: gameState.unlockRequirementText(zone.id),
                            onTap: () => context.read<GameCubit>().selectZone(zone.id),
                          ),
                        );
                      },
                      childCount: zones.length,
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 180 + MediaQuery.of(context).padding.bottom)),
              ],
            ),
            Positioned(
              bottom: 96 + MediaQuery.of(context).padding.bottom,
              left: 16,
              right: 16,
              child: AppButton(
                title: AppTexts.setSailLabel(selectedZone.name),
                onTap: () => TabSwitcherScope.of(context).switchTab(0),
              ),
            ),
          ],
        );
      },
    );
  }
}
