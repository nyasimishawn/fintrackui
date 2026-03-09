import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/pages/auth/AuthViewModel.dart';
import 'package:fintrack/src/pages/budgets/BudgetViewModel.dart';
import 'package:fintrack/src/pages/categories/CategoryViewModel.dart';
import 'package:fintrack/src/pages/goals/GoalViewModel.dart';
import 'package:fintrack/src/pages/accounts/AccountViewModel.dart';
import 'package:fintrack/src/pages/transactions/TransactionViewModel.dart';
import 'package:fintrack/src/widgets/cards/summary_card.dart';
import 'package:fintrack/src/widgets/cards/transaction_card.dart';
import 'package:fintrack/src/widgets/cards/budget_card.dart';
import 'package:fintrack/src/widgets/cards/goal_card.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/config/routes.dart';
import 'package:fintrack/src/services/navigation/navigation_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final NavigationService _navigationService = NavigationService();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await Future.wait([
      context.read<AccountViewModel>().loadAccounts(),
      context.read<TransactionViewModel>().loadTransactions(),
      context.read<BudgetViewModel>().loadBudgets(),
      context.read<GoalViewModel>().loadGoals(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome Back!',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            Text(
              'Your Financial Overview',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadData,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Financial Summary Cards
              Consumer2<AccountViewModel, TransactionViewModel>(
                builder: (context, accountVM, transactionVM, _) {
                  if (accountVM.isLoading && transactionVM.isLoading) {
                    return _buildSummaryLoading();
                  }
                  return _buildSummaryCards(accountVM, transactionVM);
                },
              ),
              const SizedBox(height: 24),

              // Recent Transactions
              _buildSectionHeader('Recent Transactions', () {
                _navigationService.pushNamed(Routes.transactions);
              }),
              const SizedBox(height: 12),
              Consumer<TransactionViewModel>(
                builder: (context, vm, _) {
                  if (vm.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final recentTransactions = vm.getRecentTransactions(3);

                  if (recentTransactions.isEmpty) {
                    return _buildEmptyState('No transactions yet');
                  }

                  return Column(
                    children: recentTransactions.map((transaction) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: TransactionCard(
                        transaction: transaction,
                        onTap: () {
                          _navigationService.pushNamed(
                            RoutePaths.transactionDetailPath(transaction.id),
                          );
                        },
                      ),
                    )).toList(),
                  );
                },
              ),
              const SizedBox(height: 24),

              // Active Budgets
              _buildSectionHeader('Active Budgets', () {
                _navigationService.pushNamed(Routes.budgets);
              }),
              const SizedBox(height: 12),
              Consumer<BudgetViewModel>(
                builder: (context, vm, _) {
                  if (vm.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (vm.activeBudgets.isEmpty) {
                    return _buildEmptyState('No active budgets');
                  }

                  return Column(
                    children: vm.activeBudgets.take(2).map((budget) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: BudgetCard(
                        budget: budget,
                        onTap: () {
                          _navigationService.pushNamed(
                            RoutePaths.budgetDetailPath(budget.id),
                          );
                        },
                      ),
                    )).toList(),
                  );
                },
              ),
              const SizedBox(height: 24),

              // Savings Goals
              _buildSectionHeader('Savings Goals', () {
                _navigationService.pushNamed(Routes.goals);
              }),
              const SizedBox(height: 12),
              Consumer<GoalViewModel>(
                builder: (context, vm, _) {
                  if (vm.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (vm.activeGoals.isEmpty) {
                    return _buildEmptyState('No active goals');
                  }

                  return Column(
                    children: vm.activeGoals.take(2).map((goal) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: GoalCard(
                        goal: goal,
                        onTap: () {
                          _navigationService.pushNamed(
                            RoutePaths.goalDetailPath(goal.id),
                          );
                        },
                      ),
                    )).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCards(AccountViewModel accountVM, TransactionViewModel transactionVM) {
    final totalBalance = accountVM.totalBalance;
    final monthlyIncome = transactionVM.totalIncome;
    final monthlyExpense = transactionVM.totalExpense;
    final savingsRate = monthlyIncome > 0
        ? ((monthlyIncome - monthlyExpense) / monthlyIncome * 100).toStringAsFixed(1)
        : '0.0';

    return GridView(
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
          title: 'Total Balance',
          value: '\$${_formatAmount(totalBalance)}',
          valueColor: AppColors.primary,
          icon: Icons.account_balance_wallet_outlined,
          isHighlighted: true,
        ),
        SummaryCard(
          title: 'Monthly Income',
          value: '\$${_formatAmount(monthlyIncome)}',
          valueColor: AppColors.income,
          icon: Icons.trending_up_outlined,
        ),
        SummaryCard(
          title: 'Monthly Expense',
          value: '\$${_formatAmount(monthlyExpense)}',
          valueColor: AppColors.expense,
          icon: Icons.trending_down_outlined,
        ),
        SummaryCard(
          title: 'Savings Rate',
          value: '$savingsRate%',
          valueColor: AppColors.savings,
          icon: Icons.savings_outlined,
        ),
      ],
    );
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(2);
  }

  Widget _buildSummaryLoading() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          message,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.textTertiary,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onViewAll) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        TextButton(
          onPressed: onViewAll,
          child: const Text('View All'),
        ),
      ],
    );
  }
}