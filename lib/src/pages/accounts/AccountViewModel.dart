import 'package:flutter/material.dart';
import 'package:fintrack/src/models/account/account_response.dart';
import 'package:fintrack/src/models/account/account.dart';
import 'package:fintrack/src/services/api/account_service.dart';
import 'package:fintrack/src/utils/enums/account_type.dart';

class AccountViewModel extends ChangeNotifier {
  final AccountService _accountService;

  List<AccountResponse> _accounts = [];
  double _totalBalance = 0.0;
  bool _isLoading = false;
  String? _error;

  // Getters
  List<AccountResponse> get accounts => _accounts;
  double get totalBalance => _totalBalance;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Constructor with dependency injection
  AccountViewModel({AccountService? accountService})
      : _accountService = accountService ?? AccountService();

  // Load all accounts
  Future<void> loadAccounts() async {
    _setLoading(true);
    _clearError();

    try {
      _accounts = await _accountService.getUserAccounts();
      _totalBalance = await _accountService.getTotalBalance();
      _setLoading(false);
    } catch (e) {
      _setError(_formatError(e));
      _setLoading(false);
    }
  }

  // FIXED: Create a new account using Account model instead of AccountRequest
  Future<bool> createAccount({
    required String name,
    required AccountType type,
    required double balance,
    double? initialBalance,
    String? description,
    String currency = 'USD',
  }) async {
    _setLoading(true);
    _clearError();

    try {
      // Create Account model instead of AccountRequest
      final account = Account(
        name: name,
        type: type,
        balance: balance,
        initialBalance: initialBalance ?? 0.0,
        description: description,
        currency: currency,
      );

      final newAccount = await _accountService.createAccount(account); // Now passing Account
      _accounts.add(newAccount);
      await _updateTotalBalance();

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(_formatError(e));
      _setLoading(false);
      return false;
    }
  }

  // FIXED: Update an existing account using Account model
  Future<bool> updateAccount({
    required int id,
    required String name,
    required AccountType type,
    required double balance,
    double? initialBalance,
    String? description,
    String currency = 'USD',
  }) async {
    _setLoading(true);
    _clearError();

    try {
      // Create Account model for update
      final account = Account(
        id: id, // Include id for update
        name: name,
        type: type,
        balance: balance,
        initialBalance: initialBalance ?? 0.0,
        description: description,
        currency: currency,
      );

      final updatedAccount = await _accountService.updateAccount(id, account); // Now passing Account
      final index = _accounts.indexWhere((a) => a.id == id);
      if (index != -1) {
        _accounts[index] = updatedAccount;
      }
      await _updateTotalBalance();

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(_formatError(e));
      _setLoading(false);
      return false;
    }
  }

  // Delete an account
  Future<bool> deleteAccount(int id) async {
    _setLoading(true);
    _clearError();

    try {
      await _accountService.deleteAccount(id);
      _accounts.removeWhere((a) => a.id == id);
      await _updateTotalBalance();

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(_formatError(e));
      _setLoading(false);
      return false;
    }
  }

  // Refresh accounts (pull to refresh)
  Future<void> refreshAccounts() async {
    await loadAccounts();
  }

  // Get account by ID
  AccountResponse? getAccountById(int id) {
    try {
      return _accounts.firstWhere((a) => a.id == id);
    } catch (e) {
      return null;
    }
  }

  // Get accounts by type
  List<AccountResponse> getAccountsByType(AccountType type) {
    return _accounts.where((a) => a.type == type).toList();
  }

  // Get total balance by type
  double getBalanceByType(AccountType type) {
    return _accounts
        .where((a) => a.type == type)
        .fold(0.0, (sum, a) => sum + a.balance);
  }

  // Private method to update total balance
  Future<void> _updateTotalBalance() async {
    _totalBalance = await _accountService.getTotalBalance();
    notifyListeners();
  }

  // Format error messages
  String _formatError(dynamic error) {
    return error.toString().replaceAll('Exception: ', '');
  }

  // Set loading state
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // Set error
  void _setError(String value) {
    _error = value;
    notifyListeners();
  }

  // Clear error
  void _clearError() {
    _error = null;
  }

  // Reset viewmodel state
  void reset() {
    _accounts = [];
    _totalBalance = 0.0;
    _isLoading = false;
    _error = null;
    notifyListeners();
  }
}