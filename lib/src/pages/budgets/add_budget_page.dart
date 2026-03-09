import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/widgets/forms/budget_form.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/providers/budget_provider.dart';
import 'package:fintrack/src/providers/category_provider.dart';
import 'package:fintrack/src/models/budget/budget_request.dart';

class AddBudgetPage extends StatefulWidget {
  const AddBudgetPage({super.key});

  @override
  State<AddBudgetPage> createState() => _AddBudgetPageState();
}

class _AddBudgetPageState extends State<AddBudgetPage> {
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    await Provider.of<CategoryProvider>(context, listen: false).loadCategories();
  }

  void _createBudget(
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
      final success = await provider.createBudget(request);

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Budget created successfully'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to create budget: $e'),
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
    return Consumer<CategoryProvider>(
      builder: (context, categoryProvider, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Create Budget'),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: BudgetForm(
              onSubmit: _createBudget,
              isLoading: _isLoading,
              categories: categoryProvider.allCategories,
            ),
          ),
        );
      },
    );
  }
}