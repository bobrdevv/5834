import 'package:flutter/material.dart';
import '../../app_core/app_constants/app_assets.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../data/catalog.dart';
import 'app_button.dart';
import 'app_card.dart';

Future<void> showCompletionOverlay(BuildContext context) {
  return showGeneralDialog<void>(
    context: context,
    useRootNavigator: true,
    barrierDismissible: false,
    barrierColor: AppColors.base.abyss.withValues(alpha: 0.85),
    transitionDuration: const Duration(milliseconds: 350),
    transitionBuilder: (context, animation, secondaryAnimation, child) =>
        FadeTransition(opacity: animation, child: child),
    pageBuilder: (dialogContext, animation, secondaryAnimation) =>
        const CompletionOverlay(),
  );
}

class CompletionOverlay extends StatelessWidget {
  const CompletionOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: AppCard(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(AppAssets.crown, width: 96, height: 96),
                const SizedBox(height: 16),
                Text(
                  AppTexts.gameCompleteTitle,
                  style: context.textStyles.display.hXl
                      .copyWith(color: AppColors.base.ink),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  AppTexts.gameCompleteBody,
                  style: context.textStyles.body.semi
                      .copyWith(color: AppColors.base.inkSoft),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                _AchievementRow(
                  label: AppTexts.gameCompleteCollection,
                  value: '${kItems.length}/${kItems.length}',
                ),
                const SizedBox(height: 8),
                const _AchievementRow(
                  label: AppTexts.gameCompleteSub,
                  value: AppTexts.gameCompleteSubMax,
                ),
                const SizedBox(height: 8),
                const _AchievementRow(
                  label: AppTexts.gameCompleteFrags,
                  value: AppTexts.gameCompleteFragsAll,
                ),
                const SizedBox(height: 24),
                AppButton(
                  title: AppTexts.keepDiving,
                  onTap: () => Navigator.of(context, rootNavigator: true).pop(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AchievementRow extends StatelessWidget {
  const _AchievementRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.check_circle, size: 20, color: AppColors.brand.cyan),
        const SizedBox(width: 10),
        Text(
          label,
          style: context.textStyles.body.semi.copyWith(color: AppColors.base.ink),
        ),
        const Spacer(),
        Text(
          value,
          style: context.textStyles.display.num(15)
              .copyWith(color: AppColors.brand.cyan),
        ),
      ],
    );
  }
}
