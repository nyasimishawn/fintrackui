import 'package:flutter/material.dart';
import 'package:fintrack/src/widgets/cards/budget_card.dart';
import 'package:fintrack/src/widgets/common/empty_state.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/asset_constants.dart';
import 'package:fintrack/src/models/budget/budget_response.dart';

class BudgetsPage extends StatefulWidget {
  const BudgetsPage({super.key});

  @override
  State<BudgetsPage> createState() => _BudgetsPageState();
}

class _BudgetsPageState extends State<BudgetsPage> {
  final List<BudgetResponse> _budgets = [
    BudgetResponse(
      id: 1,
      name: 'Groceries',
      amount: 600.00,
      spentAmount: 450.25,
      startDate: DateTime.now().subtract(const Duration(days: 15)),
      endDate: DateTime.now().add(const Duration(days: 15)),
      isActive: true,
      alertThreshold: 80,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      progressPercentage: 75.0,
      isOverBudget: false,
      userId: 1,
      categoryId: 1,
      categoryName: 'Food',
    ),
    BudgetResponse(
      id: 2,
      name: 'Entertainment',
      amount: 200.00,
      spentAmount: 180.50,
      startDate: DateTime.now().subtract(const Duration(days: 10)),
      endDate: DateTime.now().add(const Duration(days: 20)),
      isActive: true,
      alertThreshold: 80,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      progressPercentage: 90.0,
      isOverBudget: false,
      userId: 1,
      categoryId: 2,
      categoryName: 'Entertainment',
    ),
    BudgetResponse(
      id: 3,
      name: 'Overall Budget',
      amount: 1500.00,
      spentAmount: 1200.75,
      startDate: DateTime.now().subtract(const Duration(days: 15)),
      endDate: DateTime.now().add(const Duration(days: 15)),
      isActive: true,
      alertThreshold: 80,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      progressPercentage: 80.0,
      isOverBudget: false,
      userId: 1,
    ),
  ];

  String _selectedView = 'Active';

  @override
  Widget build(BuildContext context) {
    final activeBudgets = _budgets.where((budget) => budget.isActive).toList();
    final inactiveBudgets = _budgets.where((budget) => !budget.isActive).toList();

    final displayedBudgets = _selectedView == 'Active' ? activeBudgets : inactiveBudgets;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Budgets'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addBudget,
          ),
        ],
      ),
      body: Column(
        children: [
          // View Toggle
          Padding(
            padding: const EdgeInsets.all(16),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment<String>(
                  value: 'Active',
                  label: Text('Active'),
                ),
                ButtonSegment<String>(
                  value: 'Inactive',
                  label: Text('Inactive'),
                ),
              ],
              selected: {_selectedView},
              onSelectionChanged: (Set<String> newSelection) {
                setState(() {
                  _selectedView = newSelection.first;
                });
              },
            ),
          ),

          // Budgets List
          Expanded(
            child: displayedBudgets.isEmpty
                ? EmptyState(
              icon: AssetConstants.emptyBudgets,
              title: _selectedView == 'Active' ? 'No Active Budgets' : 'No Inactive Budgets',
              message: _selectedView == 'Active'
                  ? 'Create a budget to start tracking your spending'
                  : 'No inactive budgets found',
              actionText: _selectedView == 'Active' ? 'Create Budget' : null,
              onAction: _selectedView == 'Active' ? _addBudget : null, imageAsset: '',
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: displayedBudgets.length,
              itemBuilder: (context, index) {
                final budget = displayedBudgets[index];
                return BudgetCard(
                  budget: budget,
                  onTap: () => _viewBudgetDetails(budget),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addBudget,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _addBudget() {
    // Navigate to add budget page
  }

  void _viewBudgetDetails(BudgetResponse budget) {
    // Navigate to budget details page
  }
}