import 'package:flutter/foundation.dart';
import 'package:fintrack/src/models/account/account_response.dart';
import 'package:fintrack/src/services/api/account_service.dart';
import 'package:fintrack/src/models/account/account.dart';
import 'package:fintrack/src/utils/enums/account_type.dart';

class AccountProvider with ChangeNotifier {
  final AccountService _accountService;

  AccountProvider({required AccountService accountService})
      : _accountService = accountService;

  // State
  bool _isLoading = false;
  String? _error;
  List<AccountResponse> _accounts = [];
  AccountResponse? _selectedAccount;
  double _totalBalance = 0.0;

  // Getters
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<AccountResponse> get accounts => _accounts;
  AccountResponse? get selectedAccount => _selectedAccount;
  double get totalBalance => _totalBalance;

  // Actions
  Future<void> loadAccounts() async {
    _setLoading(true);
    _error = null;

    try {
      _accounts = await _accountService.getUserAccounts();
      _calculateTotalBalance();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> createAccount(Account account) async {
    _setLoading(true);
    _error = null;

    try {
      final newAccount = await _accountService.createAccount(account);
      _accounts.add(newAccount);
      _calculateTotalBalance();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateAccount(int id, Account account) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedAccount = await _accountService.updateAccount(id, account);
      final index = _accounts.indexWhere((acc) => acc.id == id);
      if (index != -1) {
        _accounts[index] = updatedAccount;
        _calculateTotalBalance();
        notifyListeners();
      }
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteAccount(int id) async {
    _setLoading(true);
    _error = null;

    try {
      await _accountService.deleteAccount(id);
      _accounts.removeWhere((acc) => acc.id == id);
      _calculateTotalBalance();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateAccountBalance(int accountId, double newBalance) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedAccount = await _accountService.updateAccountBalance(accountId, newBalance);
      final index = _accounts.indexWhere((acc) => acc.id == accountId);
      if (index != -1) {
        _accounts[index] = updatedAccount;
        _calculateTotalBalance();
        notifyListeners();
      }
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  void selectAccount(AccountResponse? account) {
    _selectedAccount = account;
    notifyListeners();
  }

  AccountResponse? getAccountById(int id) {
    try {
      return _accounts.firstWhere((acc) => acc.id == id);
    } catch (e) {
      return null;
    }
  }

  List<AccountResponse> getAccountsByType(AccountType type) {
    return _accounts.where((acc) => acc.type == type).toList();
  }

  // Private methods
  void _calculateTotalBalance() {
    _totalBalance = _accounts.fold(0.0, (sum, account) => sum + account.balance);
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
    _selectedAccount = null;
    notifyListeners();
  }
}