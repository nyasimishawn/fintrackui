import 'package:fintrack/src/models/account/account.dart';
import 'package:fintrack/src/models/account/account_response.dart';
import 'package:fintrack/src/services/api/api_service.dart';
import 'package:fintrack/src/services/api/auth_service.dart';
import 'package:fintrack/src/config/api_endpoints.dart';

class AccountService {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();

  // Get all user accounts
  Future<List<AccountResponse>> getUserAccounts() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<List<dynamic>>(
        ApiEndpoints.accounts,
        token: token,
        fromJsonT: (data) => data as List<dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!
            .map((item) => AccountResponse.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get account by ID
  Future<AccountResponse> getAccountById(int id) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiEndpoints.accountById(id),
        token: token,
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return AccountResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Create new account
  Future<AccountResponse> createAccount(Account account) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiEndpoints.accounts,
        token: token,
        body: account.toJson(),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return AccountResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Update account
  Future<AccountResponse> updateAccount(int id, Account account) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.put<Map<String, dynamic>>(
        ApiEndpoints.accountById(id),
        token: token,
        body: account.toJson(),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return AccountResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Delete account
  Future<void> deleteAccount(int id) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.delete<void>(
        ApiEndpoints.accountById(id),
        token: token,
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get total balance across all accounts
  Future<double> getTotalBalance() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiEndpoints.totalBalance,
        token: token,
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return (response.data!['data'] ?? 0.0).toDouble();
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Update account balance
  Future<AccountResponse> updateAccountBalance(int accountId, double newBalance) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.patch<Map<String, dynamic>>(
        ApiEndpoints.updateAccountBalance(accountId),
        token: token,
        body: {'newBalance': newBalance},
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return AccountResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }
}