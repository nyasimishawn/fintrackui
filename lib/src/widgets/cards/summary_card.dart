import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/utils/formatters/currency_formatter.dart';

class SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final Color valueColor;
  final IconData? icon;
  final Color iconColor;
  final VoidCallback? onTap;
  final bool isHighlighted;

  const SummaryCard({
    super.key,
    required this.title,
    required this.value,
    this.subtitle,
    this.valueColor = AppColors.textPrimary,
    this.icon,
    this.iconColor = AppColors.primary,
    this.onTap,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: isHighlighted ? 4 : 2,
      color: isHighlighted ? AppColors.primary.withOpacity(0.05) : null,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (icon != null)
                    Icon(
                      icon,
                      size: 20,
                      color: iconColor,
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: valueColor,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class FinancialSummaryCard extends StatelessWidget {
  final String title;
  final double income;
  final double expense;
  final double balance;
  final String currency;
  final VoidCallback? onTap;

  const FinancialSummaryCard({
    super.key,
    required this.title,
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
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              _buildAmountRow('Income', income, AppColors.income),
              const SizedBox(height: 8),
              _buildAmountRow('Expense', expense, AppColors.expense),
              const Divider(height: 24),
              _buildAmountRow('Balance', balance, _getBalanceColor(balance)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAmountRow(String label, double amount, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          CurrencyFormatter.format(amount),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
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