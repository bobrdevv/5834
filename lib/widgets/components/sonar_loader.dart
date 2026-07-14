import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../app_core/app_design/app_color_scheme.dart';

class SonarLoader extends StatefulWidget {
  const SonarLoader({super.key, this.size = 120.0, this.reduced = false});
  final double size;
  final bool reduced;

  @override
  State<SonarLoader> createState() => _SonarLoaderState();
}

class _SonarLoaderState extends State<SonarLoader> with TickerProviderStateMixin {
  late List<AnimationController> _rings;
  late AnimationController _sweep;

  @override
  void initState() {
    super.initState();
    _sweep = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600))
      ..repeat();
    _rings = List.generate(3, (i) {
      final ctrl = AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 2100 + i * 100),
      );
      Future.delayed(Duration(milliseconds: i * 400), () {
        if (mounted && !widget.reduced) ctrl.repeat();
      });
      return ctrl;
    });
  }

  @override
  void dispose() {
    _sweep.dispose();
    for (final c in _rings) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.reduced) {
      return SizedBox(
        width: widget.size, height: widget.size,
        child: CustomPaint(painter: _SonarPainter(rings: [0.5], sweep: 0.0)),
      );
    }
    return AnimatedBuilder(
      animation: Listenable.merge([_sweep, ..._rings]),
      builder: (context, child) => SizedBox(
        width: widget.size, height: widget.size,
        child: CustomPaint(
          painter: _SonarPainter(
            rings: _rings.map((c) => c.value).toList(),
            sweep: _sweep.value,
          ),
        ),
      ),
    );
  }
}

class _SonarPainter extends CustomPainter {
  _SonarPainter({required this.rings, required this.sweep});
  final List<double> rings;
  final double sweep;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxR = size.width / 2;

    final sweepGradient = SweepGradient(
      startAngle: -math.pi / 2,
      endAngle: math.pi * 1.5,
      colors: const [
        Color.fromRGBO(56, 225, 255, 0.5),
        Color.fromRGBO(56, 225, 255, 0.0),
      ],
      transform: GradientRotation(sweep * math.pi * 2),
    );

    final sweepPaint = Paint()
      ..shader = sweepGradient.createShader(Rect.fromCircle(center: center, radius: maxR));
    canvas.drawCircle(center, maxR, sweepPaint);

    for (final t in rings) {
      final scale = 0.2 + t * 0.8;
      final opacity = (1.0 - t).clamp(0.0, 0.9);
      final ringPaint = Paint()
        ..color = AppColors.brand.cyan.withValues(alpha: opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;
      canvas.drawCircle(center, maxR * scale, ringPaint);
    }
  }

  @override
  bool shouldRepaint(_SonarPainter old) => old.sweep != sweep || old.rings != rings;
}
