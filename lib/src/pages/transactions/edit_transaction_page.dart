import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/models/transaction/transaction_response.dart';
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

class EditTransactionPage extends StatefulWidget {
  final int transactionId;

  const EditTransactionPage({
    super.key,
    required this.transactionId,
  });

  @override
  State<EditTransactionPage> createState() => _EditTransactionPageState();
}

class _EditTransactionPageState extends State<EditTransactionPage> {
  TransactionResponse? _transaction;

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

    // Get the transaction from the viewmodel
    _transaction = context.read<TransactionViewModel>().getTransactionById(widget.transactionId);

    // If not found in viewmodel, try loading from service
    if (_transaction == null) {
      await context.read<TransactionViewModel>().loadTransactions();
      _transaction = context.read<TransactionViewModel>().getTransactionById(widget.transactionId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer3<TransactionViewModel, AccountViewModel, CategoryViewModel>(
      builder: (context, transactionVM, accountVM, categoryVM, _) {
        if (_transaction == null) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Edit Transaction'),
            ),
            body: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Edit Transaction'),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: TransactionForm(
              onSubmit: (
                  int accountId,
                  int? categoryId,
                  int? toAccountId,
                  double amount,
                  TransactionType type, // Changed from String to TransactionType
                  String description,
                  DateTime date,
                  String? notes,
                  ) async {
                final request = TransactionRequest(
                  accountId: accountId,
                  categoryId: categoryId,
                  toAccountId: toAccountId,
                  amount: amount,
                  type: type, // Now passing TransactionType enum
                  description: description,
                  transactionDate: date,
                  notes: notes,
                );

                final success = await transactionVM.updateTransaction(
                  widget.transactionId,
                  request,
                );

                if (success && mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Transaction updated successfully'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  Navigator.of(context).pop();
                }
              },
              isLoading: transactionVM.isLoading,
              accounts: accountVM.accounts,
              categories: categoryVM.allCategories,
              error: transactionVM.error,

              // Pass initial values from the transaction
              initialType: _transaction!.type, // Now passing TransactionType
              initialAccountId: _transaction!.accountId,
              initialCategoryId: _transaction!.categoryId,
              initialToAccountId: _transaction!.toAccountId,
              initialAmount: _transaction!.amount,
              initialDescription: _transaction!.description,
              initialDate: _transaction!.transactionDate,
              initialNotes: _transaction!.notes,
            ),
          ),
        );
      },
    );
  }
}