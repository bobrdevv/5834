import 'package:flutter/material.dart';
import '../../app_core/app_constants/app_routes.dart';
import '../../app_core/app_constants/app_texts.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';
import '../../widgets/components/app_background.dart';

class LostConnectionScreen extends StatelessWidget {
  const LostConnectionScreen({super.key});
  static const String routeName = AppRoutes.lostConnection;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.base.abyss,
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.wifi_off_rounded,
                  size: 72,
                  color: AppColors.base.inkFaint,
                ),
                const SizedBox(height: 24),
                Text(
                  AppTexts.lostConnectionTitle,
                  style: context.textStyles.display.hLg
                      .copyWith(color: AppColors.base.ink),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  AppTexts.lostConnectionBody,
                  style: context.textStyles.body.regular
                      .copyWith(color: AppColors.base.inkSoft),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                CircularProgressIndicator(
                  color: AppColors.brand.cyan,
                  strokeWidth: 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
