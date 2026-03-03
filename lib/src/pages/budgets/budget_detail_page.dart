import 'package:flutter/material.dart';
import 'package:fintrack/src/models/budget/budget_response.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/utils/formatters/currency_formatter.dart';
import 'package:fintrack/src/utils/formatters/date_formatter.dart';

class BudgetDetailPage extends StatefulWidget {
  final BudgetResponse budget;

  const BudgetDetailPage({super.key, required this.budget});

  @override
  State<BudgetDetailPage> createState() => _BudgetDetailPageState();
}

class _BudgetDetailPageState extends State<BudgetDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.budget.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: _editBudget,
          ),
          IconButton(
            icon: const Icon(Icons.delete_outlined),
            onPressed: _deleteBudget,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Budget Summary Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Budget Progress',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${widget.budget.progressPercentage.toStringAsFixed(1)}%',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: _getProgressColor(widget.budget.progressPercentage),
                      ),
                    ),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: widget.budget.progressPercentage / 100,
                      backgroundColor: AppColors.borderLight,
                      color: _getProgressColor(widget.budget.progressPercentage),
                      minHeight: 8,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildBudgetInfo('Budget', '\$${widget.budget.amount}'),
                        _buildBudgetInfo('Spent', '\$${widget.budget.spentAmount}'),
                        _buildBudgetInfo('Remaining', '\$${widget.budget.remainingAmount}'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Budget Details
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Budget Details',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildDetailRow('Name', widget.budget.name),
                    if (widget.budget.description != null)
                      _buildDetailRow('Description', widget.budget.description!),
                    _buildDetailRow('Period', '${DateFormatter.formatDate(widget.budget.startDate)} - ${DateFormatter.formatDate(widget.budget.endDate)}'),
                    _buildDetailRow('Days Remaining', '${widget.budget.daysRemaining} days'),
                    if (widget.budget.categoryName != null)
                      _buildDetailRow('Category', widget.budget.categoryName!),
                    _buildDetailRow('Alert Threshold', '${widget.budget.alertThreshold}%'),
                    _buildDetailRow('Status', widget.budget.isActive ? 'Active' : 'Inactive'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Budget Alerts
            if (widget.budget.isNearLimit || widget.budget.isOverBudget) ...[
              Card(
                color: widget.budget.isOverBudget
                    ? AppColors.error.withOpacity(0.1)
                    : AppColors.warning.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        widget.budget.isOverBudget ? Icons.error_outline : Icons.warning_amber_outlined,
                        color: widget.budget.isOverBudget ? AppColors.error : AppColors.warning,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          widget.budget.isOverBudget
                              ? 'You have exceeded your budget by \$${(widget.budget.spentAmount - widget.budget.amount).abs()}'
                              : 'You are approaching your budget limit (${widget.budget.progressPercentage.toStringAsFixed(1)}%)',
                          style: TextStyle(
                            color: widget.budget.isOverBudget ? AppColors.error : AppColors.warning,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBudgetInfo(String label, String value) {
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

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getProgressColor(double progress) {
    if (progress >= 100) return AppColors.error;
    if (progress >= 80) return AppColors.warning;
    return AppColors.primary;
  }

  void _editBudget() {
    // Navigate to edit budget page
  }

  void _deleteBudget() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Budget'),
        content: const Text('Are you sure you want to delete this budget? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Delete budget logic
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}