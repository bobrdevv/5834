import 'package:flutter/material.dart';

abstract final class ColorUtils {
  static Color fromHex(String hex) {
    final h = hex.replaceFirst('#', '');
    return Color(int.parse('FF$h', radix: 16));
  }
}
