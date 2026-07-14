import 'package:flutter/material.dart';

class PearlIcon extends StatelessWidget {
  const PearlIcon({super.key, this.size = 14.0});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          center: Alignment(-0.3, -0.3),
          radius: 0.8,
          colors: [
            Color.fromRGBO(255, 255, 255, 1),
            Color.fromRGBO(216, 236, 255, 1),
            Color.fromRGBO(143, 191, 224, 1),
            Color.fromRGBO(92,  147, 184, 1),
          ],
          stops: [0.0, 0.38, 0.72, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color.fromRGBO(56, 225, 255, 0.4),
            blurRadius: size * 0.5,
            spreadRadius: 0,
          ),
        ],
      ),
    );
  }
}
