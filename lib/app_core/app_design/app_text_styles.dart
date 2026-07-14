import 'package:flutter/material.dart';

class AppTextStyles {
  final TextDisplay display;
  final TextBody body;
  const AppTextStyles({required this.display, required this.body});

  factory AppTextStyles.defaultStyles() => AppTextStyles(
    display: TextDisplay(),
    body: TextBody(),
  );
}

class TextDisplay {
  TextStyle get hXl => const TextStyle(
    fontFamily: 'Fredoka', fontSize: 30, fontWeight: FontWeight.w600,
    letterSpacing: 0.2, decoration: TextDecoration.none,
  );
  TextStyle get hLg => const TextStyle(
    fontFamily: 'Fredoka', fontSize: 23, fontWeight: FontWeight.w600,
    decoration: TextDecoration.none,
  );
  TextStyle get hMd => const TextStyle(
    fontFamily: 'Fredoka', fontSize: 18, fontWeight: FontWeight.w600,
    decoration: TextDecoration.none,
  );
  TextStyle num(double size) => TextStyle(
    fontFamily: 'Fredoka', fontSize: size, fontWeight: FontWeight.w600,
    fontFeatures: const [FontFeature.tabularFigures()],
    decoration: TextDecoration.none,
  );
  TextStyle get wordmark => const TextStyle(
    fontFamily: 'Fredoka', fontSize: 42, fontWeight: FontWeight.w600,
    letterSpacing: 4, decoration: TextDecoration.none,
  );
}

class TextBody {
  TextStyle get eyebrow => const TextStyle(
    fontFamily: 'Nunito', fontSize: 11, fontWeight: FontWeight.w800,
    letterSpacing: 2.4, decoration: TextDecoration.none,
  );
  TextStyle get regular => const TextStyle(
    fontFamily: 'Nunito', fontSize: 12.5, fontWeight: FontWeight.w400,
    decoration: TextDecoration.none,
  );
  TextStyle get semi => const TextStyle(
    fontFamily: 'Nunito', fontSize: 12.5, fontWeight: FontWeight.w600,
    decoration: TextDecoration.none,
  );
  TextStyle get label => const TextStyle(
    fontFamily: 'Nunito', fontSize: 10, fontWeight: FontWeight.w600,
    decoration: TextDecoration.none,
  );
}

extension AppTextStylesX on BuildContext {
  AppTextStyles get textStyles => AppTextStyles.defaultStyles();
}
