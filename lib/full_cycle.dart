import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newflutter/modules/auth/cubit/login_cubit.dart';
import 'package:newflutter/modules/auth/cubit/send_otp_cubit.dart';
import 'package:newflutter/modules/auth/screens/login_screen.dart';
import 'package:newflutter/modules/events/cubit/events_cubit.dart';
import 'package:newflutter/modules/events/screens/events_screen.dart';
import 'package:newflutter/services/shared_preferences/preferences_helper.dart';
import 'package:newflutter/shared/functions/general_functions.dart';
import 'package:newflutter/shared/themes/app_theme.dart';
import 'package:newflutter/services/navigation/navigation.dart';

import 'modules/events/cubit/chechin_cubit.dart';
import 'modules/events/cubit/checkout_cubit.dart';
import 'modules/events/cubit/event_stats_cubit.dart';
import 'modules/events/cubit/event_zone_cubit.dart';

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
          child: MultiBlocProvider(
            providers: [
              BlocProvider<EventZoneCubit>(create: (context) => EventZoneCubit()),
              BlocProvider<EventsCubit>(create: (context) => EventsCubit()),
              BlocProvider<CheckinCubit>(create: (context) => CheckinCubit()),
              BlocProvider<SendOtpCubit>(create: (context) => SendOtpCubit()),
              BlocProvider<LoginCubit>(create: (context) => LoginCubit()),
              BlocProvider<EventStatsCubit>(create: (context) => EventStatsCubit()),
              BlocProvider<CheckOutCubit>(create: (context) => CheckOutCubit()),
            ],
            child: MaterialApp(
              theme: AppThemes.whiteTheme,
              title: 'FC Admin',
              debugShowCheckedModeBanner: false,
              navigatorKey: AppNavigation.navigatorKey,
              home:
              CacheHelper.getToken == null ?   LoginScreen() : const EventsScreen(),
            ),
          ),
        );
      },
    );
  }
}
