import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../app_core/app_design/app_color_scheme.dart';

class _Bubble {
  _Bubble(math.Random rng)
      : x = rng.nextDouble(),
        startY = rng.nextDouble(),
        size = 4.0 + rng.nextDouble() * 16.0,
        speed = 0.04 + rng.nextDouble() * 0.09,
        drift = (rng.nextDouble() - 0.5) * 0.02,
        phase = rng.nextDouble();

  final double x, startY, size, speed, drift, phase;
}

class BubblesWidget extends StatefulWidget {
  const BubblesWidget({super.key, this.count = 18, this.reduced = false});
  final int count;
  final bool reduced;

  @override
  State<BubblesWidget> createState() => _BubblesWidgetState();
}

class _BubblesWidgetState extends State<BubblesWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late List<_Bubble> _bubbles;

  @override
  void initState() {
    super.initState();
    final rng = math.Random(42);
    _bubbles = List.generate(widget.count, (_) => _Bubble(rng));
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 20))
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.reduced) {
      return CustomPaint(
        painter: _BubblesPainter(_bubbles, 0.5, AppColors.base.line),
        child: const SizedBox.expand(),
      );
    }
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) => CustomPaint(
        painter: _BubblesPainter(_bubbles, _ctrl.value, AppColors.base.line),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _BubblesPainter extends CustomPainter {
  _BubblesPainter(this.bubbles, this.t, this.color);
  final List<_Bubble> bubbles;
  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    for (final b in bubbles) {
      final progress = ((b.phase + t * b.speed * 5) % 1.0);
      final y = size.height * (1.0 - progress);
      final x = size.width * (b.x + b.drift * math.sin(progress * math.pi * 2));

      double opacity;
      if (progress < 0.1) {
        opacity = progress / 0.1;
      } else if (progress > 0.85) {
        opacity = (1.0 - progress) / 0.15;
      } else {
        opacity = 1.0;
      }

      final paint = Paint()
        ..color = color.withValues(alpha: (opacity * 0.5).clamp(0.0, 1.0))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0;
      canvas.drawCircle(Offset(x, y), b.size / 2, paint);
    }
  }

  @override
  bool shouldRepaint(_BubblesPainter old) => old.t != t;
}
