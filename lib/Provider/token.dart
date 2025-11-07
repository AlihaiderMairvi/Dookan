import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TokenProvider extends ChangeNotifier {
  String _token = '';

  String getToken() => _token;

  /// Save token in memory + local storage
  Future<void> setToken(String val) async {
    _token = val;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', val);
    notifyListeners();
  }

  /// Load token when app starts
  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token') ?? '';
    notifyListeners();
  }

  /// Logout — remove token
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    _token = '';
    notifyListeners();
  }
}
