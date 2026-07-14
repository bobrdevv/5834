import 'package:flutter/material.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../app_core/models/dive_result.dart';
import '../../data/catalog.dart';

class LootCard extends StatelessWidget {
  const LootCard({
    super.key,
    required this.drop,
    this.isHero = false,
    this.reduced = false,
  });

  final DroppedItem drop;
  final bool isHero, reduced;

  @override
  Widget build(BuildContext context) {
    final rarityColor = AppColors.rarity.forId(drop.item.rarity);
    final size = isHero ? 200.0 : 80.0;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(isHero ? 22 : 16),
        color: AppColors.base.mid,
        border: Border.all(
            color: rarityColor.withValues(alpha: 0.7),
            width: isHero ? 2 : 1.5),
        boxShadow: [
          BoxShadow(
              color: rarityColor.withValues(alpha: 0.35),
              blurRadius: isHero ? 24 : 10),
        ],
      ),
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: EdgeInsets.all(isHero ? 20 : 10),
              child: Image.asset(drop.item.img, fit: BoxFit.contain),
            ),
          ),
          if (drop.isNew)
            Positioned(
              top: 6,
              right: 6,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: rarityColor,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  AppTexts.newBadge,
                  style: context.textStyles.body.label.copyWith(
                      color: AppColors.base.abyss, fontSize: 9),
                ),
              ),
            ),
          if (isHero)
            Positioned(
              bottom: 10,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  Text(
                    drop.item.name,
                    textAlign: TextAlign.center,
                    style: context.textStyles.display.hMd
                        .copyWith(color: AppColors.base.ink),
                  ),
                  Text(
                    kRarities[drop.item.rarity]!.label,
                    style: context.textStyles.body.semi
                        .copyWith(color: rarityColor),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
