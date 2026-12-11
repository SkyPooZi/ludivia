import 'package:flutter/material.dart';

import '../colors/colors.dart';
import '../typography/text_styles.dart';

class Themes {
  static ThemeData get darkTheme => _build(
    brightness: Brightness.dark,
    background: ColorsResources.darkBackground,
    text: ColorsResources.offWhite,
    extension: AppColors.dark,
    card: ColorsResources.darkCard,
  );

  static ThemeData get lightTheme => _build(
    brightness: Brightness.light,
    background: ColorsResources.lightBackground,
    text: ColorsResources.black,
    extension: AppColors.light,
    card: ColorsResources.lightCard,
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required Color text,
    required AppColors extension,
    required Color card,
  }) {
    final isDark = brightness == Brightness.dark;
    final scheme = ColorScheme(
      brightness: brightness,
      primary: ColorsResources.yellow,
      onPrimary: ColorsResources.black,
      secondary: ColorsResources.statusGreen,
      onSecondary: ColorsResources.black,
      error: ColorsResources.statusRed,
      onError: ColorsResources.offWhite,
      surface: background,
      onSurface: text,
      outline: extension.line,
      surfaceContainerHighest: extension.cardAlt,
    );

    OutlineInputBorder border(Color c, {double w = 1.5}) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: BorderSide(color: c, width: w),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: kFontFamily,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      cardColor: card,
      dividerColor: extension.line,
      extensions: [extension],
      textTheme: _textTheme(text),
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: background,
        foregroundColor: text,
        centerTitle: false,
        titleTextStyle: tsHeadingExtraBold(text, 18),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: ColorsResources.yellow,
        foregroundColor: ColorsResources.black,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(0)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: false,
        floatingLabelStyle: tsLabelBold(text, 12),
        labelStyle: tsBodyRegular(extension.muted, 14),
        hintStyle: tsBodyRegular(extension.muted, 14),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        enabledBorder: border(
          isDark ? ColorsResources.offWhite : extension.line,
        ),
        focusedBorder: border(ColorsResources.yellow, w: 2),
        errorBorder: border(ColorsResources.statusRed),
        focusedErrorBorder: border(ColorsResources.statusRed, w: 2),
        errorStyle: tsCaption(ColorsResources.statusRed),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? ColorsResources.black
              : extension.muted,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? ColorsResources.yellow
              : extension.cardAlt,
        ),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: ColorsResources.yellow,
        inactiveTrackColor: extension.cardAlt,
        thumbColor: ColorsResources.yellow,
        overlayColor: ColorsResources.yellow.withValues(alpha: 0.15),
        trackHeight: 6,
        trackShape: const RectangularSliderTrackShape(),
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 9),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: ColorsResources.yellow,
        linearTrackColor: extension.cardAlt,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        titleTextStyle: tsHeadingExtraBold(text, 18),
        contentTextStyle: tsBodyRegular(text, 14),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: card,
        modalBackgroundColor: card,
        showDragHandle: false,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark
            ? ColorsResources.offWhite
            : ColorsResources.black,
        contentTextStyle: tsBodyMedium(
          isDark ? ColorsResources.black : ColorsResources.offWhite,
          13,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: extension.line,
        thickness: 1,
        space: 1,
      ),
      splashFactory: InkRipple.splashFactory,
    );
  }

  static TextTheme _textTheme(Color c) {
    return TextTheme(
      displayLarge: tsDisplayBlack(c, 48),
      displayMedium: tsDisplayBlack(c, 40),
      displaySmall: tsDisplayBlack(c, 32),
      headlineLarge: tsDisplayBlack(c, 28),
      headlineMedium: tsHeadingExtraBold(c, 24),
      headlineSmall: tsHeadingExtraBold(c, 20),
      titleLarge: tsHeadingExtraBold(c, 18),
      titleMedium: tsBodySemiBold(c, 16),
      titleSmall: tsBodySemiBold(c, 14),
      bodyLarge: tsBodyRegular(c, 16),
      bodyMedium: tsBodyRegular(c, 14),
      bodySmall: tsBodyRegular(c, 12),
      labelLarge: tsLabelBold(c, 14),
      labelMedium: tsLabelBold(c, 12),
      labelSmall: tsOverline(c),
    );
  }
}
