import 'package:fintrack/src/models/category/category.dart';
import 'package:fintrack/src/models/category/category_response.dart';
import 'package:fintrack/src/services/api/api_service.dart';
import 'package:fintrack/src/services/api/auth_service.dart';
import 'package:fintrack/src/config/api_endpoints.dart';

class CategoryService {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();

  // Get all user categories
  Future<List<CategoryResponse>> getUserCategories() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<List<dynamic>>(
        ApiEndpoints.categories,
        token: token,
        fromJsonT: (data) => data as List<dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!
            .map((item) => CategoryResponse.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get system categories
  Future<List<CategoryResponse>> getSystemCategories() async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<List<dynamic>>(
        ApiEndpoints.systemCategories,
        token: token,
        fromJsonT: (data) => data as List<dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!
            .map((item) => CategoryResponse.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get categories by type
  Future<List<CategoryResponse>> getCategoriesByType(String type) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<List<dynamic>>(
        ApiEndpoints.categoriesByType(type),
        token: token,
        fromJsonT: (data) => data as List<dynamic>,
      );

      if (response.success && response.data != null) {
        return response.data!
            .map((item) => CategoryResponse.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get all available categories (user + system)
  Future<List<CategoryResponse>> getAllCategories() async {
    try {
      final userCategories = await getUserCategories();
      final systemCategories = await getSystemCategories();
      return [...userCategories, ...systemCategories];
    } catch (e) {
      rethrow;
    }
  }

  // Get category by ID
  Future<CategoryResponse> getCategoryById(int id) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiEndpoints.categoryById(id),
        token: token,
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return CategoryResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Create new category
  Future<CategoryResponse> createCategory(Category category) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiEndpoints.categories,
        token: token,
        body: category.toJson(),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return CategoryResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Update category
  Future<CategoryResponse> updateCategory(int id, Category category) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.put<Map<String, dynamic>>(
        ApiEndpoints.categoryById(id),
        token: token,
        body: category.toJson(),
        fromJsonT: (data) => data as Map<String, dynamic>,
      );

      if (response.success && response.data != null) {
        return CategoryResponse.fromJson(response.data!);
      } else {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Delete category
  Future<void> deleteCategory(int id) async {
    try {
      final token = await _authService.getAuthToken();
      final response = await _apiService.delete<void>(
        ApiEndpoints.categoryById(id),
        token: token,
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get expense categories
  Future<List<CategoryResponse>> getExpenseCategories() async {
    return getCategoriesByType('EXPENSE');
  }

  // Get income categories
  Future<List<CategoryResponse>> getIncomeCategories() async {
    return getCategoriesByType('INCOME');
  }
}