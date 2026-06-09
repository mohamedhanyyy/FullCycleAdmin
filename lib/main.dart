import 'package:flutter/material.dart';
import 'package:newflutter/services/shared_preferences/preferences_helper.dart';
import 'package:newflutter/shared/functions/general_functions.dart';
import 'package:newflutter/celebrity.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  GeneralFunctions.setPreferredOrientation();
  CacheHelper.init().then((val) {
    runApp(MyApp());
  });
}
