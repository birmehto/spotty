import 'package:flutter/material.dart';

import 'app_pallet.dart';

class AppTheme {
  static OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderSide: BorderSide(color: color, width: 2),
    borderRadius: BorderRadius.all(Radius.circular(10)),
  );
  static final appDarkTheme = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppPallete.backgroundColor,

    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsetsGeometry.all(20),
      enabledBorder: _border(AppPallete.borderColor),
      focusedBorder: _border(AppPallete.gradient2),
    ),
  );
}
