// lib/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  static final lightNepaliTheme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.green,
    useMaterial3: false,
    scaffoldBackgroundColor: Colors.grey[50],
    fontFamily: 'NotoSansDevanagari',
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontFamily: 'NotoSansDevanagari'),
      bodyMedium: TextStyle(fontFamily: 'NotoSansDevanagari'),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.green,
      foregroundColor: Colors.white,
      titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    ),
    extensions: const [
      AppGradientColors(
        topColor: Color.fromARGB(255, 90, 143, 208),
        bottomColor: Color.fromARGB(255, 79, 79, 123),
        secondaryTop: Color.fromARGB(255, 62, 211, 102),

        secondaryBottom: Color.fromARGB(255, 8, 155, 52),
      ),
    ],
  );

  static final lightEnglishTheme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.green,
    useMaterial3: false,
    scaffoldBackgroundColor: Colors.grey[50],

    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.green,
      foregroundColor: Colors.white,
      titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    ),
    extensions: const [
      AppGradientColors(
        topColor: Color.fromARGB(255, 208, 230, 246),
        bottomColor: Color.fromRGBO(14, 101, 123, 0.612),
        secondaryTop: Color.fromARGB(255, 62, 211, 102),
        secondaryBottom: Color.fromARGB(255, 8, 155, 52),
      ),
    ],
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: false,
    primarySwatch: Colors.green,
    extensions: const [
      AppGradientColors(
        topColor: Color.fromARGB(255, 90, 143, 208),
        bottomColor: Color.fromARGB(255, 79, 79, 123),
        secondaryTop: Color.fromARGB(255, 62, 211, 102),

        secondaryBottom: Color.fromARGB(255, 8, 155, 52),
      ),
    ],
  );
}

class AppGradientColors extends ThemeExtension<AppGradientColors> {
  final Color topColor;
  final Color bottomColor;
  final Color secondaryTop;
  final Color secondaryBottom;

  const AppGradientColors({
    required this.topColor,
    required this.bottomColor,
    required this.secondaryTop,
    required this.secondaryBottom,
  });

  @override
  AppGradientColors copyWith({
    Color? topColor,
    Color? bottomColor,
    Color? secondaryTop,
    Color? secondaryBottom,
  }) {
    return AppGradientColors(
      topColor: topColor ?? this.topColor,
      bottomColor: bottomColor ?? this.bottomColor,
      secondaryTop: secondaryTop ?? this.secondaryTop,
      secondaryBottom: secondaryBottom ?? this.secondaryBottom,
    );
  }

  @override
  AppGradientColors lerp(ThemeExtension<AppGradientColors>? other, double t) {
    if (other is! AppGradientColors) return this;
    return AppGradientColors(
      topColor: Color.lerp(topColor, other.topColor, t)!,
      bottomColor: Color.lerp(bottomColor, other.bottomColor, t)!,
      secondaryTop: Color.lerp(secondaryTop, other.secondaryTop, t)!,
      secondaryBottom: Color.lerp(secondaryBottom, other.secondaryBottom, t)!,
    );
  }
}
