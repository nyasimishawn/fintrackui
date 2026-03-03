import 'package:flutter/material.dart';
import 'package:fintrack/src/widgets/cards/summary_card.dart';
import 'package:fintrack/src/widgets/charts/pie_chart.dart';
import 'package:fintrack/src/constants/color_constants.dart';

class OverviewPage extends StatefulWidget {
  const OverviewPage({super.key});

  @override
  State<OverviewPage> createState() => _OverviewPageState();
}

class _OverviewPageState extends State<OverviewPage> {
  String _selectedPeriod = 'This Month';

  final List<String> _periods = [
    'This Week',
    'This Month',
    'This Year',
    'All Time',
  ];

  final Map<String, double> _expenseData = {
    'Food': 450.25,
    'Transport': 120.50,
    'Entertainment': 180.75,
    'Utilities': 200.30,
    'Shopping': 320.00,
    'Other': 150.20,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Financial Overview'),
        actions: [
          DropdownButton<String>(
            value: _selectedPeriod,
            items: _periods.map((period) {
              return DropdownMenuItem(
                value: period,
                child: Text(period),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedPeriod = value!;
              });
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Summary Cards
            GridView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.2,
              ),
              children: [
                SummaryCard(
                  title: 'Total Income',
                  value: '\$4,500.00',
                  valueColor: AppColors.income,
                  icon: Icons.trending_up_outlined,
                ),
                SummaryCard(
                  title: 'Total Expense',
                  value: '\$3,200.50',
                  valueColor: AppColors.expense,
                  icon: Icons.trending_down_outlined,
                ),
                SummaryCard(
                  title: 'Net Savings',
                  value: '\$1,299.50',
                  valueColor: AppColors.savings,
                  icon: Icons.savings_outlined,
                ),
                SummaryCard(
                  title: 'Savings Rate',
                  value: '28.9%',
                  valueColor: AppColors.primary,
                  icon: Icons.percent_outlined,
                ),
              ],
            ),
            const SizedBox(height: 24),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Expense Breakdown',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),

                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Budget Progress
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Budget Progress',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildBudgetProgress('Groceries', 600.00, 450.25, 75.0),
                    _buildBudgetProgress('Entertainment', 200.00, 180.50, 90.0),
                    _buildBudgetProgress('Transport', 150.00, 120.50, 80.3),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBudgetProgress(String name, double budget, double spent, double progress) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              Text(
                '\$$spent / \$$budget',
                style: TextStyle(
                  color: progress >= 100 ? AppColors.error : AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: progress / 100,
            backgroundColor: AppColors.borderLight,
            color: progress >= 100
                ? AppColors.error
                : progress >= 80
                ? AppColors.warning
                : AppColors.primary,
          ),
          const SizedBox(height: 4),
          Text(
            '${progress.toStringAsFixed(1)}%',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}