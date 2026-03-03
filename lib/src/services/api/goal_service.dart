import 'package:fintrack/src/models/goal/goal.dart';
import 'package:fintrack/src/models/goal/goal_request.dart';
import 'package:fintrack/src/models/goal/goal_response.dart';
import 'package:fintrack/src/services/api/api_service.dart';
import 'package:fintrack/src/services/api/auth_service.dart';
import 'package:fintrack/src/config/api_endpoints.dart';

class GoalService {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();

  // Get all user goals
  Future<List<GoalResponse>> getUserGoals() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<List<dynamic>>(
        ApiEndpoints.goals,
        token: token,
        fromJsonT: (data) => data as List<dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!
            .map((item) => GoalResponse.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get active goals
  Future<List<GoalResponse>> getActiveGoals() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<List<dynamic>>(
        ApiEndpoints.activeGoals,
        token: token,
        fromJsonT: (data) => data as List<dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!
            .map((item) => GoalResponse.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get goal by ID
  Future<GoalResponse> getGoalById(int id) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiEndpoints.goalById(id),
        token: token,
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return GoalResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Create new goal
  Future<GoalResponse> createGoal(GoalRequest goalRequest) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiEndpoints.goals,
        token: token,
        body: goalRequest.toJson(),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return GoalResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Update goal
  Future<GoalResponse> updateGoal(int id, GoalRequest goalRequest) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.put<Map<String, dynamic>>(
        ApiEndpoints.goalById(id),
        token: token,
        body: goalRequest.toJson(),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return GoalResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Delete goal
  Future<void> deleteGoal(int id) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.delete<void>(
        ApiEndpoints.goalById(id),
        token: token,
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Update goal progress
  Future<GoalResponse> updateGoalProgress(int goalId, double amount) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiEndpoints.updateGoalProgress(goalId),
        token: token,
        body: {'amount': amount},
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return GoalResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Check goal completion
  Future<void> checkGoalCompletion() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.post<void>(
        ApiEndpoints.checkGoalCompletion,
        token: token,
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get goals that are near completion
  Future<List<GoalResponse>> getNearCompletionGoals() async {
    try {
      final goals = await getActiveGoals();
      return goals.where((goal) => goal.progressPercentage >= 75).toList();
    } catch (e) {
      rethrow;
    }
  }

  // Get overdue goals
  Future<List<GoalResponse>> getOverdueGoals() async {
    try {
      final goals = await getActiveGoals();
      return goals.where((goal) => goal.isOverdue).toList();
    } catch (e) {
      rethrow;
    }
  }
}