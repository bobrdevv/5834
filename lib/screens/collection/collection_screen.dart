import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app_core/app_constants/app_routes.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../app_core/models/collection_entry.dart';
import '../../app_core/models/game_state.dart';
import '../../data/catalog.dart';
import '../../screens/tab_shell/game_cubit/game_cubit.dart';
import '../../widgets/components/rarity_tile.dart';
import 'collection_cubit/collection_cubit.dart';
import 'collection_cubit/collection_state.dart';

class CollectionScreen extends StatelessWidget {
  const CollectionScreen({super.key});
  static const String routeName = AppRoutes.collection;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CollectionCubit(),
      child: const _CollectionView(),
    );
  }
}

class _CollectionView extends StatelessWidget {
  const _CollectionView();

  static const _categories = ['all', 'creature', 'treasure', 'artifact', 'relic'];
  static const _rarities = ['any', 'common', 'rare', 'epic', 'legendary', 'mythic'];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameCubit, GameState>(
      builder: (context, gameState) {
        if (gameState is! GameReady) return const SizedBox.shrink();
        return BlocBuilder<CollectionCubit, CollectionState>(
          builder: (context, filterState) {
            final allItems = kItems.values.toList()
              ..sort((a, b) => (kRarities[b.rarity]!.order).compareTo(kRarities[a.rarity]!.order));
            final filtered = allItems.where((item) {
              if (filterState.categoryFilter != null && filterState.categoryFilter != item.cat) return false;
              if (filterState.rarityFilter != null && filterState.rarityFilter != item.rarity) return false;
              return true;
            }).toList();
            final found = gameState.collection.length;
            final total = kItems.length;
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: SizedBox(height: 94 + MediaQuery.of(context).padding.top)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(AppTexts.collection,
                            style: context.textStyles.display.hXl.copyWith(color: AppColors.base.ink)),
                        Text(AppTexts.collectionProgress(found, total),
                            style: context.textStyles.body.regular.copyWith(color: AppColors.base.inkSoft)),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: SizedBox(
                            height: 4,
                            child: LinearProgressIndicator(
                              value: found / total,
                              backgroundColor: AppColors.base.mid,
                              valueColor: AlwaysStoppedAnimation(AppColors.brand.cyan),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        _FilterRow(
                          filters: _categories,
                          selected: filterState.categoryFilter,
                          defaultKey: 'all',
                          labelFor: AppTexts.categoryLabel,
                          rarityTinted: false,
                          onSelect: (v) => context.read<CollectionCubit>().setCategoryFilter(v == 'all' ? null : v),
                        ),
                        const SizedBox(height: 8),
                        _FilterRow(
                          filters: _rarities,
                          selected: filterState.rarityFilter,
                          defaultKey: 'any',
                          labelFor: AppTexts.rarityLabel,
                          rarityTinted: true,
                          onSelect: (v) => context.read<CollectionCubit>().setRarityFilter(v == 'any' ? null : v),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, i) {
                        final item = filtered[i];
                        final entry = gameState.collection[item.id];
                        return GestureDetector(
                          onTap: () => _showDetail(context, item, entry, gameState),
                          child: RarityTile(item: item, entry: entry),
                        );
                      },
                      childCount: filtered.length,
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 96 + MediaQuery.of(context).padding.bottom)),
              ],
            );
          },
        );
      },
    );
  }

  void _showDetail(BuildContext context, ItemModel item, CollectionEntry? entry, GameReady state) {
    final owned = entry != null;
    final rarityData = kRarities[item.rarity]!;
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.base.deep,
      isScrollControlled: true,
      useRootNavigator: true,
      constraints: const BoxConstraints(maxWidth: double.infinity),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => SizedBox(
        width: double.maxFinite,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              owned
                  ? Image.asset(item.img, height: 100)
                  : Icon(Icons.lock_outline, size: 80, color: AppColors.base.inkFaint),
              const SizedBox(height: 16),
              Text(
                owned ? item.name : AppTexts.undiscovered,
                style: context.textStyles.display.hLg.copyWith(color: AppColors.base.ink),
              ),
              const SizedBox(height: 8),
              if (owned) ...[
                Text(item.desc,
                    textAlign: TextAlign.center,
                    style: context.textStyles.body.regular.copyWith(color: AppColors.base.inkSoft)),
                const SizedBox(height: 12),
                Text(AppTexts.rarityCategory(rarityData.label, item.cat),
                    style: context.textStyles.body.semi.copyWith(color: AppColors.rarity.forId(item.rarity))),
              ] else ...[
                Text(AppTexts.foundInZones(_zonesForItem(item.id)),
                    textAlign: TextAlign.center,
                    style: context.textStyles.body.regular.copyWith(color: AppColors.base.inkSoft)),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _zonesForItem(String itemId) {
    return kZones.values
        .where((z) => z.pool.contains(itemId))
        .map((z) => z.name)
        .join(', ');
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({
    required this.filters,
    required this.selected,
    required this.defaultKey,
    required this.labelFor,
    required this.onSelect,
    required this.rarityTinted,
  });

  final List<String> filters;
  final String? selected;
  final String defaultKey;
  final String Function(String) labelFor;
  final void Function(String) onSelect;
  final bool rarityTinted;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((f) {
          final isDefault = f == defaultKey;
          final isActive = isDefault ? selected == null : selected == f;
          Color chipColor = isActive ? AppColors.brand.cyan : AppColors.base.inkFaint;
          if (rarityTinted && !isDefault) {
            chipColor = AppColors.rarity.forId(f).withValues(alpha: isActive ? 1.0 : 0.4);
          }
          return GestureDetector(
            onTap: () => onSelect(f),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: isActive ? chipColor.withValues(alpha: 0.15) : AppColors.base.transparent,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: chipColor.withValues(alpha: 0.5)),
              ),
              child: Text(
                labelFor(f),
                style: context.textStyles.body.semi.copyWith(color: chipColor),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
