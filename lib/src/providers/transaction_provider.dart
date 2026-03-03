import 'package:flutter/foundation.dart';
import 'package:fintrack/src/models/transaction/transaction_response.dart';
import 'package:fintrack/src/models/transaction/transaction_request.dart';
import 'package:fintrack/src/services/api/transaction_service.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';


class TransactionProvider with ChangeNotifier {
  final TransactionService _transactionService;

  TransactionProvider({required TransactionService transactionService})
      : _transactionService = transactionService;

  // State
  bool _isLoading = false;
  String? _error;
  List<TransactionResponse> _transactions = [];
  List<TransactionResponse> _filteredTransactions = [];
  TransactionResponse? _selectedTransaction;

  // Filter state
  String _searchQuery = '';
  List<String> _selectedTypes = [];
  List<int> _selectedCategories = [];
  List<int> _selectedAccounts = [];
  DateTime? _startDate;
  DateTime? _endDate;

  // Getters
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<TransactionResponse> get transactions => _transactions;
  List<TransactionResponse> get filteredTransactions => _filteredTransactions;
  TransactionResponse? get selectedTransaction => _selectedTransaction;

  // Filter getters
  String get searchQuery => _searchQuery;
  List<String> get selectedTypes => _selectedTypes;
  List<int> get selectedCategories => _selectedCategories;
  List<int> get selectedAccounts => _selectedAccounts;
  DateTime? get startDate => _startDate;
  DateTime? get endDate => _endDate;

  // Actions
  Future<void> loadTransactions() async {
    _setLoading(true);
    _error = null;

    try {
      _transactions = await _transactionService.getUserTransactions();
      _applyFilters();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> createTransaction(TransactionRequest transaction) async {
    _setLoading(true);
    _error = null;

    try {
      final newTransaction = await _transactionService.createTransaction(transaction);
      _transactions.insert(0, newTransaction);
      _applyFilters();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateTransaction(int id, TransactionRequest transaction) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedTransaction = await _transactionService.updateTransaction(id, transaction);
      final index = _transactions.indexWhere((t) => t.id == id);
      if (index != -1) {
        _transactions[index] = updatedTransaction;
        _applyFilters();
        notifyListeners();
      }
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteTransaction(int id) async {
    _setLoading(true);
    _error = null;

    try {
      await _transactionService.deleteTransaction(id);
      _transactions.removeWhere((t) => t.id == id);
      _applyFilters();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<List<TransactionResponse>> getAccountTransactions(int accountId) async {
    try {
      return await _transactionService.getAccountTransactions(accountId);
    } catch (e) {
      _handleError(e);
      return [];
    }
  }

  Future<List<TransactionResponse>> getTransactionsByDateRange(DateTime start, DateTime end) async {
    try {
      return await _transactionService.getTransactionsByDateRange(start, end);
    } catch (e) {
      _handleError(e);
      return [];
    }
  }

  // Filter actions
  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void setTypeFilter(List<String> types) {
    _selectedTypes = types;
    _applyFilters();
  }

  void setCategoryFilter(List<int> categoryIds) {
    _selectedCategories = categoryIds;
    _applyFilters();
  }

  void setAccountFilter(List<int> accountIds) {
    _selectedAccounts = accountIds;
    _applyFilters();
  }

  void setDateRange(DateTime? start, DateTime? end) {
    _startDate = start;
    _endDate = end;
    _applyFilters();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedTypes = [];
    _selectedCategories = [];
    _selectedAccounts = [];
    _startDate = null;
    _endDate = null;
    _filteredTransactions = List.from(_transactions);
    notifyListeners();
  }

  void selectTransaction(TransactionResponse? transaction) {
    _selectedTransaction = transaction;
    notifyListeners();
  }

  // Analytics
  double getTotalIncome(DateTime? start, DateTime? end) {
    final transactions = _getTransactionsInDateRange(start, end);
    return transactions
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double getTotalExpense(DateTime? start, DateTime? end) {
    final transactions = _getTransactionsInDateRange(start, end);
    return transactions
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double getNetSavings(DateTime? start, DateTime? end) {
    return getTotalIncome(start, end) - getTotalExpense(start, end);
  }

  Map<String, double> getCategoryBreakdown(DateTime? start, DateTime? end) {
    final transactions = _getTransactionsInDateRange(start, end);
    final breakdown = <String, double>{};

    for (final transaction in transactions) {
      if (transaction.type == TransactionType.expense && transaction.categoryName != null) {
        final category = transaction.categoryName!;
        breakdown[category] = (breakdown[category] ?? 0) + transaction.amount;
      }
    }

    return breakdown;
  }

  // Private methods
  void _applyFilters() {
    _filteredTransactions = _transactions.where((transaction) {
      // Search filter
      if (_searchQuery.isNotEmpty) {
        final matchesSearch = transaction.description
            .toLowerCase()
            .contains(_searchQuery.toLowerCase());
        if (!matchesSearch) return false;
      }

      // Type filter
      if (_selectedTypes.isNotEmpty) {
        if (!_selectedTypes.contains(transaction.type.name)) return false;
      }

      // Category filter
      if (_selectedCategories.isNotEmpty) {
        if (transaction.categoryId == null ||
            !_selectedCategories.contains(transaction.categoryId)) {
          return false;
        }
      }

      // Account filter
      if (_selectedAccounts.isNotEmpty) {
        if (!_selectedAccounts.contains(transaction.accountId)) return false;
      }

      // Date range filter
      if (_startDate != null && _endDate != null) {
        if (transaction.transactionDate.isBefore(_startDate!) ||
            transaction.transactionDate.isAfter(_endDate!)) {
          return false;
        }
      }

      return true;
    }).toList();

    notifyListeners();
  }

  List<TransactionResponse> _getTransactionsInDateRange(DateTime? start, DateTime? end) {
    if (start == null || end == null) return _transactions;

    return _transactions.where((transaction) {
      return !transaction.transactionDate.isBefore(start) &&
          !transaction.transactionDate.isAfter(end);
    }).toList();
  }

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

  void clearSelection() {
    _selectedTransaction = null;
    notifyListeners();
  }
}