import 'package:flutter/material.dart';
import 'package:fintrack/src/models/auth/login_request.dart';
import 'package:fintrack/src/models/auth/register_request.dart';
import 'package:fintrack/src/models/user/user_response.dart';
import 'package:fintrack/src/services/api/auth_service.dart';
import 'package:fintrack/src/services/storage/secure_storage.dart';
import 'package:fintrack/src/config/routes.dart';
import 'package:fintrack/src/services/navigation/navigation_service.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final SecureStorage _secureStorage = SecureStorage();
  final NavigationService _navigationService = NavigationService();

  AuthViewModel();

  UserResponse? _currentUser;
  bool _isLoading = false;
  String? _error;

  UserResponse? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _currentUser != null;

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _clearError();

    try {
      final request = LoginRequest(email: email, password: password);
      final response = await _authService.login(request);
      _currentUser = response.user;

      // Navigate to dashboard
      _navigationService.pushReplacementNamed(
        Routes.dashboard,
        arguments: {
          'userName': _currentUser!.fullName,
          'userEmail': _currentUser!.email,
        },
      );

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString().replaceAll('Exception: ', ''));
      _setLoading(false);
      return false;
    }
  }

  Future<bool> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final request = RegisterRequest(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
      );
      final response = await _authService.register(request);
      _currentUser = response.user;

      // Navigate to dashboard
      _navigationService.pushReplacementNamed(
        Routes.dashboard,
        arguments: {
          'userName': _currentUser!.fullName,
          'userEmail': _currentUser!.email,
        },
      );

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString().replaceAll('Exception: ', ''));
      _setLoading(false);
      return false;
    }
  }

  Future<void> logout() async {
    _setLoading(true);
    try {
      await _authService.logout();
      _currentUser = null;
      _navigationService.pushReplacementNamed(Routes.login);
    } catch (e) {
      _currentUser = null;
      _navigationService.pushReplacementNamed(Routes.login);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> forgotPassword(String email) async {
    _setLoading(true);
    _clearError();

    try {
      await _authService.forgotPassword(email);
      _navigationService.showSnackBar(
        'Password reset link sent to your email',
        backgroundColor: Colors.green,
      );
      _navigationService.pop();
    } catch (e) {
      _setError(e.toString().replaceAll('Exception: ', ''));
    } finally {
      _setLoading(false);
    }
  }

  Future<void> resetPassword(String token, String newPassword) async {
    _setLoading(true);
    _clearError();

    try {
      await _authService.resetPassword(token, newPassword);
      _navigationService.showSnackBar(
        'Password reset successfully',
        backgroundColor: Colors.green,
      );
      _navigationService.pushReplacementNamed(Routes.login);
    } catch (e) {
      _setError(e.toString().replaceAll('Exception: ', ''));
    } finally {
      _setLoading(false);
    }
  }

  Future<void> checkAuthStatus() async {
    final isLoggedIn = await _secureStorage.getAuthToken() != null;
    if (isLoggedIn) {
      try {
        _currentUser = await _authService.getCurrentUser();
      } catch (e) {
        await _secureStorage.clearAll();
        _currentUser = null;
      }
    }
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String value) {
    _error = value;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }
}