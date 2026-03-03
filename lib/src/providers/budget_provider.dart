import 'package:flutter/foundation.dart';
import 'package:fintrack/src/models/budget/budget_response.dart';
import 'package:fintrack/src/services/api/budget_service.dart';
import 'package:fintrack/src/models/budget/budget_request.dart';


class BudgetProvider with ChangeNotifier {
  final BudgetService _budgetService;

  BudgetProvider({required BudgetService budgetService})
      : _budgetService = budgetService;

  // State
  bool _isLoading = false;
  String? _error;
  List<BudgetResponse> _budgets = [];
  List<BudgetResponse> _activeBudgets = [];
  BudgetResponse? _selectedBudget;

  // Getters
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<BudgetResponse> get budgets => _budgets;
  List<BudgetResponse> get activeBudgets => _activeBudgets;
  BudgetResponse? get selectedBudget => _selectedBudget;

  // Actions
  Future<void> loadBudgets() async {
    _setLoading(true);
    _error = null;

    try {
      _budgets = await _budgetService.getUserBudgets();
      _updateActiveBudgets();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadActiveBudgets() async {
    _setLoading(true);
    _error = null;

    try {
      _activeBudgets = await _budgetService.getActiveBudgets();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> createBudget(BudgetRequest budget) async {
    _setLoading(true);
    _error = null;

    try {
      final newBudget = await _budgetService.createBudget(budget);
      _budgets.add(newBudget);
      _updateActiveBudgets();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateBudget(int id, BudgetRequest budget) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedBudget = await _budgetService.updateBudget(id, budget);
      final index = _budgets.indexWhere((b) => b.id == id);
      if (index != -1) {
        _budgets[index] = updatedBudget;
        _updateActiveBudgets();
        notifyListeners();
      }
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteBudget(int id) async {
    _setLoading(true);
    _error = null;

    try {
      await _budgetService.deleteBudget(id);
      _budgets.removeWhere((b) => b.id == id);
      _updateActiveBudgets();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> recalculateBudgetProgress(int budgetId) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedBudget = await _budgetService.recalculateBudgetProgress(budgetId);
      final index = _budgets.indexWhere((b) => b.id == budgetId);
      if (index != -1) {
        _budgets[index] = updatedBudget;
        _updateActiveBudgets();
        notifyListeners();
      }
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> checkBudgetAlerts() async {
    try {
      await _budgetService.checkBudgetAlerts();
      await loadBudgets(); // Reload to get updated alert status
    } catch (e) {
      _handleError(e);
    }
  }

  void selectBudget(BudgetResponse? budget) {
    _selectedBudget = budget;
    notifyListeners();
  }

  List<BudgetResponse> getOverBudgetBudgets() {
    return _budgets.where((budget) => budget.isOverBudget).toList();
  }

  List<BudgetResponse> getNearLimitBudgets() {
    return _budgets.where((budget) => budget.isNearLimit && !budget.isOverBudget).toList();
  }

  List<BudgetResponse> getBudgetsByCategory(int categoryId) {
    return _budgets.where((budget) => budget.categoryId == categoryId).toList();
  }

  BudgetResponse? getBudgetById(int id) {
    try {
      return _budgets.firstWhere((budget) => budget.id == id);
    } catch (e) {
      return null;
    }
  }

  // Private methods
  void _updateActiveBudgets() {
    _activeBudgets = _budgets.where((budget) => budget.isActive).toList();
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
    _selectedBudget = null;
    notifyListeners();
  }
}