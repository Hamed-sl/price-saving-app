import 'package:flutter/material.dart';

class ThemeStyle {
  ThemeStyle();

// * must declare to ThemeData
  // static ShapeBorder get shapeMedium =>
  //     RoundedRectangleBorder(borderRadius: BorderRadius.circular(8));

// * theme data : must declare in ThemeProvider > light/dark theme
  static AppBarTheme appBarTheme(ColorScheme colors) {
    return AppBarTheme(
      backgroundColor: Colors.transparent, //colors.background,
      foregroundColor: colors.primary,
    );
  }

  static PageTransitionsTheme get pageTransitionsTheme =>
      const PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      );

//^ for get random color
// Color randomColor() {
//   return Color(Random().nextInt(0xFFFFFFFF));
// }

//^ set and get Custom Colors
// const linkColor = CustomColor(
//   name: 'Link Color',
//   color: Color(0xFF00B0FF),
// );
}
