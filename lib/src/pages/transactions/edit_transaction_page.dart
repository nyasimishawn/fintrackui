import 'package:flutter/material.dart';
import 'package:fintrack/src/models/transaction/transaction_response.dart';
import 'package:fintrack/src/widgets/forms/transaction_form.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/models/account/account_response.dart';
import 'package:fintrack/src/models/category/category_response.dart';
import 'package:fintrack/src/utils/enums/account_type.dart';
import 'package:fintrack/src/utils/enums/category_type.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';

class EditTransactionPage extends StatefulWidget {
  final TransactionResponse transaction;
  final Function(
      int accountId,
      int? categoryId,
      int? toAccountId,
      double amount,
      String type,
      String description,
      DateTime transactionDate,
      String? notes,
      ) onUpdateTransaction;

  const EditTransactionPage({
    super.key,
    required this.transaction,
    required this.onUpdateTransaction,
  });

  @override
  State<EditTransactionPage> createState() => _EditTransactionPageState();
}

class _EditTransactionPageState extends State<EditTransactionPage> {
  bool _isLoading = false;

  void _updateTransaction(
      int accountId,
      int? categoryId,
      int? toAccountId,
      double amount,
      String type,
      String description,
      DateTime transactionDate,
      String? notes,
      ) async {
    setState(() {
      _isLoading = true;
    });

    try {
      await widget.onUpdateTransaction(
        accountId,
        categoryId,
        toAccountId,
        amount,
        type,
        description,
        transactionDate,
        notes,
      );
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      // Handle error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update transaction: $e'),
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
        title: const Text('Edit Transaction'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: TransactionForm(
          onSubmit: _updateTransaction,
          isLoading: _isLoading,
          initialType: widget.transaction.type.name,
          accounts: _getMockAccounts(),
          categories: _getMockCategories(),
        ),
      ),
    );
  }

  // Mock data - replace with actual data from your state management
  List<AccountResponse> _getMockAccounts() {
    return [
      AccountResponse(
        id: 1,
        name: 'Main Checking',
        type: AccountType.bank,
        balance: 8560.75,
        initialBalance: 5000.00, // Added required field
        currency: 'USD',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        userId: 1,
      ),
      AccountResponse(
        id: 2,
        name: 'Savings Account',
        type: AccountType.savings,
        balance: 4000.00,
        initialBalance: 3000.00, // Added required field
        currency: 'USD',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        userId: 1,
      ),
    ];
  }

  List<CategoryResponse> _getMockCategories() {
    return [
      CategoryResponse(
        id: 1,
        name: 'Food',
        description: 'Food and dining expenses',
        transactionType: TransactionType.expense,
        isSystem: true,
        createdAt: DateTime.now(),
      ),
      CategoryResponse(
        id: 2,
        name: 'Salary',
        description: 'Salary and income',
        transactionType: TransactionType.income,
        isSystem: true,
        createdAt: DateTime.now(),
      ),
      CategoryResponse(
        id: 3,
        name: 'Utilities',
        description: 'Utility bills and services',
        transactionType: TransactionType.expense,
        isSystem: true,
        createdAt: DateTime.now(),
      ),
      CategoryResponse(
        id: 4,
        name: 'Entertainment',
        description: 'Entertainment and leisure',
        transactionType: TransactionType.expense,
        isSystem: true,
        createdAt: DateTime.now(),
      ),
      CategoryResponse(
        id: 5,
        name: 'Transfer',
        description: 'Account transfers',
        transactionType: TransactionType.transfer,
        isSystem: true,
        createdAt: DateTime.now(),
      ),
    ];
  }
}