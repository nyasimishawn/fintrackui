import 'package:flutter/foundation.dart';
import 'package:fintrack/src/services/api/report_service.dart';

class ReportProvider with ChangeNotifier {
  final ReportService _reportService;

  ReportProvider({required ReportService reportService})
      : _reportService = reportService;

  // State
  bool _isLoading = false;
  String? _error;
  Map<String, dynamic>? _monthlySummary;
  Map<String, dynamic>? _categoryBreakdown;
  Map<String, dynamic>? _incomeVsExpense;
  Map<String, dynamic>? _accountBalances;
  Map<String, dynamic>? _budgetProgress;
  Map<String, dynamic>? _goalProgress;

  // Getters
  bool get isLoading => _isLoading;
  String? get error => _error;
  Map<String, dynamic>? get monthlySummary => _monthlySummary;
  Map<String, dynamic>? get categoryBreakdown => _categoryBreakdown;
  Map<String, dynamic>? get incomeVsExpense => _incomeVsExpense;
  Map<String, dynamic>? get accountBalances => _accountBalances;
  Map<String, dynamic>? get budgetProgress => _budgetProgress;
  Map<String, dynamic>? get goalProgress => _goalProgress;

  // Actions
  Future<void> loadMonthlySummary(int year, int month) async {
    _setLoading(true);
    _error = null;

    try {
      _monthlySummary = await _reportService.getMonthlySummary(year, month);
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadCategoryBreakdown(DateTime startDate, DateTime endDate) async {
    _setLoading(true);
    _error = null;

    try {
      _categoryBreakdown = await _reportService.getCategoryBreakdown(startDate, endDate);
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadIncomeVsExpense(DateTime startDate, DateTime endDate) async {
    _setLoading(true);
    _error = null;

    try {
      _incomeVsExpense = await _reportService.getIncomeVsExpense(startDate, endDate);
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadAccountBalances() async {
    _setLoading(true);
    _error = null;

    try {
      _accountBalances = await _reportService.getAccountBalances();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadBudgetProgress() async {
    _setLoading(true);
    _error = null;

    try {
      _budgetProgress = await _reportService.getBudgetProgressReport();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadGoalProgress() async {
    _setLoading(true);
    _error = null;

    try {
      _goalProgress = await _reportService.getGoalProgressReport();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadAllReports({
    required int year,
    required int month,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    _setLoading(true);
    _error = null;

    try {
      await Future.wait([
        loadMonthlySummary(year, month),
        loadCategoryBreakdown(startDate, endDate),
        loadIncomeVsExpense(startDate, endDate),
        loadAccountBalances(),
        loadBudgetProgress(),
        loadGoalProgress(),
      ]);
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  void clearReports() {
    _monthlySummary = null;
    _categoryBreakdown = null;
    _incomeVsExpense = null;
    _accountBalances = null;
    _budgetProgress = null;
    _goalProgress = null;
    notifyListeners();
  }

  // Analytics helpers
  double getTotalIncome() {
    return _incomeVsExpense?['totalIncome'] ?? 0.0;
  }

  double getTotalExpense() {
    return _incomeVsExpense?['totalExpenses'] ?? 0.0;
  }

  double getNetSavings() {
    return getTotalIncome() - getTotalExpense();
  }

  double getSavingsRate() {
    final totalIncome = getTotalIncome();
    if (totalIncome == 0) return 0.0;
    return (getNetSavings() / totalIncome) * 100;
  }

  Map<String, double> getExpenseByCategory() {
    final breakdown = _categoryBreakdown?['breakdown'] as Map<String, dynamic>?;
    if (breakdown == null) return {};

    final result = <String, double>{};
    breakdown.forEach((key, value) {
      if (value is double) {
        result[key] = value;
      } else if (value is int) {
        result[key] = value.toDouble();
      }
    });

    return result;
  }

  List<Map<String, dynamic>> getBudgetProgressList() {
    final progress = _budgetProgress?['budgets'] as List<dynamic>?;
    if (progress == null) return [];

    return progress.cast<Map<String, dynamic>>();
  }

  List<Map<String, dynamic>> getGoalProgressList() {
    final progress = _goalProgress?['goals'] as List<dynamic>?;
    if (progress == null) return [];

    return progress.cast<Map<String, dynamic>>();
  }

  // Private methods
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
}