import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  CacheHelper(this._prefs);

  final SharedPreferences _prefs;

  static const _userNameKey = 'user_name';

  static Future<CacheHelper> create() async =>
      CacheHelper(await SharedPreferences.getInstance());

  Future<bool> setUserName(String name) =>
      _prefs.setString(_userNameKey, name);

  String? getUserName() => _prefs.getString(_userNameKey);

  Future<bool> removeUserName() => _prefs.remove(_userNameKey);
}
