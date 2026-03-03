import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fintrack/src/constants/app_constants.dart';

class SecureStorage {
  static final SecureStorage _instance = SecureStorage._internal();
  factory SecureStorage() => _instance;
  SecureStorage._internal();

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // Auth tokens
  Future<void> saveAuthToken(String token) async {
    await _storage.write(key: AppConstants.authTokenKey, value: token);
  }

  Future<String?> getAuthToken() async {
    return await _storage.read(key: AppConstants.authTokenKey);
  }

  Future<void> deleteAccessToken() async {
    await _storage.delete(key: AppConstants.authTokenKey);
  }

  Future<void> saveRefreshToken(String token) async {
    await _storage.write(key: AppConstants.refreshTokenKey, value: token);
  }

  Future<String?> getRefreshToken() async {
    return await _storage.read(key: AppConstants.refreshTokenKey);
  }

  Future<void> deleteRefreshToken() async {
    await _storage.delete(key: AppConstants.refreshTokenKey);
  }

  // User data
  Future<void> saveUserData(String userData) async {
    await _storage.write(key: AppConstants.userDataKey, value: userData);
  }

  Future<String?> getUserData() async {
    return await _storage.read(key: AppConstants.userDataKey);
  }

  Future<void> deleteUserData() async {
    await _storage.delete(key: AppConstants.userDataKey);
  }

  // Biometric settings
  Future<void> setBiometricEnabled(bool enabled) async {
    await _storage.write(
      key: AppConstants.biometricEnabledKey,
      value: enabled.toString(),
    );
  }

  Future<bool> isBiometricEnabled() async {
    final value = await _storage.read(key: AppConstants.biometricEnabledKey);
    return value == 'true';
  }

  Future<void> deleteBiometricSetting() async {
    await _storage.delete(key: AppConstants.biometricEnabledKey);
  }

  // App PIN
  Future<void> saveAppPin(String pin) async {
    await _storage.write(key: 'app_pin', value: pin);
  }

  Future<String?> getAppPin() async {
    return await _storage.read(key: 'app_pin');
  }

  Future<void> deleteAppPin() async {
    await _storage.delete(key: 'app_pin');
  }

  // Clear all secure data
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }

  // Clear auth data only
  Future<void> clearAuthData() async {
    await deleteAccessToken();
    await deleteRefreshToken();
  }

  // Clear user data
  Future<void> clearUserData() async {
    await deleteUserData();
  }

  // Clear all user-related data (auth + user data)
  Future<void> clearAllUserData() async {
    await clearAuthData();
    await clearUserData();
    await deleteAppPin();
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    final token = await getAuthToken();
    return token != null && token.isNotEmpty;
  }

  // Get all stored keys (for debugging)
  Future<Map<String, String>> getAllValues() async {
    return await _storage.readAll();
  }

  // Check if key exists
  Future<bool> containsKey(String key) async {
    return await _storage.containsKey(key: key);
  }

  // Remove specific key
  Future<void> remove(String key) async {
    await _storage.delete(key: key);
  }

  Future<void> init() async {}
}