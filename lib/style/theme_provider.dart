import 'package:flutter/material.dart';

import 'font_provider.dart';
import 'theme_style.dart';

class ThemeProvider {
  ThemeProvider();

  // everything must declare here
  ThemeData light({required Color targetColor}) {
    final colorScheme = ColorScheme.fromSeed(
      brightness: Brightness.light,
      seedColor: targetColor,
    );
    // const backgroundColor = Color.fromRGBO(241, 241, 241, 1.0);
    return ThemeData.light().copyWith(
      pageTransitionsTheme: ThemeStyle.pageTransitionsTheme,
      colorScheme: colorScheme,
      appBarTheme: ThemeStyle.appBarTheme(colorScheme),
      // scaffoldBackgroundColor: backgroundColor,
      // iconButtonTheme: IconButtonThemeData(style: ButtonStyle())
      textTheme: FontProvider.textTheme(), //! Editors has problem with declare Fonts here! (2023 sep)
    );
  }

  ThemeData dark({required Color targetColor}) {
    final colorScheme = ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: targetColor,
    );
    // const backgroundColor = Color.fromRGBO(241, 241, 241, 1.0);
    return ThemeData.dark().copyWith(
      pageTransitionsTheme: ThemeStyle.pageTransitionsTheme,
      colorScheme: colorScheme,
      appBarTheme: ThemeStyle.appBarTheme(colorScheme),
      // scaffoldBackgroundColor: backgroundColor,
      // iconButtonTheme: IconButtonThemeData(style: ButtonStyle())
      textTheme: FontProvider.textTheme(), //! Editors has problem with declare Fonts here! (2023 sep)
    );
  }

  // for platform auto brightness mode
  ThemeData theme(BuildContext context, {required Color targetColor}) {
    // final brightness = MediaQuery.of(context).platformBrightness;
    final brightness = MediaQuery.platformBrightnessOf(context);
    return brightness == Brightness.light
        ? light(targetColor: targetColor)
        : dark(targetColor: targetColor);
  }
}
