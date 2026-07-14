import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app_core/app_constants/app_assets.dart';
import '../../app_core/app_constants/app_routes.dart';
import '../../app_core/app_constants/app_sounds.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_constants/test_mode.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../app_core/models/game_state.dart';
import '../../app_navigation/navigation_extensions.dart';
import '../../di.dart';
import '../../repositories/save_repository.dart';
import '../../services/audio_service.dart';
import '../../widgets/components/app_background.dart';
import '../../widgets/components/completion_overlay.dart';
import '../../widgets/components/gem_exchange_dialog.dart';
import '../../widgets/components/pearl_icon.dart';
import '../collection/collection_screen.dart';
import '../explore/explore_screen.dart';
import '../journal/journal_screen.dart';
import '../map/map_screen.dart';
import '../upgrades/upgrades_screen.dart';
import 'game_cubit/game_cubit.dart';

class TabSwitcherScope extends InheritedWidget {
  const TabSwitcherScope({
    super.key,
    required this.switchTab,
    required super.child,
  });

  final void Function(int index) switchTab;

  static TabSwitcherScope of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<TabSwitcherScope>();
    assert(result != null, 'No TabSwitcherScope found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(TabSwitcherScope old) => false;
}

class TabShellScreen extends StatefulWidget {
  const TabShellScreen({super.key, required this.child});
  final Widget child;

  @override
  State<TabShellScreen> createState() => _TabShellScreenState();
}

class _TabShellScreenState extends State<TabShellScreen> {
  int _selectedIndex = 0;

  static const _tabLabels = [
    AppTexts.tabExplore,
    AppTexts.tabMap,
    AppTexts.tabCollection,
    AppTexts.tabUpgrades,
    AppTexts.tabJournal,
  ];

  static const _tabIcons = [
    Icons.explore_outlined,
    Icons.map_outlined,
    Icons.collections_outlined,
    Icons.upgrade_outlined,
    Icons.book_outlined,
  ];

  void _switchTab(int index) {
    if (_selectedIndex == index) return;
    di<AudioService>().play(AppSounds.tabSwitch);
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GameCubit(
        di<SaveRepository>(),
        onSoundEnabled: di<AudioService>().setEnabled,
      )..init(),
      child: TabSwitcherScope(
        switchTab: _switchTab,
        child: BlocListener<GameCubit, GameState>(
          listenWhen: (prev, curr) =>
              prev is GameReady &&
              curr is GameReady &&
              !prev.completionShown &&
              curr.completionShown,
          listener: (context, state) => showCompletionOverlay(context),
          child: Scaffold(
            backgroundColor: AppColors.base.abyss,
            body: AppBackground(
              child: Stack(
                children: [
                  IndexedStack(
                    index: _selectedIndex,
                    children: const [
                      ExploreScreen(),
                      MapScreen(),
                      CollectionScreen(),
                      UpgradesScreen(),
                      JournalScreen(),
                    ],
                  ),
                  const Positioned(top: 0, left: 0, right: 0, child: _TopBar()),
                  Positioned(
                    bottom: 0,
                    left: 16,
                    right: 16,
                    child: _BottomNav(
                      selectedIndex: _selectedIndex,
                      onTap: _switchTab,
                      labels: _tabLabels,
                      icons: _tabIcons,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameCubit, GameState>(
      builder: (context, state) {
        if (state is! GameReady) return const SizedBox.shrink();
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                _CurrencyChip(
                  icon: const PearlIcon(),
                  value: '${state.pearls}',
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: state.gems > 0
                      ? () => showGemExchangeDialog(
                            context,
                            () => context.read<GameCubit>().redeemGem(),
                          )
                      : null,
                  child: _CurrencyChip(
                    icon: Image.asset(AppAssets.gemCurrency, width: 14, height: 14),
                    value: '${state.gems}',
                  ),
                ),
                const Spacer(),
                if (kTestMode)
                  Container(
                    margin: const EdgeInsets.only(right: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.base.danger,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      AppTexts.testModeBadge,
                      style: context.textStyles.body.label.copyWith(
                        color: AppColors.base.white,
                      ),
                    ),
                  ),
                GestureDetector(
                  onTap: () => context.safePush(
                    AppRoutes.profile,
                    extra: context.read<GameCubit>(),
                  ),
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: AppColors.base.chipBg,
                    backgroundImage: state.avatarPath != null
                        ? FileImage(File(state.avatarPath!))
                        : null,
                    child: state.avatarPath == null
                        ? Icon(Icons.person_outline, size: 18, color: AppColors.base.inkSoft)
                        : null,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CurrencyChip extends StatelessWidget {
  const _CurrencyChip({required this.icon, required this.value});

  final Widget icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.base.chipBg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.base.line, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          const SizedBox(width: 5),
          Text(
            value,
            style: context.textStyles.display.num(13).copyWith(color: AppColors.base.ink),
          ),
        ],
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({
    required this.selectedIndex,
    required this.onTap,
    required this.labels,
    required this.icons,
  });

  final int selectedIndex;
  final void Function(int) onTap;
  final List<String> labels;
  final List<IconData> icons;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          gradient: AppColors.gradients.glassSurface(0),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: AppColors.base.line, width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColors.base.shadowDark,
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(5, (i) {
            final active = i == selectedIndex;
            return GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icons[i],
                    size: 24,
                    color: active
                        ? AppColors.brand.cyan
                        : AppColors.base.tabInactive,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    labels[i],
                    style: context.textStyles.body.label.copyWith(
                      color: active
                          ? AppColors.brand.cyan
                          : AppColors.base.tabInactive,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

