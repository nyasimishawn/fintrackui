import 'package:fintrack/src/services/api/api_service.dart';
import 'package:fintrack/src/services/api/auth_service.dart';
import 'package:fintrack/src/config/api_endpoints.dart';

class ReportService {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();

  // Get monthly summary
  Future<Map<String, dynamic>> getMonthlySummary(int year, int month) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiEndpoints.monthlySummary,
        token: token,
        queryParams: ApiEndpoints.monthlyParams(year, month),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get category breakdown
  Future<Map<String, dynamic>> getCategoryBreakdown(
      DateTime startDate,
      DateTime endDate,
      ) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiEndpoints.categoryBreakdown,
        token: token,
        queryParams: ApiEndpoints.dateRangeParams(startDate, endDate),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get income vs expense comparison
  Future<Map<String, dynamic>> getIncomeVsExpense(
      DateTime startDate,
      DateTime endDate,
      ) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiEndpoints.incomeVsExpense,
        token: token,
        queryParams: ApiEndpoints.dateRangeParams(startDate, endDate),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get account balances report
  Future<Map<String, dynamic>> getAccountBalances() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiEndpoints.accountBalances,
        token: token,
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get budget progress report
  Future<Map<String, dynamic>> getBudgetProgressReport() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiEndpoints.budgetProgress,
        token: token,
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get goal progress report
  Future<Map<String, dynamic>> getGoalProgressReport() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiEndpoints.goalProgress,
        token: token,
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get current month summary
  Future<Map<String, dynamic>> getCurrentMonthSummary() async {
    final now = DateTime.now();
    return getMonthlySummary(now.year, now.month);
  }

  // Get last month summary
  Future<Map<String, dynamic>> getLastMonthSummary() async {
    final now = DateTime.now();
    final lastMonth = DateTime(now.year, now.month - 1);
    return getMonthlySummary(lastMonth.year, lastMonth.month);
  }

  // Get current year summary
  Future<Map<String, dynamic>> getCurrentYearSummary() async {
    final now = DateTime.now();
    final startDate = DateTime(now.year, 1, 1);
    final endDate = DateTime(now.year, 12, 31);
    return getIncomeVsExpense(startDate, endDate);
  }
}