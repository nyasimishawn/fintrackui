import 'package:flutter/material.dart';
import 'package:fintrack/src/models/goal/goal_response.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/utils/formatters/currency_formatter.dart';
import 'package:fintrack/src/utils/formatters/date_formatter.dart';

class GoalCard extends StatelessWidget {
  final GoalResponse goal;
  final VoidCallback? onTap;
  final bool showProgress;

  const GoalCard({
    super.key,
    required this.goal,
    this.onTap,
    this.showProgress = true,
  });

  @override
  Widget build(BuildContext context) {
    final progress = goal.progressPercentage / 100;
    final isCompleted = goal.isCompleted;
    final isOverdue = goal.isOverdue;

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
                      goal.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  _buildStatusIndicator(isCompleted, isOverdue),
                ],
              ),
              if (goal.description != null && goal.description!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    goal.description!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              const SizedBox(height: 12),
              if (showProgress) _buildProgressBar(progress, isCompleted),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${goal.progressPercentage.toStringAsFixed(1)}%',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: _getProgressColor(progress, isCompleted),
                    ),
                  ),
                  if (goal.targetDate != null)
                    Text(
                      _getDaysRemainingText(goal.daysRemaining),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: _getDaysRemainingColor(goal.daysRemaining),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Saved: ${CurrencyFormatter.format(goal.currentAmount)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    'Target: ${CurrencyFormatter.format(goal.targetAmount)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              if (goal.savingsAccountName != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    'Account: ${goal.savingsAccountName!}',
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

  Widget _buildProgressBar(double progress, bool isCompleted) {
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
            color: _getProgressColor(progress, isCompleted),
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

  Widget _buildStatusIndicator(bool isCompleted, bool isOverdue) {
    if (isCompleted) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: AppColors.success.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          'Completed',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppColors.success,
          ),
        ),
      );
    } else if (isOverdue) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: AppColors.error.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          'Overdue',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppColors.error,
          ),
        ),
      );
    }
    return const SizedBox();
  }

  Color _getProgressColor(double progress, bool isCompleted) {
    if (isCompleted) return AppColors.success;
    if (progress >= 0.8) return AppColors.warning;
    return AppColors.primary;
  }

  String _getDaysRemainingText(int daysRemaining) {
    if (daysRemaining < 0) return 'Overdue';
    if (daysRemaining == 0) return 'Due today';
    if (daysRemaining == 1) return '1 day left';
    if (daysRemaining < 30) return '$daysRemaining days left';
    if (daysRemaining < 365) return '${(daysRemaining / 30).round()} months left';
    return '${(daysRemaining / 365).round()} years left';
  }

  Color _getDaysRemainingColor(int daysRemaining) {
    if (daysRemaining < 0) return AppColors.error;
    if (daysRemaining == 0) return AppColors.warning;
    if (daysRemaining < 7) return AppColors.warning;
    return AppColors.textSecondary;
  }
}