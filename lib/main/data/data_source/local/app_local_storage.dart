import 'package:shared_preferences/shared_preferences.dart';

class AppLocalStorage {
  // shared pref instance
  final SharedPreferences _sharedPreference;
  // constructor
  AppLocalStorage(this._sharedPreference);

  Future<void> set(String key, String data) {
    return _sharedPreference.setString(key, data);
  }

  String? load(String key) {
    return _sharedPreference.getString(key);
  }

  Future<void> delete(String key) {
    return _sharedPreference.setString(key, '');
  }
}
