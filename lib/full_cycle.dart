 import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newflutter/modules/home/screens/home_screen.dart';

import 'package:newflutter/services/shared_preferences/preferences_helper.dart';
import 'package:newflutter/shared/functions/general_functions.dart';
import 'package:newflutter/shared/themes/app_theme.dart';
import 'package:newflutter/services/navigation/navigation.dart';

import 'modules/auth/screens/login_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      useInheritedMediaQuery: true,
      builder: (context, cont) {
        return GestureDetector(
          onTap: GeneralFunctions.hideKeyboard,
          child: MaterialApp(
            darkTheme: AppThemes.darkTheme,
            theme: AppThemes.whiteTheme,
            title: 'FullCycle',
            themeMode: PreferencesHelper.getTheme == 'light'
                ? ThemeMode.light
                : ThemeMode.dark,
            debugShowCheckedModeBanner: false,
            navigatorKey: AppNavigation.navigatorKey,
            home: const HomeScreen(),
          ),
        );
      },
    );
  }
}
