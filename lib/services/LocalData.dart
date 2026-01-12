import 'package:shared_preferences/shared_preferences.dart';

class LocalDatabase{
  static const String isLoggedinKey = "isLoggedinKey" ;
  static const String localUID = "localUID";


  static Future<void> setLocalUID(int value) async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(localUID, value);
  }
  static Future<int?> getLocalUID() async{
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(localUID);
  }

  static Future<void> setLoggedIn(bool value) async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(isLoggedinKey, value);
  }
  static Future<bool> getLoogedIn() async{
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(isLoggedinKey) ?? false;
  }

  static Future<void> logOut() async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(isLoggedinKey);
    await prefs.remove(localUID);
  }

}