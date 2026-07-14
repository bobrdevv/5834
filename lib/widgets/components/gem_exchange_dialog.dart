import 'package:flutter/material.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import 'app_button.dart';
import 'app_card.dart';

Future<void> showGemExchangeDialog(BuildContext context, VoidCallback onConfirm) {
  return showGeneralDialog<void>(
    context: context,
    useRootNavigator: true,
    barrierDismissible: true,
    barrierLabel: AppTexts.gemCancel,
    barrierColor: AppColors.base.abyss.withValues(alpha: 0.75),
    transitionDuration: const Duration(milliseconds: 250),
    transitionBuilder: (context, animation, secondaryAnimation, child) =>
        FadeTransition(opacity: animation, child: child),
    pageBuilder: (dialogContext, animation, secondaryAnimation) =>
        GemExchangeDialog(onConfirm: onConfirm),
  );
}

class GemExchangeDialog extends StatelessWidget {
  const GemExchangeDialog({super.key, required this.onConfirm});
  final VoidCallback onConfirm;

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
                Text(
                  AppTexts.gemExchangeTitle,
                  style: context.textStyles.display.hMd
                      .copyWith(color: AppColors.base.ink),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  AppTexts.gemExchangeBody,
                  style: context.textStyles.body.regular
                      .copyWith(color: AppColors.base.inkSoft),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                AppButton(
                  title: AppTexts.gemExchangeButton,
                  onTap: () {
                    Navigator.of(context, rootNavigator: true).pop();
                    onConfirm();
                  },
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () => Navigator.of(context, rootNavigator: true).pop(),
                  child: Text(
                    AppTexts.gemCancel,
                    style: context.textStyles.body.regular
                        .copyWith(color: AppColors.base.inkFaint),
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
