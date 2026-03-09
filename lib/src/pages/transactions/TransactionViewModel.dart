import 'package:flutter/material.dart';
import 'package:fintrack/src/models/transaction/transaction_response.dart';
import 'package:fintrack/src/models/transaction/transaction_request.dart';
import 'package:fintrack/src/services/api/transaction_service.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';

class TransactionViewModel extends ChangeNotifier {
  final TransactionService _transactionService = TransactionService();

  List<TransactionResponse> _transactions = [];
  List<TransactionResponse> _filteredTransactions = [];
  bool _isLoading = false;
  String? _error;

  List<TransactionResponse> get transactions => _filteredTransactions;
  List<TransactionResponse> get allTransactions => _transactions;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Summary stats
  double _totalIncome = 0.0;
  double _totalExpense = 0.0;
  double _netBalance = 0.0;

  double get totalIncome => _totalIncome;
  double get totalExpense => _totalExpense;
  double get netBalance => _netBalance;

  Future<void> loadTransactions() async {
    _setLoading(true);
    _clearError();

    try {
      _transactions = await _transactionService.getUserTransactions();
      _filteredTransactions = List.from(_transactions);
      _calculateStats();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadTransactionsByDateRange(DateTime start, DateTime end) async {
    _setLoading(true);
    _clearError();

    try {
      _transactions = await _transactionService.getTransactionsByDateRange(start, end);
      _filteredTransactions = List.from(_transactions);
      _calculateStats();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadAccountTransactions(int accountId) async {
    _setLoading(true);
    _clearError();

    try {
      _transactions = await _transactionService.getAccountTransactions(accountId);
      _filteredTransactions = List.from(_transactions);
      _calculateStats();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createTransaction(TransactionRequest request) async {
    _setLoading(true);
    _clearError();

    try {
      final newTransaction = await _transactionService.createTransaction(request);
      _transactions.insert(0, newTransaction);
      _applyFilters();
      _calculateStats();
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> updateTransaction(int id, TransactionRequest request) async {
    _setLoading(true);
    _clearError();

    try {
      final updatedTransaction = await _transactionService.updateTransaction(id, request);
      final index = _transactions.indexWhere((t) => t.id == id);
      if (index != -1) {
        _transactions[index] = updatedTransaction;
      }
      _applyFilters();
      _calculateStats();
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> deleteTransaction(int id) async {
    _setLoading(true);
    _clearError();

    try {
      await _transactionService.deleteTransaction(id);
      _transactions.removeWhere((t) => t.id == id);
      _applyFilters();
      _calculateStats();
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  void filterTransactions({
    String? searchQuery,
    List<TransactionType>? types,
    List<int>? categoryIds,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    _filteredTransactions = _transactions.where((t) {
      // Search filter
      if (searchQuery != null && searchQuery.isNotEmpty) {
        if (!t.description.toLowerCase().contains(searchQuery.toLowerCase())) {
          return false;
        }
      }

      // Type filter
      if (types != null && types.isNotEmpty) {
        if (!types.contains(t.type)) {
          return false;
        }
      }

      // Category filter
      if (categoryIds != null && categoryIds.isNotEmpty) {
        if (t.categoryId == null || !categoryIds.contains(t.categoryId)) {
          return false;
        }
      }

      // Date range filter
      if (startDate != null && t.transactionDate.isBefore(startDate)) {
        return false;
      }
      if (endDate != null && t.transactionDate.isAfter(endDate)) {
        return false;
      }

      return true;
    }).toList();

    notifyListeners();
  }

  void clearFilters() {
    _filteredTransactions = List.from(_transactions);
    notifyListeners();
  }

  List<TransactionResponse> getRecentTransactions(int limit) {
    final sorted = List<TransactionResponse>.from(_transactions)
      ..sort((a, b) => b.transactionDate.compareTo(a.transactionDate));
    return sorted.take(limit).toList();
  }

  Map<String, double> getCategoryBreakdown(DateTime start, DateTime end) {
    final breakdown = <String, double>{};

    for (var t in _transactions) {
      if (t.type == TransactionType.expense &&
          t.transactionDate.isAfter(start) &&
          t.transactionDate.isBefore(end)) {
        final categoryName = t.categoryName ?? 'Other';
        breakdown[categoryName] = (breakdown[categoryName] ?? 0) + t.amount;
      }
    }

    return breakdown;
  }

  void _calculateStats() {
    _totalIncome = 0.0;
    _totalExpense = 0.0;

    for (var t in _transactions) {
      if (t.type == TransactionType.income) {
        _totalIncome += t.amount;
      } else if (t.type == TransactionType.expense) {
        _totalExpense += t.amount;
      }
    }

    _netBalance = _totalIncome - _totalExpense;
    notifyListeners();
  }

  void _applyFilters() {
    _filteredTransactions = List.from(_transactions);
  }

  TransactionResponse? getTransactionById(int id) {
    try {
      return _transactions.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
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