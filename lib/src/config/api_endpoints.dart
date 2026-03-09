import 'package:fintrack/src/config/app_config.dart';
  class ApiEndpoints {
  static const String baseUrl = '${AppConfig.baseUrl}${AppConfig.apiVersion}';

  // Auth endpoints - matches AuthController.java
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String refreshToken = '/auth/refresh-token';
  static const String logout = '/auth/logout';
  static const String verifyEmail = '/auth/verify-email';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';

  // User endpoints - matches UserController.java
  static const String currentUser = '/users/me';
  static const String users = '/users';
  static String userById(int id) => '/users/$id';

  // Account endpoints - matches AccountController.java
  static const String accounts = '/accounts';
  static String accountById(int id) => '/accounts/$id';
  static const String totalBalance = '/accounts/total-balance';
  static String updateAccountBalance(int id) => '/accounts/$id/balance'; // Verify this endpoint exists

  // Transaction endpoints - matches TransactionController.java
  static const String transactions = '/transactions';
  static String transactionById(int id) => '/transactions/$id';
  static String accountTransactions(int accountId) => '/transactions/account/$accountId';
  static const String transactionsByDateRange = '/transactions/date-range';

  // Budget endpoints - matches BudgetController.java
  static const String budgets = '/budgets';
  static String budgetById(int id) => '/budgets/$id';
  static const String activeBudgets = '/budgets/active';
  static String recalculateBudgetProgress(int id) => '/budgets/$id/recalculate';
  static const String checkBudgetAlerts = '/budgets/check-alerts';

  // Goal endpoints - matches GoalController.java
  static const String goals = '/goals';
  static String goalById(int id) => '/goals/$id';
  static const String activeGoals = '/goals/active';
  static String updateGoalProgress(int id) => '/goals/$id/update-progress';
  static const String checkGoalCompletion = '/goals/check-completion';

  // Category endpoints - matches CategoryController.java
  static const String categories = '/categories';
  static String categoryById(int id) => '/categories/$id';
  static const String systemCategories = '/categories/system';
  static String categoriesByType(String type) => '/categories/type/$type';

  // Report endpoints - matches ReportController.java
  static const String monthlySummary = '/reports/monthly-summary';
  static const String categoryBreakdown = '/reports/category-breakdown';
  static const String incomeVsExpense = '/reports/income-vs-expense';
  static const String accountBalances = '/reports/account-balances';
  static const String budgetProgress = '/reports/budget-progress';
  static const String goalProgress = '/reports/goal-progress';

  // Helper methods
  static String buildUrl(String endpoint) => '$baseUrl$endpoint';

  static String buildUrlWithParams(String endpoint, Map<String, dynamic> params) {
  final uri = Uri.parse('$baseUrl$endpoint');
  return uri.replace(queryParameters: params).toString();
  }

  static Map<String, dynamic> dateRangeParams(DateTime startDate, DateTime endDate) {
  return {
  'startDate': _formatDate(startDate),
  'endDate': _formatDate(endDate),
  };
  }

  static Map<String, dynamic> monthlyParams(int year, int month) {
  return {
  'year': year.toString(),
  'month': month.toString(),
  };
  }

  static String _formatDate(DateTime date) {
  return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
  }




class ApiHeaders {
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  static Map<String, String> withAuth(String token) {
    return {
      ...defaultHeaders,
      'Authorization': 'Bearer $token',
    };
  }

  static Map<String, String> multipartHeaders(String token) {
    return {
      'Authorization': 'Bearer $token',
      'Content-Type': 'multipart/form-data',
    };
  }
}

class ApiStatusCodes {
  static const int success = 200;
  static const int created = 201;
  static const int noContent = 204;
  static const int badRequest = 400;
  static const int unauthorized = 401;
  static const int forbidden = 403;
  static const int notFound = 404;
  static const int conflict = 409;
  static const int internalServerError = 500;
  static const int serviceUnavailable = 503;
}