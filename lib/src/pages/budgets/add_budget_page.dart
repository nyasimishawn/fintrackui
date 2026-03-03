import 'package:flutter/material.dart';
import 'package:fintrack/src/widgets/forms/budget_form.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/models/category/category_response.dart';
import 'package:fintrack/src/utils/enums/category_type.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';

class AddBudgetPage extends StatefulWidget {
  final Function(
      String name,
      double amount,
      DateTime startDate,
      DateTime endDate,
      int? categoryId,
      String? description,
      ) onCreateBudget;

  const AddBudgetPage({super.key, required this.onCreateBudget});

  @override
  State<AddBudgetPage> createState() => _AddBudgetPageState();
}

class _AddBudgetPageState extends State<AddBudgetPage> {
  bool _isLoading = false;

  void _createBudget(
      String name,
      double amount,
      DateTime startDate,
      DateTime endDate,
      int? categoryId,
      String? description,
      ) async {
    setState(() {
      _isLoading = true;
    });

    try {
      await widget.onCreateBudget(name, amount, startDate, endDate, categoryId, description);
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      // Handle error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to create budget: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Budget'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: BudgetForm(
          onSubmit: _createBudget,
          isLoading: _isLoading,
          categories: _getMockCategories(),
        ),
      ),
    );
  }

  // Mock data - using only transactionType since type doesn't exist
  List<CategoryResponse> _getMockCategories() {
    return [
      CategoryResponse(
        id: 1,
        name: 'Food',
        transactionType: TransactionType.expense,
        isSystem: true,
        createdAt: DateTime.now(),
        description: 'Food and dining expenses',
      ),
      CategoryResponse(
        id: 2,
        name: 'Entertainment',
        transactionType: TransactionType.expense,
        isSystem: true,
        createdAt: DateTime.now(),
        description: 'Entertainment and leisure expenses',
      ),
      CategoryResponse(
        id: 3,
        name: 'Transport',
        transactionType: TransactionType.expense,
        isSystem: true,
        createdAt: DateTime.now(),
        description: 'Transportation expenses',
      ),
      CategoryResponse(
        id: 4,
        name: 'Utilities',
        transactionType: TransactionType.expense,
        isSystem: true,
        createdAt: DateTime.now(),
        description: 'Utility bills and services',
      ),
      CategoryResponse(
        id: 5,
        name: 'Shopping',
        transactionType: TransactionType.expense,
        isSystem: true,
        createdAt: DateTime.now(),
        description: 'Shopping and personal items',
      ),
    ];
  }
}