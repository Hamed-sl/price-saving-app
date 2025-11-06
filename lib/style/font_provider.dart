import 'package:flutter/material.dart';

class FontProvider {
  FontProvider();
  static TextTheme textTheme() {

    const baseStyle = TextStyle(
      overflow: TextOverflow.ellipsis,
      fontFamily: 'Vazirmatn',
    );

    return TextTheme(
      labelSmall: baseStyle.copyWith(fontSize: 11),
      labelMedium: baseStyle.copyWith(fontSize: 12),
      labelLarge: baseStyle.copyWith(fontSize: 14),
      bodySmall: baseStyle.copyWith(fontSize: 12),
      bodyMedium: baseStyle.copyWith(fontSize: 14),
      bodyLarge: baseStyle.copyWith(fontSize: 16),
      titleSmall: baseStyle.copyWith(fontSize: 14),
      titleMedium: baseStyle.copyWith(fontSize: 16),
      titleLarge: baseStyle.copyWith(fontSize: 22),
      headlineSmall: baseStyle.copyWith(fontSize: 24),
      headlineMedium: baseStyle.copyWith(fontSize: 28),
      headlineLarge: baseStyle.copyWith(fontSize: 32),
    );
  }

  static const fontVariation100 = [FontVariation('wght', 100)];
  static const fontVariation200 = [FontVariation('wght', 200)];
  static const fontVariation300 = [FontVariation('wght', 300)];
  static const fontVariation400 = [FontVariation('wght', 400)];
  static const fontVariation500 = [FontVariation('wght', 500)];
  static const fontVariation600 = [FontVariation('wght', 600)];
  static const fontVariation700 = [FontVariation('wght', 700)];
  static const fontVariation800 = [FontVariation('wght', 800)];
  static const fontVariation900 = [FontVariation('wght', 900)];
}

//?
// final textTheme = Theme.of(context).textTheme;
// Text(
//   'سلام این یک تست است',
//   style: textTheme.headlineMedium!.copyWith(
//     fontVariations: FontProvider.fontVariation100,
//   ),
// ),