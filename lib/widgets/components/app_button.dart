import 'package:flutter/material.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.title,
    required this.onTap,
    this.width,
    this.height = 56.0,
    this.titleColor = Colors.white,
    this.borderRadius = 999.0,
    this.backgroundGradient,
    this.disabled = false,
  });

  final String title;
  final VoidCallback? onTap;
  final double? width;
  final double height;
  final Color titleColor;
  final double borderRadius;
  final LinearGradient? backgroundGradient;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final gradient = backgroundGradient ?? AppColors.gradients.diveButton;
    return GestureDetector(
      onTap: disabled ? null : onTap,
      child: AnimatedOpacity(
        opacity: disabled ? 0.4 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            gradient: disabled ? null : gradient,
            color: disabled ? AppColors.base.mid : null,
            borderRadius: BorderRadius.circular(borderRadius),
            boxShadow: disabled
                ? null
                : [
                    const BoxShadow(
                      color: Color.fromRGBO(56, 225, 255, 0.45),
                      blurRadius: 30,
                      offset: Offset(0, 10),
                    ),
                  ],
          ),
          child: Center(
            child: Text(
              title,
              style: context.textStyles.display.hMd.copyWith(
                color: disabled ? AppColors.base.inkFaint : const Color.fromRGBO(4, 36, 58, 1),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
