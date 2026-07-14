import 'package:flutter/material.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import 'bubbles_widget.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({
    super.key,
    required this.child,
    this.reduced = false,
  });

  final Widget child;
  final bool reduced;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: AppColors.gradients.appBackground,
          ),
        ),
        Positioned(
          top: -100,
          left: 0,
          right: 0,
          child: Container(
            height: 400,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.topCenter,
                radius: 0.8,
                colors: [
                  const Color.fromRGBO(40, 130, 160, 0.55),
                  AppColors.base.transparent,
                ],
              ),
            ),
          ),
        ),
        BubblesWidget(reduced: reduced),
        child,
      ],
    );
  }
}
