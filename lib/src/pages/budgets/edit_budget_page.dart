import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/models/budget/budget_response.dart';
import 'package:fintrack/src/widgets/forms/budget_form.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/providers/budget_provider.dart';
import 'package:fintrack/src/providers/category_provider.dart';
import 'package:fintrack/src/models/budget/budget_request.dart';

class EditBudgetPage extends StatefulWidget {
  final int budgetId;

  const EditBudgetPage({super.key, required this.budgetId});

  @override
  State<EditBudgetPage> createState() => _EditBudgetPageState();
}

class _EditBudgetPageState extends State<EditBudgetPage> {
  BudgetResponse? _budget;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await Future.wait([
      Provider.of<CategoryProvider>(context, listen: false).loadCategories(),
      Provider.of<BudgetProvider>(context, listen: false).loadBudgets(),
    ]);

    setState(() {
      _budget = Provider.of<BudgetProvider>(context, listen: false).getBudgetById(widget.budgetId);
    });
  }

  void _updateBudget(
      String name,
      double amount,
      DateTime startDate,
      DateTime endDate,
      int? categoryId,
      String? description,
      ) async {
    setState(() => _isLoading = true);

    try {
      final request = BudgetRequest(
        name: name,
        amount: amount,
        startDate: startDate,
        endDate: endDate,
        categoryId: categoryId,
        description: description,
      );

      final provider = Provider.of<BudgetProvider>(context, listen: false);
      final success = await provider.updateBudget(widget.budgetId, request);

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Budget updated successfully'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update budget: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_budget == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Consumer<CategoryProvider>(
      builder: (context, categoryProvider, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Edit Budget'),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: BudgetForm(
              onSubmit: _updateBudget,
              isLoading: _isLoading,
              initialName: _budget!.name,
              initialAmount: _budget!.amount,
              initialStartDate: _budget!.startDate,
              initialEndDate: _budget!.endDate,
              initialCategoryId: _budget!.categoryId,
              initialDescription: _budget!.description,
              categories: categoryProvider.allCategories,
            ),
          ),
        );
      },
    );
  }
}