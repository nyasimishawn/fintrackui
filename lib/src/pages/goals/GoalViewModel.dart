import 'package:flutter/material.dart';
import 'package:fintrack/src/models/goal/goal_response.dart';
import 'package:fintrack/src/models/goal/goal_request.dart';
import 'package:fintrack/src/services/api/goal_service.dart';

class GoalViewModel extends ChangeNotifier {
  final GoalService _goalService = GoalService();

  List<GoalResponse> _goals = [];
  List<GoalResponse> _activeGoals = [];
  bool _isLoading = false;
  String? _error;

  List<GoalResponse> get goals => _goals;
  List<GoalResponse> get activeGoals => _activeGoals;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadGoals() async {
    _setLoading(true);
    _clearError();

    try {
      _goals = await _goalService.getUserGoals();
      _activeGoals = await _goalService.getActiveGoals();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createGoal(GoalRequest request) async {
    _setLoading(true);
    _clearError();

    try {
      final newGoal = await _goalService.createGoal(request);
      _goals.add(newGoal);
      if (!newGoal.isCompleted) {
        _activeGoals.add(newGoal);
      }
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> updateGoal(int id, GoalRequest request) async {
    _setLoading(true);
    _clearError();

    try {
      final updatedGoal = await _goalService.updateGoal(id, request);

      // Update in goals list
      final index = _goals.indexWhere((g) => g.id == id);
      if (index != -1) {
        _goals[index] = updatedGoal;
      }

      // Update in active goals list
      final activeIndex = _activeGoals.indexWhere((g) => g.id == id);
      if (!updatedGoal.isCompleted) {
        if (activeIndex != -1) {
          _activeGoals[activeIndex] = updatedGoal;
        } else {
          _activeGoals.add(updatedGoal);
        }
      } else {
        if (activeIndex != -1) {
          _activeGoals.removeAt(activeIndex);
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

  Future<bool> deleteGoal(int id) async {
    _setLoading(true);
    _clearError();

    try {
      await _goalService.deleteGoal(id);
      _goals.removeWhere((g) => g.id == id);
      _activeGoals.removeWhere((g) => g.id == id);
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<GoalResponse?> updateGoalProgress(int goalId, double amount) async {
    try {
      final updatedGoal = await _goalService.updateGoalProgress(goalId, amount);

      // Update in both lists
      final index = _goals.indexWhere((g) => g.id == goalId);
      if (index != -1) {
        _goals[index] = updatedGoal;
      }

      final activeIndex = _activeGoals.indexWhere((g) => g.id == goalId);
      if (!updatedGoal.isCompleted) {
        if (activeIndex != -1) {
          _activeGoals[activeIndex] = updatedGoal;
        }
      } else {
        if (activeIndex != -1) {
          _activeGoals.removeAt(activeIndex);
        }
      }

      return updatedGoal;
    } catch (e) {
      _setError(e.toString());
      return null;
    }
  }

  GoalResponse? getGoalById(int id) {
    try {
      return _goals.firstWhere((g) => g.id == id);
    } catch (e) {
      return null;
    }
  }

  List<GoalResponse> getNearCompletionGoals() {
    return _activeGoals.where((g) => g.progressPercentage >= 75).toList();
  }

  List<GoalResponse> getOverdueGoals() {
    return _activeGoals.where((g) => g.isOverdue).toList();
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