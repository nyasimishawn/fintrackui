import 'package:fintrack/src/models/auth/login_request.dart';
import 'package:fintrack/src/models/auth/register_request.dart';
import 'package:flutter/foundation.dart';
import 'package:fintrack/src/models/auth/auth_response.dart';
import 'package:fintrack/src/services/api/auth_service.dart';
import 'package:fintrack/src/services/storage/secure_storage.dart';
import 'package:fintrack/src/services/storage/preferences_service.dart';
import 'package:fintrack/src/models/user/user_response.dart';
import 'package:fintrack/src/services/storage/secure_storage.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService;
  final SecureStorage _secureStorage;
  final PreferencesService _preferences;

  AuthProvider({
    required AuthService authService,
    required SecureStorage secureStorage,
    required PreferencesService preferences,
  })  : _authService = authService,
        _secureStorage = secureStorage,
        _preferences = preferences;

  // State
  bool _isLoading = false;
  bool _isAuthenticated = false;
  String? _error;
  AuthResponse? _authData;
  UserResponse? _currentUser;

  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  String? get error => _error;
  AuthResponse? get authData => _authData;
  UserResponse? get currentUser => _currentUser;

  Future<void> login(String email, String password) async {
    _setLoading(true);
    _error = null;

    try {
      final response = await _authService.login(email as LoginRequest);
      await _handleAuthSuccess(response);
    } catch (e) {
      _handleAuthError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> register(String firstName, String lastName, String email, String password) async {
    _setLoading(true);
    _error = null;

    try {
      final response = await _authService.register(firstName as RegisterRequest);
      await _handleAuthSuccess(response);
    } catch (e) {
      _handleAuthError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    _setLoading(true);

    try {
      await _authService.logout();
      await _clearAuthData();
    } catch (e) {

      debugPrint('Logout error: $e');
    } finally {
      await _clearAuthData();
      _setLoading(false);
    }
  }

  Future<void> refreshToken() async {
    try {
      final refreshToken = await _secureStorage.getRefreshToken();
      if (refreshToken != null) {
        final response = await _authService.refreshToken(refreshToken);
        await _handleAuthSuccess(response);
      } else {
        await _clearAuthData();
      }
    } catch (e) {
      await _clearAuthData();
      rethrow;
    }
  }

  Future<void> checkAuthStatus() async {
    final token = await _secureStorage.getAuthToken();
    final userData = await _preferences.getUserData();

    if (token != null && userData != null) {
      _isAuthenticated = true;
      _currentUser = userData;
      notifyListeners();
    } else {
      await _clearAuthData();
    }
  }

  Future<void> forgotPassword(String email) async {
    _setLoading(true);
    _error = null;

    try {
      await _authService.forgotPassword(email);
    } catch (e) {
      _handleAuthError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> resetPassword(String token, String newPassword) async {
    _setLoading(true);
    _error = null;

    try {
      await _authService.resetPassword(token, newPassword);
    } catch (e) {
      _handleAuthError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> _handleAuthSuccess(AuthResponse response) async {
    _authData = response;
    _currentUser = response.user;
    _isAuthenticated = true;

    await _secureStorage.saveAuthToken(response.accessToken);
    await _secureStorage.saveRefreshToken(response.refreshToken);
    await _preferences.saveUserData(response.user);

    notifyListeners();
  }

  void _handleAuthError(dynamic error) {
    _error = error.toString();
    notifyListeners();
  }

  Future<void> _clearAuthData() async {
    _isAuthenticated = false;
    _authData = null;
    _currentUser = null;
    _error = null;

    await _secureStorage.deleteAccessToken();
    await _secureStorage.deleteRefreshToken();
    await _preferences.deleteUserData();

    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}