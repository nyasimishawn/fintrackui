import 'package:fintrack/src/models/auth/auth_response.dart';
import 'package:fintrack/src/models/auth/login_request.dart';
import 'package:fintrack/src/models/auth/register_request.dart';
import 'package:fintrack/src/services/api/api_service.dart';
import 'package:fintrack/src/services/storage/secure_storage.dart';
import 'package:fintrack/src/config/api_endpoints.dart';

import '../../models/user/user_response.dart';

class AuthService {
  final ApiService _apiService = ApiService();
  final SecureStorage _secureStorage = SecureStorage();

  // Login user
  Future<AuthResponse> login(LoginRequest loginRequest) async {
    try {
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiEndpoints.login,
        body: loginRequest.toJson(),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        final authResponse = AuthResponse.fromJson(response.data!);

        // Store tokens
        await _secureStorage.saveAuthToken(authResponse.accessToken);
        await _secureStorage.saveRefreshToken(authResponse.refreshToken);

        return authResponse;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Register new user
  Future<AuthResponse> register(RegisterRequest registerRequest) async {
    try {
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiEndpoints.register,
        body: registerRequest.toJson(),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        final authResponse = AuthResponse.fromJson(response.data!);

        // Store tokens
        await _secureStorage.saveAuthToken(authResponse.accessToken);
        await _secureStorage.saveRefreshToken(authResponse.refreshToken);

        return authResponse;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // // Refresh access token
  // Future<AuthResponse> refreshToken(refreshtoken) async {
  //   try {
  //     final refreshToken = await _secureStorage.getRefreshToken();
  //
  //     if (refreshToken == null) {
  //       throw Exception('No refresh token available');
  //     }
  //
  //     final response = await _apiService.post<Map<String, dynamic>>(
  //       ApiEndpoints.refreshToken,
  //       body: {'refreshToken': refreshToken},
  //       fromJsonT: (data) => data as Map<String, dynamic>,
  //     );
  //
  //     if (response.success && response.data != null) {
  //       final authResponse = AuthResponse.fromJson(response.data!);
  //
  //       // Store new tokens
  //       await _secureStorage.saveAuthToken(authResponse.accessToken);
  //       await _secureStorage.saveRefreshToken(authResponse.refreshToken);
  //
  //       return authResponse;
  //     } else {
  //       // Clear tokens if refresh fails
  //       await logout();
  //       throw Exception('Session expired. Please login again.');
  //     }
  //   } catch (e) {
  //     await logout();
  //     rethrow;
  //   }
  // }



  // Logout user
  Future<void> logout() async {
    try {
      final token = await _secureStorage.getAuthToken();

      if (token != null) {
        await _apiService.post<void>(
          ApiEndpoints.logout,
          token: token,
        );
      }
    } catch (e) {
      // Continue with local logout even if API call fails
      print('Logout API call failed: $e');
    } finally {
      // Always clear local storage
      await _secureStorage.clearAll();
    }
  }

  // Verify email
  Future<void> verifyEmail(String token) async {
    try {
      final response = await _apiService.post<void>(
        ApiEndpoints.verifyEmail,
        body: {'token': token},
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Forgot password
  Future<void> forgotPassword(String email) async {
    try {
      final response = await _apiService.post<void>(
        ApiEndpoints.forgotPassword,
        body: {'email': email},
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Reset password
  Future<void> resetPassword(String token, String newPassword) async {
    try {
      final response = await _apiService.post<void>(
        ApiEndpoints.resetPassword,
        body: {
          'token': token,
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

  // Check if user is authenticated
  Future<bool> isAuthenticated() async {
    final token = await _secureStorage.getAuthToken();
    return token != null && token.isNotEmpty;
  }

  // Get stored auth token
  Future<String?> getAuthToken() async {
    return await _secureStorage.getAuthToken();
  }

  // Validate token (check if it's expired)
  Future<bool> validateToken() async {
    try {
      final token = await _secureStorage.getAuthToken();
      if (token == null) return false;

      // Simple validation - in a real app, you might decode the JWT
      // and check the expiration time
      return true;
    } catch (e) {
      return false;
    }
  }

  void init() {}

  Future<UserResponse> getCurrentUser() async {
    try {
      final token = await getAuthToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await _apiService.get<Map<String, dynamic>>(
        '/users/me', // Using the endpoint from your API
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

  Future<AuthResponse> refreshToken(String refreshToken) async {
    try {
      final storedRefreshToken = await _secureStorage.getRefreshToken();

      if (storedRefreshToken == null) {
        throw Exception('No refresh token available');
      }

      final response = await _apiService.post<Map<String, dynamic>>(
        ApiEndpoints.refreshToken,
        body: {'refreshToken': storedRefreshToken},
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        final authResponse = AuthResponse.fromJson(response.data!);

        // Store new tokens
        await _secureStorage.saveAuthToken(authResponse.accessToken);
        await _secureStorage.saveRefreshToken(authResponse.refreshToken);

        return authResponse;
      } else {
        await logout();
        throw Exception('Session expired. Please login again.');
      }
    } catch (e) {
      await logout();
      rethrow;
    }
  }
}