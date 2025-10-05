import 'package:hive_flutter/hive_flutter.dart';

class StorageService {
  static const String _userBox = 'user_box';
  static const String _settingsBox = 'settings_box';
  static const String _cacheBox = 'cache_box';
  
  static late Box _userBoxInstance;
  static late Box _settingsBoxInstance;
  static late Box _cacheBoxInstance;
  
  static Future<void> init() async {
    _userBoxInstance = await Hive.openBox(_userBox);
    _settingsBoxInstance = await Hive.openBox(_settingsBox);
    _cacheBoxInstance = await Hive.openBox(_cacheBox);
  }
  
  // User Data
  static Future<void> saveUserData(String key, dynamic value) async {
    await _userBoxInstance.put(key, value);
  }
  
  static dynamic getUserData(String key) {
    return _userBoxInstance.get(key);
  }
  
  static Future<void> deleteUserData(String key) async {
    await _userBoxInstance.delete(key);
  }
  
  static Future<void> clearUserData() async {
    await _userBoxInstance.clear();
  }
  
  // Settings
  static Future<void> saveSetting(String key, dynamic value) async {
    await _settingsBoxInstance.put(key, value);
  }
  
  static dynamic getSetting(String key, {dynamic defaultValue}) {
    return _settingsBoxInstance.get(key, defaultValue: defaultValue);
  }
  
  // Cache
  static Future<void> saveCache(String key, dynamic value) async {
    await _cacheBoxInstance.put(key, value);
  }
  
  static dynamic getCache(String key) {
    return _cacheBoxInstance.get(key);
  }
  
  static Future<void> clearCache() async {
    await _cacheBoxInstance.clear();
  }
  
  // Onboarding
  static Future<void> setOnboardingCompleted(bool value) async {
    await saveSetting('onboarding_completed', value);
  }
  
  static bool isOnboardingCompleted() {
    return getSetting('onboarding_completed', defaultValue: false);
  }
  
  // User Type
  static Future<void> setUserType(String type) async {
    await saveUserData('user_type', type);
  }
  
  static String? getUserType() {
    return getUserData('user_type');
  }
  
  // Auth Token
  static Future<void> setAuthToken(String token) async {
    await saveUserData('auth_token', token);
  }
  
  static String? getAuthToken() {
    return getUserData('auth_token');
  }
  
  static Future<void> clearAuthToken() async {
    await deleteUserData('auth_token');
  }
}

