import 'package:assignment/core/resources/StringsManager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager{
  static late SharedPreferences _prefs;
  static Future<void>init()async {
    _prefs = await SharedPreferences.getInstance();
  }
  static Future<void> setOnboardingSeen()async{
    await _prefs.setBool(StringsManager.setOnboardingSeen, true);
  }
  static bool getOnboardingSeen() {
    return _prefs.getBool(StringsManager.setOnboardingSeen) ?? false;
  }
}