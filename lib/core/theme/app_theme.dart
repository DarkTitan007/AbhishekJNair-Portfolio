import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,

    scaffoldBackgroundColor:
        AppColors.background,

    brightness: Brightness.dark,

    textTheme:
        GoogleFonts.poppinsTextTheme(
      ThemeData.dark().textTheme,
    ),

    colorScheme: ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
    ),
  );
}