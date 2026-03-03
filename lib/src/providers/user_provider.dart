import 'package:flutter/foundation.dart';
import 'package:fintrack/src/models/user/user.dart';
import 'package:fintrack/src/models/user/user_response.dart';
import 'package:fintrack/src/services/api/user_service.dart';

class UserProvider with ChangeNotifier {
  final UserService _userService;

  UserProvider({required UserService userService})
      : _userService = userService;

  // State
  bool _isLoading = false;
  String? _error;
  UserResponse? _currentUser;
  List<UserResponse> _allUsers = [];

  // Getters
  bool get isLoading => _isLoading;
  String? get error => _error;
  UserResponse? get currentUser => _currentUser;
  List<UserResponse> get allUsers => _allUsers;

  // Actions
  Future<void> loadCurrentUser() async {
    _setLoading(true);
    _error = null;

    try {
      _currentUser = await _userService.getCurrentUser();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadAllUsers() async {
    _setLoading(true);
    _error = null;

    try {
      _allUsers = await _userService.getAllUsers();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateUser(User user) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedUser = await _userService.updateUser(user);
      _currentUser = updatedUser;
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateProfile({
    String? firstName,
    String? lastName,
    String? email,
  }) async {
    _setLoading(true);
    _error = null;

    try {
      final user = User(
        firstName: firstName ?? _currentUser!.firstName,
        lastName: lastName ?? _currentUser!.lastName,
        email: email ?? _currentUser!.email, password: '',
      );

      final updatedUser = await _userService.updateUser(user);
      _currentUser = updatedUser;
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> changePassword(String currentPassword, String newPassword) async {
    _setLoading(true);
    _error = null;

    try {
      // Implementation depends on your API
      // await _userService.changePassword(currentPassword, newPassword);
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteUser(int id) async {
    _setLoading(true);
    _error = null;

    try {
      await _userService.deleteUser(id);
      if (_currentUser?.id == id) {
        _currentUser = null;
      }
      _allUsers.removeWhere((user) => user.id == id);
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  UserResponse? getUserById(int id) {
    try {
      return _allUsers.firstWhere((user) => user.id == id);
    } catch (e) {
      return null;
    }
  }

  List<UserResponse> getUsersByRole(String role) {
    return _allUsers.where((user) => user.role.name == role).toList();
  }

  // User preferences
  Future<void> updateUserPreferences(Map<String, dynamic> preferences) async {
    // This would typically save to local storage or update via API
    // For now, we'll just update the current user's preferences in memory
    if (_currentUser != null) {
      // Assuming UserResponse has a preferences field
      // _currentUser = _currentUser!.copyWith(preferences: preferences);
      notifyListeners();
    }
  }

  // Private methods
  void _handleError(dynamic error) {
    _error = error.toString();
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

  void clearUser() {
    _currentUser = null;
    notifyListeners();
  }
}