import 'package:flutter/material.dart';
import 'package:fintrack/src/models/account/account_response.dart';
import 'package:fintrack/src/models/transaction/transaction_response.dart';
import 'package:fintrack/src/widgets/cards/transaction_card.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';

class AccountDetailPage extends StatefulWidget {
  final AccountResponse account;

  const AccountDetailPage({super.key, required this.account});

  @override
  State<AccountDetailPage> createState() => _AccountDetailPageState();
}

class _AccountDetailPageState extends State<AccountDetailPage> {
  final List<TransactionResponse> _transactions = [
    TransactionResponse(
      id: 1,
      description: 'Grocery Shopping',
      amount: -156.75,
      type: TransactionType.expense,
      transactionDate: DateTime.now().subtract(const Duration(days: 2)),
      notes: 'Weekly grocery shopping',
      attachmentUrl: null,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      accountId: 1,
      accountName: 'Checking Account',
      categoryId: 1,
      categoryName: 'Groceries',
      toAccountId: null,
      toAccountName: null,
      userId: 1,
    ),
    TransactionResponse(
      id: 2,
      description: 'Salary Deposit',
      amount: 4500.00,
      type: TransactionType.income,
      transactionDate: DateTime.now().subtract(const Duration(days: 5)),
      notes: 'Monthly salary deposit',
      attachmentUrl: null,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      updatedAt: DateTime.now().subtract(const Duration(days: 5)),
      accountId: 1,
      accountName: 'Checking Account',
      categoryId: 2,
      categoryName: 'Salary',
      toAccountId: null,
      toAccountName: null,
      userId: 1,
    ),
    TransactionResponse(
      id: 3,
      description: 'Electricity Bill',
      amount: -120.30,
      type: TransactionType.expense,
      transactionDate: DateTime.now().subtract(const Duration(days: 8)),
      notes: null,
      attachmentUrl: null,
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
      updatedAt: DateTime.now().subtract(const Duration(days: 8)),
      accountId: 1,
      accountName: 'Checking Account',
      categoryId: 3,
      categoryName: 'Utilities',
      toAccountId: null,
      toAccountName: null,
      userId: 1,
    ),
    TransactionResponse(
      id: 4,
      description: 'Transfer to Savings',
      amount: -500.00,
      type: TransactionType.transfer,
      transactionDate: DateTime.now().subtract(const Duration(days: 1)),
      notes: 'Monthly savings transfer',
      attachmentUrl: null,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      accountId: 1,
      accountName: 'Checking Account',
      categoryId: null,
      categoryName: null,
      toAccountId: 2,
      toAccountName: 'Savings Account',
      userId: 1,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.account.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: _editAccount,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Account Summary Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Current Balance',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '\$${widget.account.balance.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: _getBalanceColor(widget.account.balance),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildAccountInfo('Initial Balance', '\$${widget.account.initialBalance.toStringAsFixed(2)}'),
                        _buildAccountInfo('Account Type', widget.account.type.displayName),
                        _buildAccountInfo('Currency', widget.account.currency),
                      ],
                    ),
                    if (widget.account.description != null) ...[
                      const SizedBox(height: 16),
                      Text(
                        widget.account.description!,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                          fontStyle: FontStyle.italic,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Recent Transactions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Transactions',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextButton(
                  onPressed: _viewAllTransactions,
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ..._transactions.map((transaction) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: TransactionCard(
                transaction: transaction,
                onTap: () => _viewTransactionDetails(transaction),
                showAccount: false,
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountInfo(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textTertiary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Color _getBalanceColor(double balance) {
    if (balance > 0) return AppColors.income;
    if (balance < 0) return AppColors.expense;
    return AppColors.textSecondary;
  }

  void _editAccount() {
    // Navigate to edit account page
    // Example: context.pushNamed(Routes.editAccount, arguments: widget.account);
  }

  void _viewAllTransactions() {
    // Navigate to transactions page filtered by this account
    // Example: context.pushNamed(Routes.transactions, arguments: {'accountId': widget.account.id});
  }

  void _viewTransactionDetails(TransactionResponse transaction) {
    // Navigate to transaction details page
    // Example: context.pushNamed(Routes.transactionDetail, arguments: transaction);
  }
}