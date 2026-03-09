import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/widgets/forms/transaction_form.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/pages/auth/AuthViewModel.dart';
import 'package:fintrack/src/pages/budgets/BudgetViewModel.dart';
import 'package:fintrack/src/pages/categories/CategoryViewModel.dart';
import 'package:fintrack/src/pages/goals/GoalViewModel.dart';
import 'package:fintrack/src/pages/accounts/AccountViewModel.dart';
import 'package:fintrack/src/pages/transactions/TransactionViewModel.dart';
import 'package:fintrack/src/models/transaction/transaction_request.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';

class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await Future.wait([
      context.read<AccountViewModel>().loadAccounts(),
      context.read<CategoryViewModel>().loadCategories(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer3<TransactionViewModel, AccountViewModel, CategoryViewModel>(
      builder: (context, transactionVM, accountVM, categoryVM, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Add Transaction'),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: TransactionForm(
              onSubmit: (
                  int accountId,
                  int? categoryId,
                  int? toAccountId,
                  double amount,
                  TransactionType type, // Now using TransactionType enum
                  String description,
                  DateTime date,
                  String? notes,
                  ) async {
                final request = TransactionRequest(
                  accountId: accountId,
                  categoryId: categoryId,
                  toAccountId: toAccountId,
                  amount: amount,
                  type: type, // Pass the enum directly
                  description: description,
                  transactionDate: date,
                  notes: notes,
                );

                final success = await transactionVM.createTransaction(request);

                if (success && mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Transaction added successfully'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  Navigator.of(context).pop();
                }
              },
              isLoading: transactionVM.isLoading,
              accounts: accountVM.accounts,
              categories: categoryVM.allCategories,
              error: transactionVM.error, // Now this works
            ),
          ),
        );
      },
    );
  }
}