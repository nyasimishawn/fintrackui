import 'package:fintrack/src/models/user/user.dart';
import 'package:flutter/foundation.dart';
import 'package:fintrack/src/models/user/user_response.dart';
import 'package:fintrack/src/services/api/user_service.dart';
import 'package:fintrack/src/services/storage/secure_storage.dart';

class UserProvider with ChangeNotifier {
  final UserService _userService;
  final SecureStorage _secureStorage;

  List<UserResponse> _users = [];
  List<UserResponse> _allUsers = [];
  UserResponse? _currentUser;
  bool _isLoading = false;
  String? _error;

  UserProvider({
    required UserService userService,
    required SecureStorage secureStorage,
  })  : _userService = userService,
        _secureStorage = secureStorage;

  // Getters
  List<UserResponse> get users => _users;
  List<UserResponse> get allUsers => _allUsers;
  UserResponse? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Load current user profile
  Future<void> loadCurrentUser() async {
    _setLoading(true);
    _error = null;

    try {
      _currentUser = await _userService.getCurrentUser();
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error loading current user: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Load all users (admin only)
  Future<void> loadAllUsers() async {
    _setLoading(true);
    _error = null;

    try {
      _allUsers = await _userService.getAllUsers();
      _users = List.from(_allUsers);
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error loading all users: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Load user by ID
  Future<UserResponse?> loadUserById(int id) async {
    _setLoading(true);
    _error = null;

    try {
      final user = await _userService.getUserById(id);
      return user;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error loading user by ID: $e');
      return null;
    } finally {
      _setLoading(false);
    }
  }

  // Update current user
  Future<bool> updateCurrentUser(Map<String, dynamic> userData) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedUser = await _userService.updateUser(userData as User);
      _currentUser = updatedUser;

      // Also update in allUsers list if present
      final index = _allUsers.indexWhere((u) => u.id == updatedUser.id);
      if (index != -1) {
        _allUsers[index] = updatedUser;
      }

      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error updating user: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Delete user (admin only)
  Future<bool> deleteUser(int id) async {
    _setLoading(true);
    _error = null;

    try {
      await _userService.deleteUser(id);
      _allUsers.removeWhere((user) => user.id == id);
      _users = List.from(_allUsers);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error deleting user: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Update password
  Future<bool> updatePassword(String currentPassword, String newPassword) async {
    _setLoading(true);
    _error = null;

    try {
      await _userService.updatePassword(currentPassword, newPassword);
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error updating password: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Update email
  Future<bool> updateEmail(String newEmail, String password) async {
    _setLoading(true);
    _error = null;

    try {
      await _userService.updateEmail(newEmail, password);
      // Refresh current user to get updated email
      await loadCurrentUser();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error updating email: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Upload profile picture
  Future<bool> uploadProfilePicture(String filePath) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedUser = await _userService.uploadProfilePicture(filePath);
      _currentUser = updatedUser;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error uploading profile picture: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Search users
  void searchUsers(String query) {
    if (query.isEmpty) {
      _users = List.from(_allUsers);
    } else {
      _users = _allUsers.where((user) {
        final fullName = '${user.firstName} ${user.lastName}'.toLowerCase();
        final email = user.email.toLowerCase();
        final searchLower = query.toLowerCase();

        return fullName.contains(searchLower) || email.contains(searchLower);
      }).toList();
    }
    notifyListeners();
  }

  // FIXED: Filter users by role
  List<UserResponse> getUsersByRole(String role) {
    return _allUsers.where((user) {
      // user.role is already a String, so compare directly
      return user.role == role;
    }).toList();
  }

  // Get active users
  List<UserResponse> getActiveUsers() {
    return _allUsers.where((user) => user.isEnabled).toList();
  }

  // Get inactive users
  List<UserResponse> getInactiveUsers() {
    return _allUsers.where((user) => !user.isEnabled).toList();
  }

  // Get verified users
  List<UserResponse> getVerifiedUsers() {
    return _allUsers.where((user) => user.emailVerified).toList();
  }

  // Get unverified users
  List<UserResponse> getUnverifiedUsers() {
    return _allUsers.where((user) => !user.emailVerified).toList();
  }

  // Clear users list
  void clearUsers() {
    _users = [];
    _allUsers = [];
    notifyListeners();
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}