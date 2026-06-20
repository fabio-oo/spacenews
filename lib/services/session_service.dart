import 'package:shared_preferences/shared_preferences.dart';

class SessionService {

  static Future<void> saveLogin() async {

    final pref =
        await SharedPreferences
            .getInstance();

    pref.setBool(
      "login",
      true,
    );
  }

  static Future<bool> check() async {

    final pref =
        await SharedPreferences
            .getInstance();

    return pref.getBool(
          "login",
        ) ??
        false;
  }

  static Future<void> clear() async {

    final pref =
        await SharedPreferences
            .getInstance();

    pref.clear();
  }
}