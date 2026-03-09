import 'package:flutter/foundation.dart';
import 'package:fintrack/src/models/goal/goal_response.dart';
import 'package:fintrack/src/models/goal/goal_request.dart';
import 'package:fintrack/src/services/api/goal_service.dart';

class GoalProvider with ChangeNotifier {
  final GoalService _goalService;

  List<GoalResponse> _goals = [];
  List<GoalResponse> _activeGoals = [];
  bool _isLoading = false;
  String? _error;

  GoalProvider({
    required GoalService goalService,
    // Remove SecureStorage if not needed
  }) : _goalService = goalService;

  // Getters
  List<GoalResponse> get goals => _goals;
  List<GoalResponse> get activeGoals => _activeGoals;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadGoals() async {
    _setLoading(true);
    _error = null;

    try {
      _goals = await _goalService.getUserGoals();
      _activeGoals = await _goalService.getActiveGoals();
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error loading goals: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createGoal(GoalRequest request) async {
    _setLoading(true);
    _error = null;

    try {
      final newGoal = await _goalService.createGoal(request);
      _goals.add(newGoal);
      if (!newGoal.isCompleted) {
        _activeGoals.add(newGoal);
      }
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error creating goal: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> updateGoal(int id, GoalRequest request) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedGoal = await _goalService.updateGoal(id, request);

      final index = _goals.indexWhere((g) => g.id == id);
      if (index != -1) {
        _goals[index] = updatedGoal;
      }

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

      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error updating goal: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> deleteGoal(int id) async {
    _setLoading(true);
    _error = null;

    try {
      await _goalService.deleteGoal(id);
      _goals.removeWhere((g) => g.id == id);
      _activeGoals.removeWhere((g) => g.id == id);
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error deleting goal: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> updateGoalProgress(int goalId, double amount) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedGoal = await _goalService.updateGoalProgress(goalId, amount);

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

      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      debugPrint('Error updating goal progress: $e');
      return false;
    } finally {
      _setLoading(false);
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

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}