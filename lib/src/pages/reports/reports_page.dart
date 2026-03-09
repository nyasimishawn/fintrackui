import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildReportCard(
            'Monthly Summary',
            'Overview of your income and expenses',
            Icons.calendar_month,
                () {
              // Navigate to monthly summary
            },
          ),
          _buildReportCard(
            'Category Breakdown',
            'See where your money goes',
            Icons.pie_chart,
                () {
              // Navigate to category breakdown
            },
          ),
          _buildReportCard(
            'Income vs Expenses',
            'Compare your earnings and spending',
            Icons.compare_arrows,
                () {
              // Navigate to income vs expense
            },
          ),
          _buildReportCard(
            'Budget Progress',
            'Track your budget performance',
            Icons.trending_up,
                () {
              // Navigate to budget progress
            },
          ),
          _buildReportCard(
            'Goal Progress',
            'Monitor your savings goals',
            Icons.flag,
                () {
              // Navigate to goal progress
            },
          ),
          _buildReportCard(
            'Account Balances',
            'View all account balances',
            Icons.account_balance_wallet,
                () {
              // Navigate to account balances
            },
          ),
        ],
      ),
    );
  }

  Widget _buildReportCard(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}