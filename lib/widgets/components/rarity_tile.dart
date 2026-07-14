import 'package:flutter/material.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../app_core/models/collection_entry.dart';
import '../../data/catalog.dart';

class RarityTile extends StatelessWidget {
  const RarityTile({super.key, required this.item, this.entry});
  final ItemModel item;
  final CollectionEntry? entry;

  @override
  Widget build(BuildContext context) {
    final owned = entry != null && (entry?.count ?? 0) > 0;
    final rarityColor = AppColors.rarity.forId(item.rarity);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: owned ? AppColors.base.mid : AppColors.base.deep,
        border: Border.all(
          color: owned ? rarityColor.withValues(alpha: 0.6) : AppColors.base.line,
          width: owned ? 1.5 : 1,
        ),
        boxShadow: owned
            ? [BoxShadow(color: rarityColor.withValues(alpha: 0.3), blurRadius: 14)]
            : null,
      ),
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: owned
                  ? Image.asset(item.img, fit: BoxFit.contain)
                  : Icon(Icons.lock_outline, color: AppColors.base.inkFaint, size: 28),
            ),
          ),
          if (owned && (entry!.count) > 1)
            Positioned(
              bottom: 4,
              right: 4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: rarityColor.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  AppTexts.countBadge(entry!.count),
                  style: context.textStyles.body.label.copyWith(color: AppColors.base.ink),
                ),
              ),
            ),
          Positioned(
            top: 4,
            left: 4,
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: owned ? rarityColor : AppColors.base.line,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
