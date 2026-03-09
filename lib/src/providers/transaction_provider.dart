import 'package:flutter/foundation.dart';
import 'package:fintrack/src/models/transaction/transaction_response.dart';
import 'package:fintrack/src/models/transaction/transaction_request.dart';
import 'package:fintrack/src/services/api/transaction_service.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';

class TransactionProvider with ChangeNotifier {
  final TransactionService _transactionService;

  List<TransactionResponse> _transactions = [];
  List<TransactionResponse> _filteredTransactions = [];
  bool _isLoading = false;
  String? _error;

  double _totalIncome = 0.0;
  double _totalExpense = 0.0;
  double _netBalance = 0.0;

  TransactionProvider({
    required TransactionService transactionService,
    // Remove SecureStorage if not needed
  }) : _transactionService = transactionService;

  // Getters
  List<TransactionResponse> get transactions => _filteredTransactions;
  List<TransactionResponse> get allTransactions => _transactions;
  bool get isLoading => _isLoading;
  String? get error => _error;
  double get totalIncome => _totalIncome;
  double get totalExpense => _totalExpense;
  double get netBalance => _netBalance;

  Future<void> loadTransactions() async {
    _setLoading(true);
    _error = null;

    try {
      _transactions = await _transactionService.getUserTransactions();
      _filteredTransactions = List.from(_transactions);
      _calculateStats();
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error loading transactions: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createTransaction(TransactionRequest request) async {
    _setLoading(true);
    _error = null;

    try {
      final newTransaction = await _transactionService.createTransaction(request);
      _transactions.insert(0, newTransaction);
      _filteredTransactions = List.from(_transactions);
      _calculateStats();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error creating transaction: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> updateTransaction(int id, TransactionRequest request) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedTransaction = await _transactionService.updateTransaction(id, request);
      final index = _transactions.indexWhere((t) => t.id == id);
      if (index != -1) {
        _transactions[index] = updatedTransaction;
      }
      _filteredTransactions = List.from(_transactions);
      _calculateStats();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error updating transaction: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> deleteTransaction(int id) async {
    _setLoading(true);
    _error = null;

    try {
      await _transactionService.deleteTransaction(id);
      _transactions.removeWhere((t) => t.id == id);
      _filteredTransactions = List.from(_transactions);
      _calculateStats();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error deleting transaction: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  TransactionResponse? getTransactionById(int id) {
    try {
      return _transactions.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }

  List<TransactionResponse> getRecentTransactions(int limit) {
    final sorted = List<TransactionResponse>.from(_transactions)
      ..sort((a, b) => b.transactionDate.compareTo(a.transactionDate));
    return sorted.take(limit).toList();
  }

  void filterTransactions({
    String? searchQuery,
    List<TransactionType>? types,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    _filteredTransactions = _transactions.where((t) {
      if (searchQuery != null && searchQuery.isNotEmpty) {
        if (!t.description.toLowerCase().contains(searchQuery.toLowerCase())) {
          return false;
        }
      }

      if (types != null && types.isNotEmpty) {
        if (!types.contains(t.type)) {
          return false;
        }
      }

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
  Future<void> loadAccountTransactions(int accountId) async {
    _setLoading(true);
    _error = null;

    try {
      _transactions = await _transactionService.getAccountTransactions(accountId);
      _filteredTransactions = List.from(_transactions);
      _calculateStats();
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error loading account transactions: $e');
    } finally {
      _setLoading(false);
    }
  }

  void clearFilters() {
    _filteredTransactions = List.from(_transactions);
    notifyListeners();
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

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}