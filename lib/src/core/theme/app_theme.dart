import 'package:flutter/material.dart';
import 'package:home_decor_app/src/core/color/app_colors.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
    colorScheme: ColorScheme.light(primary: AppColors.black),
    scaffoldBackgroundColor: AppColors.white
  );

  static ThemeData get dark => ThemeData(
      colorScheme: ColorScheme.dark(primary: AppColors.white),
      scaffoldBackgroundColor: AppColors.black
  );
}