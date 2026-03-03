import 'package:fintrack/src/models/user/user.dart';
import 'package:fintrack/src/models/user/user_response.dart';
import 'package:fintrack/src/services/api/api_service.dart';
import 'package:fintrack/src/services/api/auth_service.dart';
import 'package:fintrack/src/config/api_endpoints.dart';

class UserService {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();

  // Get current user profile
  Future<UserResponse> getCurrentUser() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiEndpoints.currentUser,
        token: token,
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return UserResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get user by ID (admin only)
  Future<UserResponse> getUserById(int id) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiEndpoints.userById(id),
        token: token,
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return UserResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get all users (admin only)
  Future<List<UserResponse>> getAllUsers() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<List<dynamic>>(
        ApiEndpoints.users,
        token: token,
        fromJsonT: (data) => data as List<dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!
            .map((item) => UserResponse.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Update current user profile
  Future<UserResponse> updateUser(User user) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.put<Map<String, dynamic>>(
        ApiEndpoints.currentUser,
        token: token,
        body: user.toJson(),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return UserResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Delete user (admin only)
  Future<void> deleteUser(int id) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.delete<void>(
        ApiEndpoints.userById(id),
        token: token,
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Update user password
  Future<void> updatePassword(String currentPassword, String newPassword) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.patch<void>(
        '${ApiEndpoints.currentUser}/password',
        token: token,
        body: {
          'currentPassword': currentPassword,
          'newPassword': newPassword,
        },
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Update user email
  Future<void> updateEmail(String newEmail, String password) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.patch<void>(
        '${ApiEndpoints.currentUser}/email',
        token: token,
        body: {
          'newEmail': newEmail,
          'password': password,
        },
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Upload profile picture
  Future<UserResponse> uploadProfilePicture(String filePath) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.uploadFile<Map<String, dynamic>>(
        '${ApiEndpoints.currentUser}/avatar',
        token: token!,
        filePath: filePath,
        fieldName: 'avatar',
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return UserResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }
}