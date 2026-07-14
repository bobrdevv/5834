import 'package:flutter/material.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import 'sonar_loader.dart';

class DiveButton extends StatelessWidget {
  const DiveButton({
    super.key,
    required this.divesLeft,
    required this.onTap,
    this.reduced = false,
  });

  final int divesLeft;
  final VoidCallback? onTap;
  final bool reduced;

  @override
  Widget build(BuildContext context) {
    final canDive = divesLeft > 0;
    return Stack(
      alignment: Alignment.center,
      children: [
        if (canDive && !reduced)
          SonarLoader(size: 160, reduced: reduced),
        GestureDetector(
          onTap: canDive ? onTap : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 200,
            height: 56,
            decoration: BoxDecoration(
              gradient: canDive ? AppColors.gradients.diveButton : null,
              color: canDive ? null : AppColors.base.mid,
              borderRadius: BorderRadius.circular(999),
              boxShadow: canDive
                  ? [BoxShadow(
                      color: AppColors.brand.cyan.withValues(alpha: 0.45),
                      blurRadius: 30, offset: const Offset(0, 10),
                    )]
                  : null,
            ),
            child: Center(
              child: Text(
                canDive ? AppTexts.dive : AppTexts.noDives,
                style: context.textStyles.display.hMd.copyWith(
                  color: canDive
                      ? const Color.fromRGBO(4, 36, 58, 1)
                      : AppColors.base.inkFaint,
                  letterSpacing: canDive ? 2 : 0,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
