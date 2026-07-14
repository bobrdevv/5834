import 'package:flutter/material.dart';
import '../../app_core/app_design/app_color_scheme.dart';
import '../../app_core/app_design/app_text_styles.dart';

class DepthGauge extends StatelessWidget {
  const DepthGauge({
    super.key,
    required this.maxDepth,
    required this.currentDepth,
    required this.progress,
  });

  final int maxDepth, currentDepth;
  final double progress;

  @override
  Widget build(BuildContext context) {
    const markers = 5;
    return SizedBox(
      width: 48,
      child: Column(
        children: List.generate(markers, (i) {
          final depth = (maxDepth * (i + 1) / markers).round();
          final reached = currentDepth >= depth;
          return Expanded(
            child: Column(
              children: [
                Container(
                  width: 1,
                  color: reached ? AppColors.brand.cyan : AppColors.base.line,
                ),
                Row(
                  children: [
                    Container(
                        width: 8,
                        height: 1,
                        color: reached
                            ? AppColors.brand.cyan
                            : AppColors.base.line),
                    const SizedBox(width: 2),
                    Text(
                      depth >= 1000
                          ? '${(depth / 1000).toStringAsFixed(1)}k'
                          : '${depth}m',
                      style: context.textStyles.body.label.copyWith(
                        color: reached
                            ? AppColors.brand.cyan
                            : AppColors.base.inkFaint,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
