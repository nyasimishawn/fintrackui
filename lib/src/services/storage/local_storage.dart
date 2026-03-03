import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static final LocalStorage _instance = LocalStorage._internal();
  factory LocalStorage() => _instance;
  LocalStorage._internal();

  static SharedPreferences? _prefs;

  // Initialize SharedPreferences
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Check if initialized
  bool get isInitialized => _prefs != null;

  // Generic methods for different data types

  // String
  Future<bool> setString(String key, String value) async {
    if (!isInitialized) await init();
    return await _prefs!.setString(key, value);
  }

  String? getString(String key) {
    if (!isInitialized) return null;
    return _prefs!.getString(key);
  }

  // Int
  Future<bool> setInt(String key, int value) async {
    if (!isInitialized) await init();
    return await _prefs!.setInt(key, value);
  }

  int? getInt(String key) {
    if (!isInitialized) return null;
    return _prefs!.getInt(key);
  }

  // Double
  Future<bool> setDouble(String key, double value) async {
    if (!isInitialized) await init();
    return await _prefs!.setDouble(key, value);
  }

  double? getDouble(String key) {
    if (!isInitialized) return null;
    return _prefs!.getDouble(key);
  }

  // Bool
  Future<bool> setBool(String key, bool value) async {
    if (!isInitialized) await init();
    return await _prefs!.setBool(key, value);
  }

  bool? getBool(String key) {
    if (!isInitialized) return null;
    return _prefs!.getBool(key);
  }

  // List of Strings
  Future<bool> setStringList(String key, List<String> value) async {
    if (!isInitialized) await init();
    return await _prefs!.setStringList(key, value);
  }

  List<String>? getStringList(String key) {
    if (!isInitialized) return null;
    return _prefs!.getStringList(key);
  }

  // Object (JSON)
  Future<bool> setObject(String key, Map<String, dynamic> value) async {
    if (!isInitialized) await init();
    return await _prefs!.setString(key, jsonEncode(value));
  }

  Map<String, dynamic>? getObject(String key) {
    if (!isInitialized) return null;
    final value = _prefs!.getString(key);
    if (value != null) {
      return jsonDecode(value) as Map<String, dynamic>;
    }
    return null;
  }

  // List of Objects
  Future<bool> setObjectList(String key, List<Map<String, dynamic>> value) async {
    if (!isInitialized) await init();
    final encoded = value.map((e) => jsonEncode(e)).toList();
    return await _prefs!.setStringList(key, encoded);
  }

  List<Map<String, dynamic>>? getObjectList(String key) {
    if (!isInitialized) return null;
    final value = _prefs!.getStringList(key);
    if (value != null) {
      return value.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();
    }
    return null;
  }

  // Remove key
  Future<bool> remove(String key) async {
    if (!isInitialized) await init();
    return await _prefs!.remove(key);
  }

  // Check if key exists
  bool containsKey(String key) {
    if (!isInitialized) return false;
    return _prefs!.containsKey(key);
  }

  // Get all keys
  Set<String> getKeys() {
    if (!isInitialized) return {};
    return _prefs!.getKeys();
  }

  // Clear all data
  Future<bool> clear() async {
    if (!isInitialized) await init();
    return await _prefs!.clear();
  }

  // Clear all except specified keys
  Future<void> clearExcept(List<String> keysToKeep) async {
    if (!isInitialized) await init();

    final allKeys = _prefs!.getKeys();
    for (String key in allKeys) {
      if (!keysToKeep.contains(key)) {
        await _prefs!.remove(key);
      }
    }
  }
}