
import 'package:flutter/foundation.dart' hide Category;
import 'package:fintrack/src/models/category/category_response.dart';
import 'package:fintrack/src/services/api/category_service.dart';
import 'package:fintrack/src/models/category/category.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';
import 'package:fintrack/src/utils/enums/category_type.dart';



class CategoryProvider with ChangeNotifier {
  final CategoryService _categoryService;

  CategoryProvider({required CategoryService categoryService})
      : _categoryService = categoryService;

  // State
  bool _isLoading = false;
  String? _error;
  List<CategoryResponse> _categories = [];
  List<CategoryResponse> _userCategories = [];
  List<CategoryResponse> _systemCategories = [];
  CategoryResponse? _selectedCategory;

  // Getters
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<CategoryResponse> get categories => _categories;
  List<CategoryResponse> get userCategories => _userCategories;
  List<CategoryResponse> get systemCategories => _systemCategories;
  CategoryResponse? get selectedCategory => _selectedCategory;

  // Actions
  Future<void> loadCategories() async {
    _setLoading(true);
    _error = null;

    try {
      final userCats = await _categoryService.getUserCategories();
      final systemCats = await _categoryService.getSystemCategories();

      _userCategories = userCats;
      _systemCategories = systemCats;
      _categories = [...systemCats, ...userCats];

      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadSystemCategories() async {
    _setLoading(true);
    _error = null;

    try {
      _systemCategories = await _categoryService.getSystemCategories();
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> createCategory(Category category) async {
    _setLoading(true);
    _error = null;

    try {
      final newCategory = await _categoryService.createCategory(category);
      _userCategories.add(newCategory);
      _categories.add(newCategory);
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateCategory(int id, Category category) async {
    _setLoading(true);
    _error = null;

    try {
      final updatedCategory = await _categoryService.updateCategory(id, category);

      // Update in user categories
      final userIndex = _userCategories.indexWhere((c) => c.id == id);
      if (userIndex != -1) {
        _userCategories[userIndex] = updatedCategory;
      }

      // Update in all categories
      final allIndex = _categories.indexWhere((c) => c.id == id);
      if (allIndex != -1) {
        _categories[allIndex] = updatedCategory;
      }

      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteCategory(int id) async {
    _setLoading(true);
    _error = null;

    try {
      await _categoryService.deleteCategory(id);
      _userCategories.removeWhere((c) => c.id == id);
      _categories.removeWhere((c) => c.id == id);
      notifyListeners();
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<List<CategoryResponse>> getCategoriesByType(CategoryType type) async {
    try {
      return await _categoryService.getCategoriesByType(type as String);
    } catch (e) {
      _handleError(e);
      return [];
    }
  }

  void selectCategory(CategoryResponse? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  CategoryResponse? getCategoryById(int id) {
    try {
      return _categories.firstWhere((category) => category.id == id);
    } catch (e) {
      return null;
    }
  }

  List<CategoryResponse> getCategoriesForTransactionType(TransactionType transactionType) {
    final categoryType = transactionType == TransactionType.income
        ? CategoryType.income
        : CategoryType.expense;

    return _categories.where((category) => category.type == categoryType).toList();
  }

  List<CategoryResponse> getDefaultCategories() {
    return _systemCategories.where((category) => category.isSystem).toList();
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

  void clearSelection() {
    _selectedCategory = null;
    notifyListeners();
  }
}