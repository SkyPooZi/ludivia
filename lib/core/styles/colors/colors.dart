import 'package:flutter/material.dart';

class ColorsResources {
  static const Color colorsWhite = Color(0xFFFFFFFF);
  static const Color colorsBlack = Color(0xFF000000);
  static const Color colorsRed = Color(0xFFB32B09);

  static const Color yellow = Color(0xFFFFE100);
  static const Color black = Color(0xFF111111);
  static const Color offWhite = Color(0xFFFAFAF2);

  static const Color yellowOnLight = Color(0xFF7A6200);

  static const Color statusGreen = Color(0xFF2BD96B);
  static const Color statusRed = Color(0xFFE4002B);

  static const Color darkBackground = Color(0xFF111111);
  static const Color darkCard = Color(0xFF1E1E1E);
  static const Color darkCardAlt = Color(0xFF2A2A2A);
  static const Color darkLine = Color(0xFF2C2C2C);
  static const Color darkMuted = Color(0xFF9B9B93);

  static const Color lightBackground = Color(0xFFFAFAF2);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightCardAlt = Color(0xFFEDEDE0);
  static const Color lightLine = Color(0xFFD9D9CA);
  static const Color lightMuted = Color(0xFF6A6A62);

  static const Color shimmerBase = Color(0xFF2A2A2A);
  static const Color shimmerHighlight = Color(0xFF3A3A3A);
}

@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.card,
    required this.cardAlt,
    required this.line,
    required this.muted,
  });

  final Color card;
  final Color cardAlt;
  final Color line;
  final Color muted;

  static const AppColors dark = AppColors(
    card: ColorsResources.darkCard,
    cardAlt: ColorsResources.darkCardAlt,
    line: ColorsResources.darkLine,
    muted: ColorsResources.darkMuted,
  );

  static const AppColors light = AppColors(
    card: ColorsResources.lightCard,
    cardAlt: ColorsResources.lightCardAlt,
    line: ColorsResources.lightLine,
    muted: ColorsResources.lightMuted,
  );

  @override
  AppColors copyWith({Color? card, Color? cardAlt, Color? line, Color? muted}) {
    return AppColors(
      card: card ?? this.card,
      cardAlt: cardAlt ?? this.cardAlt,
      line: line ?? this.line,
      muted: muted ?? this.muted,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      card: Color.lerp(card, other.card, t)!,
      cardAlt: Color.lerp(cardAlt, other.cardAlt, t)!,
      line: Color.lerp(line, other.line, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
    );
  }
}

extension ThemeContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get cs => Theme.of(this).colorScheme;
  TextTheme get tt => Theme.of(this).textTheme;
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get accentText =>
      isDark ? ColorsResources.yellow : ColorsResources.yellowOnLight;
}
