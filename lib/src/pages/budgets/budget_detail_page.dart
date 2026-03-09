import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/models/budget/budget_response.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/utils/formatters/currency_formatter.dart';
import 'package:fintrack/src/utils/formatters/date_formatter.dart';
import 'package:fintrack/src/providers/budget_provider.dart';
import 'package:fintrack/src/config/routes.dart';
import 'package:fintrack/src/services/navigation/navigation_service.dart';

class BudgetDetailPage extends StatefulWidget {
  final int budgetId;

  const BudgetDetailPage({super.key, required this.budgetId});

  @override
  State<BudgetDetailPage> createState() => _BudgetDetailPageState();
}

class _BudgetDetailPageState extends State<BudgetDetailPage> {
  BudgetResponse? _budget;
  final NavigationService _navigationService = NavigationService();

  @override
  void initState() {
    super.initState();
    _loadBudget();
  }

  Future<void> _loadBudget() async {
    final provider = Provider.of<BudgetProvider>(context, listen: false);
    await provider.loadBudgets();
    setState(() {
      _budget = provider.getBudgetById(widget.budgetId);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_budget == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_budget!.name),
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
                      '${_budget!.progressPercentage.toStringAsFixed(1)}%',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: _getProgressColor(_budget!.progressPercentage),
                      ),
                    ),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: _budget!.progressPercentage / 100,
                      backgroundColor: AppColors.borderLight,
                      color: _getProgressColor(_budget!.progressPercentage),
                      minHeight: 8,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildBudgetInfo('Budget', CurrencyFormatter.format(_budget!.amount)),
                        _buildBudgetInfo('Spent', CurrencyFormatter.format(_budget!.spentAmount)),
                        _buildBudgetInfo('Remaining', CurrencyFormatter.format(_budget!.remainingAmount)),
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
                    _buildDetailRow('Name', _budget!.name),
                    if (_budget!.description != null)
                      _buildDetailRow('Description', _budget!.description!),
                    _buildDetailRow('Period', '${DateFormatter.formatDate(_budget!.startDate)} - ${DateFormatter.formatDate(_budget!.endDate)}'),
                    _buildDetailRow('Days Remaining', '${_budget!.daysRemaining} days'),
                    if (_budget!.categoryName != null)
                      _buildDetailRow('Category', _budget!.categoryName!),
                    _buildDetailRow('Alert Threshold', '${_budget!.alertThreshold}%'),
                    _buildDetailRow('Status', _budget!.isActive ? 'Active' : 'Inactive'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Budget Alerts
            if (_budget!.isNearLimit || _budget!.isOverBudget) ...[
              Card(
                color: _budget!.isOverBudget
                    ? AppColors.error.withOpacity(0.1)
                    : AppColors.warning.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        _budget!.isOverBudget ? Icons.error_outline : Icons.warning_amber_outlined,
                        color: _budget!.isOverBudget ? AppColors.error : AppColors.warning,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _budget!.isOverBudget
                              ? 'You have exceeded your budget by ${CurrencyFormatter.format((_budget!.spentAmount - _budget!.amount).abs())}'
                              : 'You are approaching your budget limit (${_budget!.progressPercentage.toStringAsFixed(1)}%)',
                          style: TextStyle(
                            color: _budget!.isOverBudget ? AppColors.error : AppColors.warning,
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
    _navigationService.pushNamed(Routes.editBudget, arguments: _budget!.id);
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
            onPressed: () async {
              final provider = Provider.of<BudgetProvider>(context, listen: false);
              final success = await provider.deleteBudget(_budget!.id);
              if (success && mounted) {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              }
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