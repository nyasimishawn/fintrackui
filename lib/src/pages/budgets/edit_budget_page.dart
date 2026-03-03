import 'package:flutter/material.dart';
import 'package:fintrack/src/models/budget/budget_response.dart';
import 'package:fintrack/src/widgets/forms/budget_form.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/utils/enums/category_type.dart';
import 'package:fintrack/src/models/category/category_response.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';



class EditBudgetPage extends StatefulWidget {
  final BudgetResponse budget;
  final Function(
      String name,
      double amount,
      DateTime startDate,
      DateTime endDate,
      int? categoryId,
      String? description,
      ) onUpdateBudget;

  const EditBudgetPage({
    super.key,
    required this.budget,
    required this.onUpdateBudget,
  });

  @override
  State<EditBudgetPage> createState() => _EditBudgetPageState();
}

class _EditBudgetPageState extends State<EditBudgetPage> {
  bool _isLoading = false;

  void _updateBudget(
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
      await widget.onUpdateBudget(name, amount, startDate, endDate, categoryId, description);
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      // Handle error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update budget: $e'),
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
        title: const Text('Edit Budget'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: BudgetForm(
          onSubmit: _updateBudget,
          isLoading: _isLoading,
          initialName: widget.budget.name,
          initialAmount: widget.budget.amount,
          initialStartDate: widget.budget.startDate,
          initialEndDate: widget.budget.endDate,
          initialCategoryId: widget.budget.categoryId,
          initialDescription: widget.budget.description,
          categories: _getMockCategories(),
        ),
      ),
    );
  }

  // Mock data - replace with actual data from your state management
  List<CategoryResponse> _getMockCategories() {
    return [
      CategoryResponse(
      id: 1,
      name: 'Food',
      transactionType: TransactionType.expense,
      isSystem: true,
      createdAt: DateTime.now(), description: '',
    ),
      CategoryResponse(
        id: 3,
        name: 'Entertainment',
        transactionType: TransactionType.expense,
        isSystem: true,
        createdAt: DateTime.now(), description: '',
      ),

      CategoryResponse(
      id: 3,
      name: 'Transport',
    transactionType: TransactionType.expense,
    isSystem: true,
    createdAt: DateTime.now(), description: '',
    )
    ];
  }
}



