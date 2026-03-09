import 'package:flutter/material.dart';
import 'package:fintrack/src/models/budget/budget_response.dart';
import 'package:fintrack/src/models/budget/budget_request.dart';
import 'package:fintrack/src/services/api/budget_service.dart';

class BudgetViewModel extends ChangeNotifier {
  final BudgetService _budgetService = BudgetService();

  List<BudgetResponse> _budgets = [];
  List<BudgetResponse> _activeBudgets = [];
  bool _isLoading = false;
  String? _error;

  List<BudgetResponse> get budgets => _budgets;
  List<BudgetResponse> get activeBudgets => _activeBudgets;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadBudgets() async {
    _setLoading(true);
    _clearError();

    try {
      _budgets = await _budgetService.getUserBudgets();
      _activeBudgets = await _budgetService.getActiveBudgets();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createBudget(BudgetRequest request) async {
    _setLoading(true);
    _clearError();

    try {
      final newBudget = await _budgetService.createBudget(request);
      _budgets.add(newBudget);
      if (newBudget.isActive) {
        _activeBudgets.add(newBudget);
      }
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> updateBudget(int id, BudgetRequest request) async {
    _setLoading(true);
    _clearError();

    try {
      final updatedBudget = await _budgetService.updateBudget(id, request);

      // Update in budgets list
      final index = _budgets.indexWhere((b) => b.id == id);
      if (index != -1) {
        _budgets[index] = updatedBudget;
      }

      // Update in active budgets list
      final activeIndex = _activeBudgets.indexWhere((b) => b.id == id);
      if (updatedBudget.isActive) {
        if (activeIndex != -1) {
          _activeBudgets[activeIndex] = updatedBudget;
        } else {
          _activeBudgets.add(updatedBudget);
        }
      } else {
        if (activeIndex != -1) {
          _activeBudgets.removeAt(activeIndex);
        }
      }

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> deleteBudget(int id) async {
    _setLoading(true);
    _clearError();

    try {
      await _budgetService.deleteBudget(id);
      _budgets.removeWhere((b) => b.id == id);
      _activeBudgets.removeWhere((b) => b.id == id);
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<BudgetResponse?> recalculateBudgetProgress(int budgetId) async {
    try {
      return await _budgetService.recalculateBudgetProgress(budgetId);
    } catch (e) {
      _setError(e.toString());
      return null;
    }
  }

  BudgetResponse? getBudgetById(int id) {
    try {
      return _budgets.firstWhere((b) => b.id == id);
    } catch (e) {
      return null;
    }
  }

  List<BudgetResponse> getAlertingBudgets() {
    return _activeBudgets.where((b) => b.isNearLimit || b.isOverBudget).toList();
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