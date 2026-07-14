import 'package:flutter/material.dart';
import '../../app_core/app_constants/app_assets.dart';

class SubHero extends StatefulWidget {
  const SubHero({super.key, required this.stage, this.size = 180.0, this.reduced = false});
  final int stage;
  final double size;
  final bool reduced;

  @override
  State<SubHero> createState() => _SubHeroState();
}

class _SubHeroState extends State<SubHero> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _bob;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 5000));
    _bob = Tween(begin: -10.0, end: 10.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
    if (!widget.reduced) _ctrl.repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final asset = AppAssets.submarines[widget.stage.clamp(0, 5)];
    if (widget.reduced) {
      return Image.asset(asset, width: widget.size, height: widget.size, fit: BoxFit.contain);
    }
    return AnimatedBuilder(
      animation: _bob,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, _bob.value),
        child: child,
      ),
      child: Image.asset(asset, width: widget.size, height: widget.size, fit: BoxFit.contain),
    );
  }
}
