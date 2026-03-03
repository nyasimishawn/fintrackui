import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fintrack/src/services/storage/preferences_service.dart';

class ThemeProvider with ChangeNotifier {
  final PreferencesService _preferences;

  ThemeProvider({required PreferencesService preferences})
      : _preferences = preferences {
    _loadTheme();
  }

  // State
  ThemeMode _themeMode = ThemeMode.system;
  bool _isDarkMode = false;

  // Getters
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _isDarkMode;

  // Actions
  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    _isDarkMode = mode == ThemeMode.dark;

    await _preferences.saveThemeMode(mode.index.toString());
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    final newMode = _isDarkMode ? ThemeMode.light : ThemeMode.dark;
    await setThemeMode(newMode);
  }

  Future<void> setDarkMode(bool isDark) async {
    final mode = isDark ? ThemeMode.dark : ThemeMode.light;
    await setThemeMode(mode);
  }

  // Private methods
  Future<void> _loadTheme() async {
    final savedThemeIndex = await _preferences.getThemeMode();

    if (savedThemeIndex != null) {
      final index = int.tryParse(savedThemeIndex);
      if (index != null && index >= 0 && index < ThemeMode.values.length) {
        _themeMode = ThemeMode.values[index];
        _isDarkMode = _themeMode == ThemeMode.dark;
      } else {
        // Fallback to system theme if saved value is invalid
        _themeMode = ThemeMode.system;
        _isDarkMode = false;
      }
    } else {
      // Default to system theme
      _themeMode = ThemeMode.system;
      _isDarkMode = false;
    }

    notifyListeners();
  }
}