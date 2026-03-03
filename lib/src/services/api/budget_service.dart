import 'package:fintrack/src/models/budget/budget.dart';
import 'package:fintrack/src/models/budget/budget_request.dart';
import 'package:fintrack/src/models/budget/budget_response.dart';
import 'package:fintrack/src/services/api/api_service.dart';
import 'package:fintrack/src/services/api/auth_service.dart';
import 'package:fintrack/src/config/api_endpoints.dart';

class BudgetService {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();

  // Get all user budgets
  Future<List<BudgetResponse>> getUserBudgets() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<List<dynamic>>(
        ApiEndpoints.budgets,
        token: token,
        fromJsonT: (data) => data as List<dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!
            .map((item) => BudgetResponse.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get active budgets
  Future<List<BudgetResponse>> getActiveBudgets() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<List<dynamic>>(
        ApiEndpoints.activeBudgets,
        token: token,
        fromJsonT: (data) => data as List<dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!
            .map((item) => BudgetResponse.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get budget by ID
  Future<BudgetResponse> getBudgetById(int id) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiEndpoints.budgetById(id),
        token: token,
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return BudgetResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Create new budget
  Future<BudgetResponse> createBudget(BudgetRequest budgetRequest) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiEndpoints.budgets,
        token: token,
        body: budgetRequest.toJson(),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return BudgetResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Update budget
  Future<BudgetResponse> updateBudget(int id, BudgetRequest budgetRequest) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.put<Map<String, dynamic>>(
        ApiEndpoints.budgetById(id),
        token: token,
        body: budgetRequest.toJson(),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return BudgetResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Delete budget
  Future<void> deleteBudget(int id) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.delete<void>(
        ApiEndpoints.budgetById(id),
        token: token,
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Recalculate budget progress
  Future<BudgetResponse> recalculateBudgetProgress(int budgetId) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiEndpoints.recalculateBudgetProgress(budgetId),
        token: token,
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return BudgetResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Check budget alerts
  Future<void> checkBudgetAlerts() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.post<void>(
        ApiEndpoints.checkBudgetAlerts,
        token: token,
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get budgets that are near or over limit
  Future<List<BudgetResponse>> getAlertingBudgets() async {
    try {
      final budgets = await getActiveBudgets();
      return budgets.where((budget) => budget.isNearLimit || budget.isOverBudget).toList();
    } catch (e) {
      rethrow;
    }
  }
}