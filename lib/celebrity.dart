import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newflutter/modules/auth/cubit/login_cubit.dart';
import 'package:newflutter/modules/auth/cubit/send_otp_cubit.dart';
import 'package:newflutter/modules/auth/screens/login_screen.dart';
import 'package:newflutter/services/shared_preferences/preferences_helper.dart';
import 'package:newflutter/shared/functions/general_functions.dart';
import 'package:newflutter/shared/themes/app_theme.dart';
import 'package:newflutter/services/navigation/navigation.dart';
import 'modules/events/cubit/chechin_cubit.dart';
import 'modules/events/screens/event_details_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      useInheritedMediaQuery: true,
      builder: (context, child) {
        return GestureDetector(
          onTap: GeneralFunctions.hideKeyboard,
          child: MultiBlocProvider(
            providers: [
              BlocProvider<CheckinCubit>(create: (context) => CheckinCubit()),
              BlocProvider<SendOtpCubit>(create: (context) => SendOtpCubit()),
              BlocProvider<LoginCubit>(create: (context) => LoginCubit()),
            ],
            child: MaterialApp(
              theme: AppThemes.whiteTheme,
              title: 'Celebrity Checkin',
              debugShowCheckedModeBanner: false,
              navigatorKey: AppNavigation.navigatorKey,
              home: CacheHelper.getToken == null
                  ? LoginScreen()
                  : const EventDetailsScreen(),
            ),
          ),
        );
      },
    );
  }
}
