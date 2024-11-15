import 'package:flutter/material.dart';
import 'package:newflutter/services/dio_helper/dio_helper.dart';
import 'package:newflutter/services/shared_preferences/preferences_helper.dart';
import 'package:newflutter/shared/functions/general_functions.dart';
import 'package:newflutter/full_cycle.dart';
import 'shared/functions/restart_app.dart';

Future<void> main() async {
   WidgetsFlutterBinding.ensureInitialized();
  DioHelper.init();
  GeneralFunctions.setPreferredOrientation();

  PreferencesHelper.init().then((_) {
    runApp(
      const RestartWidget(child: MyApp()),
    );
  });
}
