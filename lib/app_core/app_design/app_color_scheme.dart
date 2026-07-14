import 'package:flutter/material.dart';

sealed class AppColors {
  static const Base base = Base();
  static const Brand brand = Brand();
  static const Rarity rarity = Rarity();
  static const Gradients gradients = Gradients();
}

class Base {
  const Base();
  final Color abyss    = const Color.fromRGBO(4,   17,  30,  1);
  final Color deep     = const Color.fromRGBO(8,   34,  56,  1);
  final Color mid      = const Color.fromRGBO(14,  58,  82,  1);
  final Color shallow  = const Color.fromRGBO(22,  96,  127, 1);
  final Color lagoon   = const Color.fromRGBO(31,  143, 168, 1);
  final Color ink      = const Color.fromRGBO(234, 246, 255, 1);
  final Color inkSoft  = const Color.fromRGBO(234, 246, 255, 0.66);
  final Color inkFaint = const Color.fromRGBO(234, 246, 255, 0.40);
  final Color line     = const Color.fromRGBO(120, 200, 235, 0.16);
  final Color white    = const Color.fromRGBO(255, 255, 255, 1);
  final Color transparent = const Color.fromRGBO(0, 0, 0, 0);
  final Color chipBg     = const Color.fromRGBO(6,   26,  40,  0.55);
  final Color tabInactive = const Color.fromRGBO(160, 205, 225, 0.55);
  final Color danger      = const Color.fromRGBO(255, 77,  77,  1);
  final Color shadowDark  = const Color.fromRGBO(0,   0,   0,   0.40);
}

class Brand {
  const Brand();
  final Color cyan     = const Color.fromRGBO(56,  225, 255, 1);
  final Color cyanDim  = const Color.fromRGBO(29,  159, 196, 1);
  final Color aqua     = const Color.fromRGBO(42,  215, 196, 1);
  final Color gold       = const Color.fromRGBO(255, 209, 92,  1);
  final Color goldDeep   = const Color.fromRGBO(245, 166, 35,  1);
  final Color pearl      = const Color.fromRGBO(234, 246, 255, 1);
  final Color buttonText = const Color.fromRGBO(4,   36,  58,  1);
}

class Rarity {
  const Rarity();
  final Color common    = const Color.fromRGBO(143, 166, 189, 1);
  final Color rare      = const Color.fromRGBO(58,  166, 255, 1);
  final Color epic      = const Color.fromRGBO(176, 107, 255, 1);
  final Color legendary = const Color.fromRGBO(255, 176, 46,  1);
  final Color mythic    = const Color.fromRGBO(255, 77,  141, 1);

  Color forId(String id) {
    switch (id) {
      case 'common':    return common;
      case 'rare':      return rare;
      case 'epic':      return epic;
      case 'legendary': return legendary;
      case 'mythic':    return mythic;
      default:          return common;
    }
  }
}

class Gradients {
  const Gradients();

  LinearGradient get appBackground => const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color.fromRGBO(13,  71,  99,  1),
      Color.fromRGBO(8,   42,  64,  1),
      Color.fromRGBO(5,   26,  44,  1),
      Color.fromRGBO(4,   17,  30,  1),
    ],
    stops: [0.0, 0.26, 0.55, 1.0],
  );

  LinearGradient get diveButton => const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color.fromRGBO(122, 240, 255, 1),
      Color.fromRGBO(56,  225, 255, 1),
      Color.fromRGBO(20,  180, 221, 1),
    ],
    stops: [0.0, 0.45, 1.0],
  );

  LinearGradient get wordmark => const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color.fromRGBO(234, 250, 255, 1),
      Color.fromRGBO(127, 230, 255, 1),
      Color.fromRGBO(56,  225, 255, 1),
    ],
  );

  LinearGradient glassSurface(double angle) => LinearGradient(
    transform: GradientRotation(angle),
    colors: const [
      Color.fromRGBO(28, 86, 116, 0.42),
      Color.fromRGBO(8,  32, 50,  0.55),
    ],
  );
}

class AppColorScheme {
  const AppColorScheme({
    required this.base,
    required this.brand,
    required this.rarity,
  });
  final Base base;
  final Brand brand;
  final Rarity rarity;
  static const Gradients gradients = Gradients();

  static const AppColorScheme light = AppColorScheme(
    base: Base(), brand: Brand(), rarity: Rarity(),
  );
  static const AppColorScheme dark = AppColorScheme(
    base: Base(), brand: Brand(), rarity: Rarity(),
  );
}

extension AppColorsX on BuildContext {
  AppColorScheme get colors {
    final brightness = Theme.of(this).brightness;
    return brightness == Brightness.dark
        ? AppColorScheme.dark
        : AppColorScheme.light;
  }
}
