import 'package:fintrack/src/models/user/user_response.dart';
import 'package:fintrack/src/services/storage/local_storage.dart';
import 'package:fintrack/src/constants/app_constants.dart';

class PreferencesService {
  final LocalStorage _localStorage = LocalStorage();

  // Theme preferences
  Future<void> setThemeMode(String themeMode) async {
    await _localStorage.setString(AppConstants.themeModeKey, themeMode);
  }

  Future<void> saveThemeMode(String themeMode) async {
    await _localStorage.setString(AppConstants.themeModeKey, themeMode);
  }

  Future<String?> getThemeMode() async {
    return _localStorage.getString(AppConstants.themeModeKey);
  }

  // Language preferences
  Future<void> setLanguage(String languageCode) async {
    await _localStorage.setString(AppConstants.languageKey, languageCode);
  }

  Future<String?> getLanguage() async {
    return _localStorage.getString(AppConstants.languageKey);
  }

  // Currency preferences
  Future<void> setCurrency(String currency) async {
    await _localStorage.setString(AppConstants.currencyKey, currency);
  }

  Future<String?> getCurrency() async {
    return _localStorage.getString(AppConstants.currencyKey);
  }

  // First launch flag
  Future<void> setFirstLaunch(bool isFirstLaunch) async {
    await _localStorage.setBool(AppConstants.firstLaunchKey, isFirstLaunch);
  }

  Future<bool> isFirstLaunch() async {
    return _localStorage.getBool(AppConstants.firstLaunchKey) ?? true;
  }

  // App settings
  Future<void> setNotificationsEnabled(bool enabled) async {
    await _localStorage.setBool('notifications_enabled', enabled);
  }

  Future<bool> areNotificationsEnabled() async {
    return _localStorage.getBool('notifications_enabled') ?? true;
  }

  Future<void> setBiometricEnabled(bool enabled) async {
    await _localStorage.setBool('biometric_auth_enabled', enabled);
  }

  Future<bool> isBiometricEnabled() async {
    return _localStorage.getBool('biometric_auth_enabled') ?? false;
  }

  Future<void> setAutoSyncEnabled(bool enabled) async {
    await _localStorage.setBool('auto_sync_enabled', enabled);
  }

  Future<bool> isAutoSyncEnabled() async {
    return _localStorage.getBool('auto_sync_enabled') ?? true;
  }

  // Recent searches
  Future<void> addRecentSearch(String query) async {
    final recentSearches = getRecentSearches() ?? [];

    // Remove if already exists
    recentSearches.remove(query);

    // Add to beginning
    recentSearches.insert(0, query);

    // Keep only last 10 searches
    if (recentSearches.length > 10) {
      recentSearches.removeLast();
    }

    await _localStorage.setStringList('recent_searches', recentSearches);
  }

  List<String>? getRecentSearches() {
    return _localStorage.getStringList('recent_searches');
  }

  Future<void> clearRecentSearches() async {
    await _localStorage.remove('recent_searches');
  }

  // Dashboard preferences
  Future<void> setDashboardLayout(List<String> widgetOrder) async {
    await _localStorage.setStringList('dashboard_layout', widgetOrder);
  }

  List<String>? getDashboardLayout() {
    return _localStorage.getStringList('dashboard_layout');
  }

  // Export/Import settings
  Future<void> setLastExportPath(String path) async {
    await _localStorage.setString('last_export_path', path);
  }

  String? getLastExportPath() {
    return _localStorage.getString('last_export_path');
  }

  Future<void> setLastImportPath(String path) async {
    await _localStorage.setString('last_import_path', path);
  }

  String? getLastImportPath() {
    return _localStorage.getString('last_import_path');
  }

  // Backup settings
  Future<void> setLastBackupDate(DateTime date) async {
    await _localStorage.setString('last_backup_date', date.toIso8601String());
  }

  DateTime? getLastBackupDate() {
    final dateString = _localStorage.getString('last_backup_date');
    if (dateString != null) {
      return DateTime.parse(dateString);
    }
    return null;
  }

  Future<void> setBackupFrequency(int days) async {
    await _localStorage.setInt('backup_frequency', days);
  }

  int getBackupFrequency() {
    return _localStorage.getInt('backup_frequency') ?? 7; // Default: weekly
  }

  // User data methods
  Future<void> saveUserData(UserResponse user) async {
    final userJson = user.toJson();
    await _localStorage.setString(AppConstants.userDataKey, userJson.toString());
  }

  Future<UserResponse?> getUserData() async {
    final userJsonString = _localStorage.getString(AppConstants.userDataKey);
    if (userJsonString != null) {
      try {
        final userJson = Map<String, dynamic>.from(userJsonString as Map);
        return UserResponse.fromJson(userJson);
      } catch (e) {
        print('Error parsing user data: $e');
        return null;
      }
    }
    return null;
  }

  Future<void> clearUserData() async {
    await _localStorage.remove(AppConstants.userDataKey);
  }

  Future<void> deleteUserData() async {
    await _localStorage.remove(AppConstants.userDataKey);
  }

  // Clear all preferences
  Future<void> clearAllPreferences() async {
    await _localStorage.clear();
  }

  // Clear user-specific preferences
  Future<void> clearUserPreferences() async {
    final keysToKeep = [
      AppConstants.themeModeKey,
      AppConstants.languageKey,
      AppConstants.currencyKey,
      'notifications_enabled',
      'biometric_auth_enabled',
      'auto_sync_enabled',
    ];

    await _localStorage.clearExcept(keysToKeep);
  }
}