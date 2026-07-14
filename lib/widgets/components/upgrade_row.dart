import 'package:flutter/material.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_constants/upgrade_keys.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../data/catalog.dart';
import 'app_card.dart';

class UpgradeRow extends StatelessWidget {
  const UpgradeRow({
    super.key,
    required this.upgrade,
    required this.level,
    required this.nextCost,
    required this.canAfford,
    required this.onBuy,
  });

  final UpgradeModel upgrade;
  final int level, nextCost;
  final bool canAfford;
  final VoidCallback onBuy;

  String _effectLabel(int lvl) {
    switch (upgrade.key) {
      case UpgradeKeys.hull:    return '${300 + lvl * 90} m';
      case UpgradeKeys.sonar:   return '+${((lvl - 1) * 14).round()}%';
      case UpgradeKeys.oxygen:  return '${1 + ((lvl - 1) / 2).floor()} zones';
      case UpgradeKeys.scanner: return '${(10 + (lvl - 1) * 4.5).round()}%';
      case UpgradeKeys.cargo:   return '${2 + ((lvl - 1) / 2).floor()}';
      default:                  return '$lvl';
    }
  }

  @override
  Widget build(BuildContext context) {
    final maxed = level >= 10;
    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(upgrade.img, width: 44, height: 44),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(upgrade.name,
                  style: context.textStyles.display.hMd.copyWith(color: AppColors.base.ink)),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(_effectLabel(level),
                      style: context.textStyles.body.semi.copyWith(color: AppColors.brand.aqua)),
                    if (!maxed) ...[
                      const SizedBox(width: 5),
                      Icon(Icons.arrow_forward, size: 11, color: AppColors.brand.aqua),
                      const SizedBox(width: 5),
                      Text(_effectLabel(level + 1),
                        style: context.textStyles.body.semi.copyWith(color: AppColors.base.ink)),
                    ],
                    if (maxed) ...[
                      const SizedBox(width: 5),
                      Text(AppTexts.upgradeMax,
                        style: context.textStyles.body.semi.copyWith(color: AppColors.brand.cyan)),
                    ],
                  ],
                ),
                const SizedBox(height: 6),
                _LevelMeter(level: level),
              ],
            ),
          ),
          const SizedBox(width: 12),
          maxed
              ? Text(AppTexts.upgradeMax,
                  style: context.textStyles.body.semi.copyWith(color: AppColors.base.inkFaint))
              : GestureDetector(
                  onTap: canAfford ? onBuy : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: canAfford ? AppColors.gradients.diveButton : null,
                      color: canAfford ? null : AppColors.base.mid,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text('$nextCost',
                      style: context.textStyles.display.num(14).copyWith(
                        color: canAfford ? AppColors.brand.buttonText : AppColors.base.inkFaint)),
                  ),
                ),
        ],
      ),
    );
  }
}

class _LevelMeter extends StatelessWidget {
  const _LevelMeter({required this.level});
  final int level;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(10, (i) => Expanded(
        child: Container(
          margin: const EdgeInsets.only(right: 2),
          height: 4,
          decoration: BoxDecoration(
            color: i < level ? AppColors.brand.cyan : AppColors.base.mid,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      )),
    );
  }
}
