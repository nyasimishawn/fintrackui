import 'package:flutter/foundation.dart';
import 'package:fintrack/src/models/goal/goal_response.dart';
import 'package:fintrack/src/models/goal/goal_request.dart';
import 'package:fintrack/src/services/api/goal_service.dart';



class GoalProvider with ChangeNotifier {
  final GoalService _goalService;

  GoalProvider({required GoalService goalService})
      : _goalService = goalService;

  // State
  bool _isLoading = false;
  String? _error;
  List<GoalResponse> _goals = [];
  List<GoalResponse> _activeGoals = [];
  GoalResponse? _selectedGoal;

  // Getters
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<GoalResponse> get goals => _goals;
  List<GoalResponse> get activeGoals => _activeGoals;
  GoalResponse? get selectedGoal => _selectedGoal;

  // Actions
  Future<void> loadGoals() async {
    _setLoading(true);
    _error = null;

    try {
      _goals = await _goalService.getUserGoals();
      _updateActiveGoals();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadActiveGoals() async {
    _setLoading(true);
    _error = null;

    try {
      _activeGoals = await _goalService.getActiveGoals();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> createGoal(GoalRequest goal) async {
    _setLoading(true);
    _error = null;

    try {
      final newGoal = await _goalService.createGoal(goal);
      _goals.add(newGoal);
      _updateActiveGoals();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateGoal(int id, GoalRequest goal) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedGoal = await _goalService.updateGoal(id, goal);
      final index = _goals.indexWhere((g) => g.id == id);
      if (index != -1) {
        _goals[index] = updatedGoal;
        _updateActiveGoals();
        notifyListeners();
      }
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteGoal(int id) async {
    _setLoading(true);
    _error = null;

    try {
      await _goalService.deleteGoal(id);
      _goals.removeWhere((g) => g.id == id);
      _updateActiveGoals();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateGoalProgress(int goalId, double amount) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedGoal = await _goalService.updateGoalProgress(goalId, amount);
      final index = _goals.indexWhere((g) => g.id == goalId);
      if (index != -1) {
        _goals[index] = updatedGoal;
        _updateActiveGoals();
        notifyListeners();
      }
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> checkGoalCompletion() async {
    try {
      await _goalService.checkGoalCompletion();
      await loadGoals(); // Reload to get updated completion status
    } catch (e) {
      _handleError(e);
    }
  }

  void selectGoal(GoalResponse? goal) {
    _selectedGoal = goal;
    notifyListeners();
  }

  List<GoalResponse> getCompletedGoals() {
    return _goals.where((goal) => goal.isCompleted).toList();
  }

  List<GoalResponse> getOverdueGoals() {
    return _goals.where((goal) => goal.isOverdue).toList();
  }

  List<GoalResponse> getGoalsByAccount(int accountId) {
    return _goals.where((goal) => goal.savingsAccountId == accountId).toList();
  }

  GoalResponse? getGoalById(int id) {
    try {
      return _goals.firstWhere((goal) => goal.id == id);
    } catch (e) {
      return null;
    }
  }

  // Analytics
  double getTotalTargetAmount() {
    return _goals.fold(0.0, (sum, goal) => sum + goal.targetAmount);
  }

  double getTotalCurrentAmount() {
    return _goals.fold(0.0, (sum, goal) => sum + goal.currentAmount);
  }

  double getOverallProgressPercentage() {
    final totalTarget = getTotalTargetAmount();
    if (totalTarget == 0) return 0.0;
    return (getTotalCurrentAmount() / totalTarget) * 100;
  }

  int getDaysUntilNextGoal() {
    final upcomingGoals = _goals
        .where((goal) => !goal.isCompleted && goal.targetDate != null)
        .toList();

    if (upcomingGoals.isEmpty) return -1;

    upcomingGoals.sort((a, b) => a.daysRemaining.compareTo(b.daysRemaining));
    return upcomingGoals.first.daysRemaining;
  }

  // Private methods
  void _updateActiveGoals() {
    _activeGoals = _goals.where((goal) => !goal.isCompleted).toList();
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
    _selectedGoal = null;
    notifyListeners();
  }
}