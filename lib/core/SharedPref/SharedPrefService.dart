import 'package:shared_preferences/shared_preferences.dart';
import '../utils/consts/Strings.dart';

class SharedPrefrenceServices {
  late final SharedPreferences _pref;

  SharedPrefrenceServices(this._pref);

  Future<void> setAccessToken(String token) async {
    await _pref.setString(Const_Strings.access_token, token);
  }

  Future<void> setRefreshToken(String token) async {
    await _pref.setString(Const_Strings.refresh_token, token);
  }

  String? getAccessToken() {
    return _pref.getString(Const_Strings.access_token);
  }

  String? getRefreshToken() {
    return _pref.getString(Const_Strings.refresh_token);
  }

  Future<void> clearSharedPref() async {
    await _pref.clear();
  }
}
