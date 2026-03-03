import 'package:fintrack/src/models/transaction/transaction.dart';
import 'package:fintrack/src/models/transaction/transaction_request.dart';
import 'package:fintrack/src/models/transaction/transaction_response.dart';
import 'package:fintrack/src/services/api/api_service.dart';
import 'package:fintrack/src/services/api/auth_service.dart';
import 'package:fintrack/src/config/api_endpoints.dart';

class TransactionService {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();

  // Get all user transactions
  Future<List<TransactionResponse>> getUserTransactions() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<List<dynamic>>(
        ApiEndpoints.transactions,
        token: token,
        fromJsonT: (data) => data as List<dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!
            .map((item) => TransactionResponse.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get transaction by ID
  Future<TransactionResponse> getTransactionById(int id) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiEndpoints.transactionById(id),
        token: token,
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return TransactionResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get transactions by account
  Future<List<TransactionResponse>> getAccountTransactions(int accountId) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<List<dynamic>>(
        ApiEndpoints.accountTransactions(accountId),
        token: token,
        fromJsonT: (data) => data as List<dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!
            .map((item) => TransactionResponse.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get transactions by date range
  Future<List<TransactionResponse>> getTransactionsByDateRange(
      DateTime startDate,
      DateTime endDate,
      ) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<List<dynamic>>(
        ApiEndpoints.transactionsByDateRange,
        token: token,
        queryParams: ApiEndpoints.dateRangeParams(startDate, endDate),
        fromJsonT: (data) => data as List<dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!
            .map((item) => TransactionResponse.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Create new transaction
  Future<TransactionResponse> createTransaction(TransactionRequest transactionRequest) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiEndpoints.transactions,
        token: token,
        body: transactionRequest.toJson(),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return TransactionResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Update transaction
  Future<TransactionResponse> updateTransaction(
      int id,
      TransactionRequest transactionRequest,
      ) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.put<Map<String, dynamic>>(
        ApiEndpoints.transactionById(id),
        token: token,
        body: transactionRequest.toJson(),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return TransactionResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Delete transaction
  Future<void> deleteTransaction(int id) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.delete<void>(
        ApiEndpoints.transactionById(id),
        token: token,
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get total expenses for period
  Future<double> getTotalExpenses(DateTime startDate, DateTime endDate) async {
    try {
      final transactions = await getTransactionsByDateRange(startDate, endDate);

      // Explicitly type the accumulator to avoid FutureOr<double> issues
      double total = 0.0;
      for (final transaction in transactions) {
        if (transaction.type.name == 'EXPENSE') {
          total += transaction.amount;
        }
      }
      return total;
    } catch (e) {
      rethrow;
    }
  }

  // Get total income for period
  Future<double> getTotalIncome(DateTime startDate, DateTime endDate) async {
    try {
      final transactions = await getTransactionsByDateRange(startDate, endDate);

      // Explicitly type the accumulator to avoid FutureOr<double> issues
      double total = 0.0;
      for (final transaction in transactions) {
        if (transaction.type.name == 'INCOME') {
          total += transaction.amount;
        }
      }
      return total;
    } catch (e) {
      rethrow;
    }
  }

  // Get net balance for period (income - expenses)
  Future<double> getNetBalance(DateTime startDate, DateTime endDate) async {
    try {
      final totalIncome = await getTotalIncome(startDate, endDate);
      final totalExpenses = await getTotalExpenses(startDate, endDate);
      return totalIncome - totalExpenses;
    } catch (e) {
      rethrow;
    }
  }

  // Get transactions by category
  Future<List<TransactionResponse>> getTransactionsByCategory(int categoryId) async {
    try {
      final allTransactions = await getUserTransactions();
      return allTransactions
          .where((transaction) => transaction.categoryId == categoryId)
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  // Get recent transactions (last N transactions)
  Future<List<TransactionResponse>> getRecentTransactions(int limit) async {
    try {
      final allTransactions = await getUserTransactions();
      // Sort by date descending and take the most recent ones
      allTransactions.sort((a, b) => b.transactionDate.compareTo(a.transactionDate));
      return allTransactions.take(limit).toList();
    } catch (e) {
      rethrow;
    }
  }
}