import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

class StorageService {
  static StorageService? _instance;
  static SharedPreferences? _prefs;

  StorageService._();

  static Future<StorageService> getInstance() async {
    _instance ??= StorageService._();
    _prefs ??= await SharedPreferences.getInstance();
    return _instance!;
  }

  // Login State
  Future<bool> setLoggedIn(bool value) async {
    return await _prefs!.setBool(AppConstants.keyIsLoggedIn, value);
  }

  bool get isLoggedIn => _prefs!.getBool(AppConstants.keyIsLoggedIn) ?? false;

  // Username
  Future<bool> setUsername(String value) async {
    return await _prefs!.setString(AppConstants.keyUsername, value);
  }

  String get username => _prefs!.getString(AppConstants.keyUsername) ?? '';

  // User Role
  Future<bool> setUserRole(String value) async {
    return await _prefs!.setString(AppConstants.keyUserRole, value);
  }

  String get userRole => _prefs!.getString(AppConstants.keyUserRole) ?? '';

  // Display Name
  Future<bool> setDisplayName(String value) async {
    return await _prefs!.setString(AppConstants.keyDisplayName, value);
  }

  String get displayName => _prefs!.getString(AppConstants.keyDisplayName) ?? '';

  // Save all user data
  Future<void> saveUserSession({
    required String username,
    required String role,
    required String displayName,
  }) async {
    await setLoggedIn(true);
    await setUsername(username);
    await setUserRole(role);
    await setDisplayName(displayName);
  }

  // Clear all user data
  Future<void> clearSession() async {
    await _prefs!.remove(AppConstants.keyIsLoggedIn);
    await _prefs!.remove(AppConstants.keyUsername);
    await _prefs!.remove(AppConstants.keyUserRole);
    await _prefs!.remove(AppConstants.keyDisplayName);
  }
}
