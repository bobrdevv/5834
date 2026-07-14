import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app_core/app_constants/app_assets.dart';
import '../../app_core/app_constants/app_routes.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../app_core/app_constants/test_mode.dart';
import '../../app_core/models/game_state.dart';
import '../../data/catalog.dart';
import '../../screens/tab_shell/game_cubit/game_cubit.dart';
import '../../widgets/components/app_button.dart';
import '../../widgets/components/app_card.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});
  static const String routeName = AppRoutes.journal;

  @override
  Widget build(BuildContext context) => const _JournalView();
}

class _JournalView extends StatelessWidget {
  const _JournalView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameCubit, GameState>(
      builder: (context, gameState) {
        if (gameState is! GameReady) return const SizedBox.shrink();
        final achievements = _getAchievements(gameState);
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 94 + MediaQuery.of(context).padding.top)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppTexts.journal,
                      style: context.textStyles.display.hXl.copyWith(color: AppColors.base.ink)),
                    Text(AppTexts.captainsLog,
                      style: context.textStyles.body.eyebrow.copyWith(color: AppColors.brand.cyan)),
                    const SizedBox(height: 20),
                    _DailyChestCard(state: gameState),
                    const SizedBox(height: 16),
                    _StatGrid(state: gameState),
                    const SizedBox(height: 20),
                    Text(AppTexts.achievements,
                      style: context.textStyles.display.hLg.copyWith(color: AppColors.base.ink)),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 90,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: achievements.map((a) => _AchievementCard(data: a)).toList(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(AppTexts.expeditionHistory,
                      style: context.textStyles.display.hLg.copyWith(color: AppColors.base.ink)),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, i) {
                    final h = gameState.history[i];
                    final zone = kZones[h.zoneId];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: AppCard(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: zone != null
                                  ? Image.asset(zone.img, width: 44, height: 44, fit: BoxFit.cover)
                                  : const SizedBox(width: 44, height: 44),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(zone?.name ?? h.zoneId,
                                    style: context.textStyles.display.hMd.copyWith(color: AppColors.base.ink)),
                                  Text(AppTexts.historyEntry(h.depth, h.itemCount, h.pearls),
                                    style: context.textStyles.body.regular.copyWith(color: AppColors.base.inkSoft)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  childCount: gameState.history.length,
                ),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 96 + MediaQuery.of(context).padding.bottom)),
          ],
        );
      },
    );
  }

  List<_AchievementData> _getAchievements(GameReady state) => [
    _AchievementData(
      title: AppTexts.firstDescent,
      icon: Icons.arrow_downward,
      earned: state.history.isNotEmpty,
    ),
    _AchievementData(
      title: AppTexts.reefNaturalist,
      icon: Icons.eco_outlined,
      earned: state.collection.length >= 5,
    ),
    _AchievementData(
      title: AppTexts.treasureHunter,
      icon: Icons.diamond_outlined,
      earned: ['gold', 'gem', 'chest'].any((id) => state.collection.containsKey(id)),
    ),
    _AchievementData(
      title: AppTexts.deepDiver,
      icon: Icons.keyboard_double_arrow_down,
      earned: state.history.any((h) => h.depth >= 2500),
    ),
  ];
}

class _AchievementData {
  const _AchievementData({required this.title, required this.icon, required this.earned});
  final String title;
  final IconData icon;
  final bool earned;
}

class _AchievementCard extends StatelessWidget {
  const _AchievementCard({required this.data});
  final _AchievementData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: data.earned ? AppColors.base.mid : AppColors.base.deep,
        border: Border.all(
          color: data.earned ? AppColors.brand.gold : AppColors.base.line,
          width: data.earned ? 1.5 : 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(data.icon,
            color: data.earned ? AppColors.brand.gold : AppColors.base.inkFaint,
            size: 28),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(data.title,
              textAlign: TextAlign.center,
              style: context.textStyles.body.label.copyWith(
                color: data.earned ? AppColors.base.ink : AppColors.base.inkFaint)),
          ),
        ],
      ),
    );
  }
}

class _DailyChestCard extends StatelessWidget {
  const _DailyChestCard({required this.state});
  final GameReady state;

  @override
  Widget build(BuildContext context) {
    final canClaim = kTestMode || !state.claimedToday;
    return AppCard(
      child: Row(
        children: [
          Image.asset(AppAssets.chest, width: 60, height: 60),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppTexts.dailyChest,
                  style: context.textStyles.display.hMd.copyWith(color: AppColors.base.ink)),
                Text(AppTexts.dayStreakLabel(state.history.length),
                  style: context.textStyles.body.regular.copyWith(color: AppColors.brand.gold)),
              ],
            ),
          ),
          AppButton(
            title: AppTexts.claimChest,
            disabled: !canClaim,
            height: 40,
            width: 80,
            onTap: () {
              final cubit = context.read<GameCubit>();
              final cap = state.divesCap - state.divesMax;
              final bonusDive = cap > 0 && state.bonusDives < cap;
              cubit.claimDaily();
              showDialog<void>(
                context: context,
                useRootNavigator: true,
                barrierDismissible: true,
                barrierColor: AppColors.base.abyss.withValues(alpha: 0.92),
                builder: (_) => _ChestRewardDialog(bonusDive: bonusDive),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _StatGrid extends StatelessWidget {
  const _StatGrid({required this.state});
  final GameReady state;

  @override
  Widget build(BuildContext context) {
    final deepest = state.history.isEmpty
        ? 0
        : state.history.map((h) => h.depth).reduce((a, b) => a > b ? a : b);
    final totalPearls = state.history.fold(0, (sum, h) => sum + h.pearls);
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 2.5,
      children: [
        _StatTile(label: AppTexts.statExpeditions, value: '${state.history.length}'),
        _StatTile(label: AppTexts.statSpecies, value: AppTexts.collectionProgress(state.collection.length, kItems.length)),
        _StatTile(label: AppTexts.statDeepest, value: AppTexts.depthLabel(deepest)),
        _StatTile(label: AppTexts.statPearls, value: '$totalPearls'),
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
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: context.textStyles.display.num(18).copyWith(color: AppColors.brand.cyan)),
          Text(label, style: context.textStyles.body.label.copyWith(color: AppColors.base.inkFaint)),
        ],
      ),
    );
  }
}

class _ChestRewardDialog extends StatefulWidget {
  const _ChestRewardDialog({required this.bonusDive});
  final bool bonusDive;

  @override
  State<_ChestRewardDialog> createState() => _ChestRewardDialogState();
}

class _ChestRewardDialogState extends State<_ChestRewardDialog>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _chestScale;
  late final Animation<double> _glowOpacity;
  late final Animation<double> _titleOpacity;
  late final Animation<double> _rewardsOpacity;
  late final Animation<Offset> _rewardsSlide;
  late final Animation<double> _buttonOpacity;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1300));

    _chestScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: const Interval(0.0, 0.55, curve: Curves.elasticOut)),
    );
    _glowOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: const Interval(0.28, 0.60, curve: Curves.easeOut)),
    );
    _titleOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: const Interval(0.52, 0.72, curve: Curves.easeOut)),
    );
    _rewardsOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: const Interval(0.64, 0.84, curve: Curves.easeOut)),
    );
    _rewardsSlide = Tween<Offset>(begin: const Offset(0, 0.45), end: Offset.zero).animate(
      CurvedAnimation(parent: _ctrl, curve: const Interval(0.64, 0.84, curve: Curves.easeOut)),
    );
    _buttonOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: const Interval(0.82, 1.0, curve: Curves.easeOut)),
    );

    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.base.transparent,
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedBuilder(
                  animation: _ctrl,
                  builder: (context, _) => Stack(
                    alignment: Alignment.center,
                    children: [
                      FadeTransition(
                        opacity: _glowOpacity,
                        child: Container(
                          width: 220,
                          height: 220,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                AppColors.brand.gold.withValues(alpha: 0.38),
                                AppColors.brand.goldDeep.withValues(alpha: 0.12),
                                AppColors.base.transparent,
                              ],
                              stops: const [0.0, 0.55, 1.0],
                            ),
                          ),
                        ),
                      ),
                      ScaleTransition(
                        scale: _chestScale,
                        child: Image.asset(AppAssets.chest, width: 155, height: 155),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                FadeTransition(
                  opacity: _titleOpacity,
                  child: Text(
                    AppTexts.chestRewardTitle,
                    style: context.textStyles.display.hLg.copyWith(color: AppColors.base.ink),
                  ),
                ),
                const SizedBox(height: 14),
                FadeTransition(
                  opacity: _rewardsOpacity,
                  child: SlideTransition(
                    position: _rewardsSlide,
                    child: Column(
                      children: [
                        _RewardBadge(label: AppTexts.chestPearlsReward(40)),
                        if (widget.bonusDive) ...[
                          const SizedBox(height: 8),
                          _RewardBadge(label: AppTexts.chestBonusDive),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                FadeTransition(
                  opacity: _buttonOpacity,
                  child: AppButton(
                    title: AppTexts.collectReward,
                    width: 160,
                    height: 48,
                    onTap: () => Navigator.of(context, rootNavigator: true).pop(), // ignore: dialog dismiss, not route navigation
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RewardBadge extends StatelessWidget {
  const _RewardBadge({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 11),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: AppColors.base.mid,
        border: Border.all(
          color: AppColors.brand.gold.withValues(alpha: 0.55),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.brand.gold.withValues(alpha: 0.18),
            blurRadius: 12,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Text(
        label,
        style: context.textStyles.display.hMd.copyWith(color: AppColors.brand.gold),
      ),
    );
  }
}
