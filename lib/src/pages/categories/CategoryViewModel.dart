import 'package:flutter/material.dart';
import 'package:fintrack/src/models/category/category_response.dart';
import 'package:fintrack/src/models/category/category.dart';
import 'package:fintrack/src/services/api/category_service.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';

class CategoryViewModel extends ChangeNotifier {
  final CategoryService _categoryService = CategoryService();

  List<CategoryResponse> _userCategories = [];
  List<CategoryResponse> _systemCategories = [];
  List<CategoryResponse> _allCategories = [];
  bool _isLoading = false;
  String? _error;

  List<CategoryResponse> get userCategories => _userCategories;
  List<CategoryResponse> get systemCategories => _systemCategories;
  List<CategoryResponse> get allCategories => _allCategories;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadCategories() async {
    _setLoading(true);
    _clearError();

    try {
      _userCategories = await _categoryService.getUserCategories();
      _systemCategories = await _categoryService.getSystemCategories();
      _allCategories = [..._userCategories, ..._systemCategories];
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createCategory(Category category) async {
    _setLoading(true);
    _clearError();

    try {
      final newCategory = await _categoryService.createCategory(category);
      _userCategories.add(newCategory);
      _allCategories = [..._userCategories, ..._systemCategories];
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> updateCategory(int id, Category category) async {
    _setLoading(true);
    _clearError();

    try {
      final updatedCategory = await _categoryService.updateCategory(id, category);

      final index = _userCategories.indexWhere((c) => c.id == id);
      if (index != -1) {
        _userCategories[index] = updatedCategory;
      }

      _allCategories = [..._userCategories, ..._systemCategories];
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> deleteCategory(int id) async {
    _setLoading(true);
    _clearError();

    try {
      await _categoryService.deleteCategory(id);
      _userCategories.removeWhere((c) => c.id == id);
      _allCategories = [..._userCategories, ..._systemCategories];
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  List<CategoryResponse> getCategoriesByType(TransactionType type) {
    return _allCategories.where((c) => c.transactionType == type).toList();
  }

  CategoryResponse? getCategoryById(int id) {
    try {
      return _allCategories.firstWhere((c) => c.id == id);
    } catch (e) {
      return null;
    }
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