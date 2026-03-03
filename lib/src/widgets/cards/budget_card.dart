import 'package:flutter/material.dart';
import 'package:fintrack/src/models/budget/budget_response.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/utils/formatters/currency_formatter.dart';
import 'package:fintrack/src/utils/formatters/date_formatter.dart';

class BudgetCard extends StatelessWidget {
  final BudgetResponse budget;
  final VoidCallback? onTap;
  final bool showProgress;

  const BudgetCard({
    super.key,
    required this.budget,
    this.onTap,
    this.showProgress = true,
  });

  @override
  Widget build(BuildContext context) {
    final progress = budget.progressPercentage / 100;
    final isOverBudget = budget.isOverBudget;
    final isNearLimit = budget.isNearLimit;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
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
                  Expanded(
                    child: Text(
                      budget.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  _buildStatusIndicator(isOverBudget, isNearLimit),
                ],
              ),
              if (budget.description != null && budget.description!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    budget.description!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              const SizedBox(height: 12),
              if (showProgress) _buildProgressBar(progress, isOverBudget),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${budget.progressPercentage.toStringAsFixed(1)}%',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: _getProgressColor(progress, isOverBudget),
                    ),
                  ),
                  Text(
                    '${DateFormatter.formatDate(budget.startDate)} - ${DateFormatter.formatDate(budget.endDate)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Spent: ${CurrencyFormatter.format(budget.spentAmount)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    'Remaining: ${CurrencyFormatter.format(budget.remainingAmount)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: _getRemainingColor(budget.remainingAmount),
                    ),
                  ),
                ],
              ),
              if (budget.categoryName != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    'Category: ${budget.categoryName!}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textTertiary,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar(double progress, bool isOverBudget) {
    return Stack(
      children: [
        Container(
          height: 6,
          decoration: BoxDecoration(
            color: AppColors.borderLight,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          height: 6,
          width: double.infinity,
          decoration: BoxDecoration(
            color: _getProgressColor(progress, isOverBudget),
            borderRadius: BorderRadius.circular(3),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: progress.clamp(0.0, 1.0),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusIndicator(bool isOverBudget, bool isNearLimit) {
    if (isOverBudget) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: AppColors.error.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          'Over Budget',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppColors.error,
          ),
        ),
      );
    } else if (isNearLimit) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: AppColors.warning.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          'Near Limit',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppColors.warning,
          ),
        ),
      );
    }
    return const SizedBox();
  }

  Color _getProgressColor(double progress, bool isOverBudget) {
    if (isOverBudget) return AppColors.error;
    if (progress >= 0.8) return AppColors.warning;
    return AppColors.primary;
  }

  Color _getRemainingColor(double remaining) {
    if (remaining < 0) return AppColors.error;
    if (remaining < budget.amount * 0.2) return AppColors.warning;
    return AppColors.success;
  }
}