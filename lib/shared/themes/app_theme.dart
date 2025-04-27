import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newflutter/shared/themes/palette.dart';

import '../../core/resources/colors.dart';

class AppThemes {
  static ThemeData whiteTheme = ThemeData(
    hintColor: AppColors.primaryColor,

    dividerTheme: const DividerThemeData(color: Colors.transparent),
    fontFamily: 'Cairo',
    primaryColor: AppColors.primaryColor,
    scaffoldBackgroundColor: AppColors.whiteColor,
    cardColor: AppColors.whiteColor,
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        color: AppColors.primaryColor,
        fontFamily: 'Cairo',
      ),
      titleMedium: TextStyle(
        color: AppColors.primaryColor,
        fontFamily: 'Cairo',
      ),
      titleSmall: TextStyle(
        color: AppColors.primaryColor,
        fontFamily: 'Cairo',
      ),
      bodyLarge: TextStyle(
        color: AppColors.primaryColor,
        fontFamily: 'Cairo',
      ),
      bodyMedium: TextStyle(
        color: AppColors.primaryColor,
        fontFamily: 'Cairo',
      ),
      bodySmall: TextStyle(
        color: AppColors.primaryColor,
        fontFamily: 'Cairo',
      ),
    ),
    splashColor: Colors.transparent,
    appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(size: 13.sp),
      titleSpacing: 0,
      elevation: 0,
    ),
    secondaryHeaderColor: AppColors.whiteColor,
    highlightColor: Colors.transparent,
    textSelectionTheme:
    const TextSelectionThemeData(cursorColor: AppColors.primaryColor),
    hoverColor: Colors.transparent,
    colorScheme: ColorScheme.fromSwatch(
      primarySwatch: Palette.kToDark,
    ).copyWith(surface: AppColors.whiteColor),
  );
  //dark theme
 }
