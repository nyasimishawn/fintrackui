import 'package:fintrack/src/models/auth/login_request.dart';
import 'package:fintrack/src/models/auth/register_request.dart';
import 'package:flutter/foundation.dart';
import 'package:fintrack/src/models/auth/auth_response.dart';
import 'package:fintrack/src/services/api/auth_service.dart';
import 'package:fintrack/src/services/storage/secure_storage.dart';
import 'package:fintrack/src/services/storage/preferences_service.dart';
import 'package:fintrack/src/models/user/user_response.dart';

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

  // Login method
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _error = null;

    try {
      final request = LoginRequest(email: email, password: password);
      final response = await _authService.login(request);
      await _handleAuthSuccess(response);
      return true;
    } catch (e) {
      _handleAuthError(e);
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Register method with named parameters
  Future<bool> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _error = null;

    try {
      final request = RegisterRequest(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
      );
      final response = await _authService.register(request);
      await _handleAuthSuccess(response);
      return true;
    } catch (e) {
      _handleAuthError(e);
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Logout method
  Future<void> logout() async {
    _setLoading(true);

    try {
      await _authService.logout();
    } catch (e) {
      debugPrint('Logout error: $e');
    } finally {
      await _clearAuthData();
      _setLoading(false);
    }
  }

  // Refresh token method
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

  // FIXED: Check auth status
  Future<void> checkAuthStatus() async {
    final token = await _secureStorage.getAuthToken();
    final userData = await _preferences.getUserData(); // This returns UserResponse?

    if (token != null && userData != null) {
      _currentUser = userData; // Already a UserResponse object
      _isAuthenticated = true;
      notifyListeners();
    } else {
      await _clearAuthData();
    }
  }

  // Forgot password
  Future<bool> forgotPassword(String email) async {
    _setLoading(true);
    _error = null;

    try {
      await _authService.forgotPassword(email);
      return true;
    } catch (e) {
      _handleAuthError(e);
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Reset password
  Future<bool> resetPassword(String token, String newPassword) async {
    _setLoading(true);
    _error = null;

    try {
      await _authService.resetPassword(token, newPassword);
      return true;
    } catch (e) {
      _handleAuthError(e);
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // FIXED: Handle auth success - Pass UserResponse directly, not toJson()
  Future<void> _handleAuthSuccess(AuthResponse response) async {
    _authData = response;
    _currentUser = response.user;
    _isAuthenticated = true;

    await _secureStorage.saveAuthToken(response.accessToken);
    await _secureStorage.saveRefreshToken(response.refreshToken);
    await _preferences.saveUserData(response.user); // Pass UserResponse, not toJson()

    notifyListeners();
  }

  // Handle auth error
  void _handleAuthError(dynamic error) {
    _error = error.toString().replaceAll('Exception: ', '');
    notifyListeners();
  }

  // Clear auth data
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

  // Set loading state
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}