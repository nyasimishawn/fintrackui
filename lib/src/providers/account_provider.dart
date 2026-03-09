import 'package:flutter/foundation.dart';
import 'package:fintrack/src/models/account/account_response.dart';
import 'package:fintrack/src/models/account/account.dart'; // Changed to Account model
import 'package:fintrack/src/services/api/account_service.dart';
import 'package:fintrack/src/utils/enums/account_type.dart';

class AccountProvider with ChangeNotifier {
  final AccountService _accountService;

  List<AccountResponse> _accounts = [];
  double _totalBalance = 0.0;
  bool _isLoading = false;
  String? _error;

  AccountProvider({
    required AccountService accountService,
  }) : _accountService = accountService;

  // Getters
  List<AccountResponse> get accounts => _accounts;
  double get totalBalance => _totalBalance;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Methods
  Future<void> loadAccounts() async {
    _setLoading(true);
    _error = null;

    try {
      _accounts = await _accountService.getUserAccounts();
      _totalBalance = await _accountService.getTotalBalance();
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error loading accounts: $e');
    } finally {
      _setLoading(false);
    }
  }

  // FIXED: Create account using Account model instead of AccountRequest
  Future<bool> createAccount({
    required String name,
    required AccountType type,
    required double balance,
    double initialBalance = 0.0,
    String? description,
    String currency = 'USD',
  }) async {
    _setLoading(true);
    _error = null;

    try {
      // Create Account model
      final account = Account(
        name: name,
        type: type,
        balance: balance,
        initialBalance: initialBalance,
        description: description,
        currency: currency,
      );

      final newAccount = await _accountService.createAccount(account); // Pass Account, not AccountRequest
      _accounts.add(newAccount);
      await _updateTotalBalance();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error creating account: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // FIXED: Update account using Account model
  Future<bool> updateAccount({
    required int id,
    required String name,
    required AccountType type,
    required double balance,
    double initialBalance = 0.0,
    String? description,
    String currency = 'USD',
  }) async {
    _setLoading(true);
    _error = null;

    try {
      // Create Account model for update (include id)
      final account = Account(
        id: id,
        name: name,
        type: type,
        balance: balance,
        initialBalance: initialBalance,
        description: description,
        currency: currency,
      );

      final updatedAccount = await _accountService.updateAccount(id, account); // Pass Account
      final index = _accounts.indexWhere((a) => a.id == id);
      if (index != -1) {
        _accounts[index] = updatedAccount;
      }
      await _updateTotalBalance();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error updating account: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Alternative: If you need to pass an existing Account object
  Future<bool> updateAccountWithObject(Account account) async {
    if (account.id == null) {
      _error = 'Account ID is required for update';
      return false;
    }

    return updateAccount(
      id: account.id!,
      name: account.name,
      type: account.type,
      balance: account.balance,
      initialBalance: account.initialBalance,
      description: account.description,
      currency: account.currency,
    );
  }

  // Delete account
  Future<bool> deleteAccount(int id) async {
    _setLoading(true);
    _error = null;

    try {
      await _accountService.deleteAccount(id);
      _accounts.removeWhere((a) => a.id == id);
      await _updateTotalBalance();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error deleting account: $e');
      return false;
    } finally {
      _setLoading(false);
    }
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

  // Search accounts by name
  List<AccountResponse> searchAccounts(String query) {
    if (query.isEmpty) return _accounts;
    return _accounts.where((a)
    => a.name.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  // Refresh accounts (pull to refresh)
  Future<void> refreshAccounts() async {
    await loadAccounts();
  }

  // Update total balance
  Future<void> _updateTotalBalance() async {
    _totalBalance = await _accountService.getTotalBalance();
    notifyListeners();
  }

  // Set loading state
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Reset provider
  void reset() {
    _accounts = [];
    _totalBalance = 0.0;
    _isLoading = false;
    _error = null;
    notifyListeners();
  }

  // Debug helper
  void printAccounts() {
    debugPrint('=== AccountProvider State ===');
    debugPrint('Accounts: ${_accounts.length}');
    debugPrint('Total Balance: $_totalBalance');
    debugPrint('Loading: $_isLoading');
    debugPrint('Error: $_error');
    for (var account in _accounts) {
      debugPrint('  - ${account.name}: ${account.balance} (${account.type})');
    }
  }
}