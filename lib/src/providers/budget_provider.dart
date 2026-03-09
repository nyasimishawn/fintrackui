import 'package:flutter/foundation.dart';
import 'package:fintrack/src/models/budget/budget_response.dart';
import 'package:fintrack/src/models/budget/budget_request.dart';
import 'package:fintrack/src/services/api/budget_service.dart';

class BudgetProvider with ChangeNotifier {
  final BudgetService _budgetService;

  List<BudgetResponse> _budgets = [];
  List<BudgetResponse> _activeBudgets = [];
  bool _isLoading = false;
  String? _error;

  BudgetProvider({
    required BudgetService budgetService,
    // Remove SecureStorage if not needed
  }) : _budgetService = budgetService;

  // Getters
  List<BudgetResponse> get budgets => _budgets;
  List<BudgetResponse> get activeBudgets => _activeBudgets;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadBudgets() async {
    _setLoading(true);
    _error = null;

    try {
      _budgets = await _budgetService.getUserBudgets();
      _activeBudgets = await _budgetService.getActiveBudgets();
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error loading budgets: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createBudget(BudgetRequest request) async {
    _setLoading(true);
    _error = null;

    try {
      final newBudget = await _budgetService.createBudget(request);
      _budgets.add(newBudget);
      if (newBudget.isActive) {
        _activeBudgets.add(newBudget);
      }
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error creating budget: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> updateBudget(int id, BudgetRequest request) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedBudget = await _budgetService.updateBudget(id, request);

      final index = _budgets.indexWhere((b) => b.id == id);
      if (index != -1) {
        _budgets[index] = updatedBudget;
      }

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

      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error updating budget: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> deleteBudget(int id) async {
    _setLoading(true);
    _error = null;

    try {
      await _budgetService.deleteBudget(id);
      _budgets.removeWhere((b) => b.id == id);
      _activeBudgets.removeWhere((b) => b.id == id);
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error deleting budget: $e');
      return false;
    } finally {
      _setLoading(false);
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

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}