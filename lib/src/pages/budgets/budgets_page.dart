import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/widgets/cards/budget_card.dart';
import 'package:fintrack/src/widgets/common/empty_state.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/asset_constants.dart';
import 'package:fintrack/src/providers/budget_provider.dart';
import 'package:fintrack/src/config/routes.dart';
import 'package:fintrack/src/services/navigation/navigation_service.dart';

class BudgetsPage extends StatefulWidget {
  const BudgetsPage({super.key});

  @override
  State<BudgetsPage> createState() => _BudgetsPageState();
}

class _BudgetsPageState extends State<BudgetsPage> {
  final NavigationService _navigationService = NavigationService();
  String _selectedView = 'Active';

  @override
  void initState() {
    super.initState();
    _loadBudgets();
  }

  Future<void> _loadBudgets() async {
    await Provider.of<BudgetProvider>(context, listen: false).loadBudgets();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<BudgetProvider>(
      builder: (context, provider, _) {
        final activeBudgets = provider.activeBudgets;
        final inactiveBudgets = provider.budgets.where((b) => !b.isActive).toList();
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
          body: provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : Column(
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
                  onAction: _selectedView == 'Active' ? _addBudget : null,
                  imageAsset: '',
                )
                    : RefreshIndicator(
                  onRefresh: _loadBudgets,
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: displayedBudgets.length,
                    itemBuilder: (context, index) {
                      final budget = displayedBudgets[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: BudgetCard(
                          budget: budget,
                          onTap: () => _viewBudgetDetails(budget.id),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: _addBudget,
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }

  void _addBudget() {
    _navigationService.pushNamed(Routes.addBudget);
  }

  void _viewBudgetDetails(int budgetId) {
    _navigationService.pushNamed(Routes.budgetDetail, arguments: budgetId);
  }
}