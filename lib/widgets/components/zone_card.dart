import 'package:flutter/material.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../data/catalog.dart';
import '../../utils/color_utils.dart';

class ZoneCard extends StatelessWidget {
  const ZoneCard({
    super.key,
    required this.zone,
    required this.isSelected,
    required this.isLocked,
    required this.unlockText,
    required this.onTap,
  });

  final ZoneModel zone;
  final bool isSelected, isLocked;
  final String unlockText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tint = ColorUtils.fromHex(zone.tint);
    return GestureDetector(
      onTap: isLocked ? null : onTap,
      child: ColorFiltered(
        colorFilter: isLocked
            ? const ColorFilter.matrix([
                0.2126, 0.7152, 0.0722, 0, 0,
                0.2126, 0.7152, 0.0722, 0, 0,
                0.2126, 0.7152, 0.0722, 0, 0,
                0,      0,      0,      1, 0,
              ])
            : ColorFilter.mode(AppColors.base.transparent, BlendMode.dst),
        child: Container(
          height: 158,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                tint.withValues(alpha: 0.6),
                tint.withValues(alpha: 0.2),
              ],
            ),
            border: Border.all(
              color: isSelected ? AppColors.brand.cyan : AppColors.base.line,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Stack(
              children: [
                Positioned(
                  right: -20,
                  bottom: -20,
                  child: Opacity(
                    opacity: 0.35,
                    child: Image.asset(zone.img, width: 180, height: 180, fit: BoxFit.cover),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: tint.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: tint.withValues(alpha: 0.6)),
                        ),
                        child: Text(
                          AppTexts.tierLabel(zone.tier),
                          style: context.textStyles.body.label.copyWith(color: AppColors.base.ink),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        zone.name,
                        style: context.textStyles.display.hLg.copyWith(color: AppColors.base.ink),
                      ),
                      Text(
                        zone.depth,
                        style: context.textStyles.body.regular.copyWith(color: AppColors.base.inkSoft),
                      ),
                    ],
                  ),
                ),
                if (isSelected)
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Icon(Icons.check_circle, color: AppColors.base.ink, size: 22),
                  ),
                if (isLocked)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        color: AppColors.base.abyss.withValues(alpha: 0.5),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.lock_outline, color: AppColors.base.inkSoft, size: 28),
                          const SizedBox(height: 6),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Text(
                              unlockText,
                              textAlign: TextAlign.center,
                              style: context.textStyles.body.semi.copyWith(color: AppColors.base.inkSoft),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
