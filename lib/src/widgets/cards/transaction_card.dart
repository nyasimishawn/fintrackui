import 'package:flutter/material.dart';
import 'package:fintrack/src/models/transaction/transaction_response.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/asset_constants.dart';
import 'package:fintrack/src/utils/formatters/currency_formatter.dart';
import 'package:fintrack/src/utils/formatters/date_formatter.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';

class TransactionCard extends StatelessWidget {
  final TransactionResponse transaction;
  final VoidCallback? onTap;
  final bool showAccount;

  const TransactionCard({
    super.key,
    required this.transaction,
    this.onTap,
    this.showAccount = true,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: _getTypeColor(transaction.type).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Image.asset(
              _getTransactionTypeIcon(transaction.type),
              width: 20,
              height: 20,
              color: _getTypeColor(transaction.type),
            ),
          ),
        ),
        title: Text(
          transaction.description,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              DateFormatter.formatDate(transaction.transactionDate),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
            if (showAccount && transaction.accountName.isNotEmpty)
              Text(
                transaction.accountName,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
            if (transaction.categoryName != null && transaction.categoryName!.isNotEmpty)
              Text(
                transaction.categoryName!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              _formatAmount(transaction.type, transaction.amount),
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: _getTypeColor(transaction.type),
              ),
            ),
            if (transaction.type == TransactionType.transfer &&
                transaction.toAccountName != null)
              Text(
                '→ ${transaction.toAccountName}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }

  String _formatAmount(TransactionType type, double amount) {
    final formattedAmount = CurrencyFormatter.format(amount); // Remove currency parameter
    switch (type) {
      case TransactionType.income:
        return '+$formattedAmount';
      case TransactionType.expense:
        return '-$formattedAmount';
      case TransactionType.transfer:
        return formattedAmount;
    }
  }

  Color _getTypeColor(TransactionType type) {
    switch (type) {
      case TransactionType.income:
        return AppColors.income;
      case TransactionType.expense:
        return AppColors.expense;
      case TransactionType.transfer:
        return AppColors.transfer;
    }
  }

  String _getTransactionTypeIcon(TransactionType type) {
    switch (type) {
      case TransactionType.income:
        return AssetConstants.iconIncome;
      case TransactionType.expense:
        return AssetConstants.iconExpense;
      case TransactionType.transfer:
        return AssetConstants.iconTransfer;
    }
  }
}

class TransactionSummaryCard extends StatelessWidget {
  final String period;
  final double income;
  final double expense;
  final double balance;
  final String currency;
  final VoidCallback? onTap;

  const TransactionSummaryCard({
    super.key,
    required this.period,
    required this.income,
    required this.expense,
    required this.balance,
    required this.currency,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              period,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildAmountItem('Income', income, AppColors.income),
                _buildAmountItem('Expense', expense, AppColors.expense),
                _buildAmountItem('Balance', balance, _getBalanceColor(balance)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountItem(String label, double amount, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          CurrencyFormatter.format(amount),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: color,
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
}