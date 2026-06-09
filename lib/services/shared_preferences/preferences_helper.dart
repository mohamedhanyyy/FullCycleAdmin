import 'package:shared_preferences/shared_preferences.dart';

import '../../modules/auth/screens/login_screen.dart';
import '../navigation/navigation.dart';

class CacheHelper {
  static late SharedPreferences preferences;

  static Future<void> init() async {
    preferences = await SharedPreferences.getInstance();
  }

  static Future<void> saveToken({required String token}) async {
    await preferences.setString('token', token);
  }

  static get getToken {
    return preferences.getString('token');
  }

  static Future<void> saveSwitch({required bool val}) async {
    await preferences.setBool('switch', val);
  }

  static bool get getSwitch {
    return preferences.getBool('switch') ?? false;
  }

  static Future<void> saveRefreshToken({required String refreshToken}) async {
    await preferences.setString('refreshToken', refreshToken);
  }

  static get getRefreshToken {
    return preferences.getString('refreshToken');
  }

  static String get url {
    return preferences.getBool('switch') == true
        //second open
        ? 'http://10.2.104.10/celebration/API/'
        //first open
        : 'https://es.kkma.edu.sa/celebration/API/';
  }

  static Future<void> logOut() async {
    await preferences.remove('token');
    await preferences.remove('refreshToken');
    AppNavigation.navigateOffAll(LoginScreen());
  }
}
