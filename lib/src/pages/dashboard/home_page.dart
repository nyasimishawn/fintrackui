import 'package:flutter/material.dart';
import 'package:fintrack/src/widgets/cards/summary_card.dart';
import 'package:fintrack/src/widgets/cards/transaction_card.dart';
import 'package:fintrack/src/widgets/cards/budget_card.dart';
import 'package:fintrack/src/widgets/cards/goal_card.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';
import 'package:fintrack/src/utils/enums/goal_status.dart';
import 'package:fintrack/src/models/transaction/transaction_response.dart';
import 'package:fintrack/src/models/budget/budget_response.dart';
import 'package:fintrack/src/models/goal/goal_response.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double _totalBalance = 12560.75;
  double _monthlyIncome = 4500.00;
  double _monthlyExpense = 3200.50;
  double _savingsRate = 28.9;

  final List<Map<String, dynamic>> _recentTransactions = [
    {
      'id': 1,
      'description': 'Grocery Shopping',
      'amount': 156.75,
      'type': 'expense',
      'transactionDate': '2024-01-15T10:30:00Z',
      'accountId': 1,
      'accountName': 'Main Account',
      'categoryId': 1,
      'categoryName': 'Food',
      'userId': 1,
      'createdAt': '2024-01-15T10:30:00Z',
      'updatedAt': '2024-01-15T10:30:00Z',
    },
    {
      'id': 2,
      'description': 'Salary Deposit',
      'amount': 4500.00,
      'type': 'income',
      'transactionDate': '2024-01-10T09:00:00Z',
      'accountId': 1,
      'accountName': 'Main Account',
      'categoryId': 2,
      'categoryName': 'Salary',
      'userId': 1,
      'createdAt': '2024-01-10T09:00:00Z',
      'updatedAt': '2024-01-10T09:00:00Z',
    },
    {
      'id': 3,
      'description': 'Electricity Bill',
      'amount': 120.30,
      'type': 'expense',
      'transactionDate': '2024-01-08T14:20:00Z',
      'accountId': 1,
      'accountName': 'Main Account',
      'categoryId': 3,
      'categoryName': 'Utilities',
      'userId': 1,
      'createdAt': '2024-01-08T14:20:00Z',
      'updatedAt': '2024-01-08T14:20:00Z',
    },
  ];

  final List<Map<String, dynamic>> _activeBudgets = [
    {
      'id': 1,
      'name': 'Groceries',
      'description': 'Monthly grocery budget',
      'amount': 600.00,
      'spentAmount': 450.25,
      'startDate': '2024-01-01T00:00:00Z',
      'endDate': '2024-01-31T23:59:59Z',
      'isActive': true,
      'alertThreshold': 80,
      'progressPercentage': 75.0,
      'isOverBudget': false,
      'userId': 1,
      'categoryId': 1,
      'categoryName': 'Food',
      'createdAt': '2024-01-01T00:00:00Z',
      'updatedAt': '2024-01-15T00:00:00Z',
    },
    {
      'id': 2,
      'name': 'Entertainment',
      'description': 'Entertainment and leisure budget',
      'amount': 200.00,
      'spentAmount': 180.50,
      'startDate': '2024-01-01T00:00:00Z',
      'endDate': '2024-01-31T23:59:59Z',
      'isActive': true,
      'alertThreshold': 80,
      'progressPercentage': 90.0,
      'isOverBudget': false,
      'userId': 1,
      'categoryId': 2,
      'categoryName': 'Entertainment',
      'createdAt': '2024-01-01T00:00:00Z',
      'updatedAt': '2024-01-15T00:00:00Z',
    },
  ];

  final List<Map<String, dynamic>> _activeGoals = [
    {
      'id': 1,
      'name': 'New Laptop',
      'targetAmount': 1200.00,
      'currentAmount': 800.00,
      'targetDate': '2024-04-15T00:00:00Z',
      'description': 'Save for a new laptop',
      'status': 'inProgress',
      'isCompleted': false,
      'progressPercentage': 66.7,
      'daysRemaining': 90,
      'userId': 1,
      'savingsAccountId': 1,
      'savingsAccountName': 'Savings Account',
      'createdAt': '2024-01-01T00:00:00Z',
      'updatedAt': '2024-01-15T00:00:00Z',
    },
    {
      'id': 2,
      'name': 'Vacation Fund',
      'targetAmount': 3000.00,
      'currentAmount': 1500.00,
      'targetDate': '2024-06-01T00:00:00Z',
      'description': 'Summer vacation savings',
      'status': 'inProgress',
      'isCompleted': false,
      'progressPercentage': 50.0,
      'daysRemaining': 150,
      'userId': 1,
      'savingsAccountId': 1,
      'savingsAccountName': 'Savings Account',
      'createdAt': '2024-01-01T00:00:00Z',
      'updatedAt': '2024-01-15T00:00:00Z',
    },
  ];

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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Financial Summary Cards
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
                  title: 'Total Balance',
                  value: '\$$_totalBalance',
                  valueColor: AppColors.primary,
                  icon: Icons.account_balance_wallet_outlined,
                  isHighlighted: true,
                ),
                SummaryCard(
                  title: 'Monthly Income',
                  value: '\$$_monthlyIncome',
                  valueColor: AppColors.income,
                  icon: Icons.trending_up_outlined,
                ),
                SummaryCard(
                  title: 'Monthly Expense',
                  value: '\$$_monthlyExpense',
                  valueColor: AppColors.expense,
                  icon: Icons.trending_down_outlined,
                ),
                SummaryCard(
                  title: 'Savings Rate',
                  value: '$_savingsRate%',
                  valueColor: AppColors.savings,
                  icon: Icons.savings_outlined,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Recent Transactions
            _buildSectionHeader('Recent Transactions', () {}),
            const SizedBox(height: 12),
            ..._recentTransactions.map((transaction) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: TransactionCard(
                transaction: _createTransactionResponseFromMap(transaction),
                onTap: () {},
              ),
            )).toList(),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: const Text('View All Transactions'),
              ),
            ),
            const SizedBox(height: 24),

            // Active Budgets
            _buildSectionHeader('Active Budgets', () {}),
            const SizedBox(height: 12),
            ..._activeBudgets.map((budget) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: BudgetCard(
                budget: _createBudgetResponseFromMap(budget),
                onTap: () {},
              ),
            )).toList(),
            const SizedBox(height: 24),

            // Active Goals
            _buildSectionHeader('Savings Goals', () {}),
            const SizedBox(height: 12),
            ..._activeGoals.map((goal) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GoalCard(
                goal: _createGoalResponseFromMap(goal),
                onTap: () {},
              ),
            )).toList(),
          ],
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

  // Helper method to create TransactionResponse from map
  TransactionResponse _createTransactionResponseFromMap(Map<String, dynamic> map) {
    return TransactionResponse(
      id: map['id'],
      description: map['description'],
      amount: map['amount'].toDouble(),
      type: _parseTransactionType(map['type']),
      transactionDate: DateTime.parse(map['transactionDate']),
      accountId: map['accountId'],
      accountName: map['accountName'],
      categoryId: map['categoryId'],
      categoryName: map['categoryName'],
      userId: map['userId'],
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
      // Optional fields
      notes: map['notes'],
      attachmentUrl: map['attachmentUrl'],
      toAccountId: map['toAccountId'],
      toAccountName: map['toAccountName'],
    );
  }

  // Helper method to create BudgetResponse from map
  BudgetResponse _createBudgetResponseFromMap(Map<String, dynamic> map) {
    return BudgetResponse(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      amount: map['amount'].toDouble(),
      spentAmount: map['spentAmount'].toDouble(),
      startDate: DateTime.parse(map['startDate']),
      endDate: DateTime.parse(map['endDate']),
      isActive: map['isActive'],
      alertThreshold: map['alertThreshold'],
      progressPercentage: map['progressPercentage'].toDouble(),
      isOverBudget: map['isOverBudget'],
      userId: map['userId'],
      categoryId: map['categoryId'],
      categoryName: map['categoryName'],
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  // Helper method to create GoalResponse from map
  GoalResponse _createGoalResponseFromMap(Map<String, dynamic> map) {
    return GoalResponse(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      targetAmount: map['targetAmount'].toDouble(),
      currentAmount: map['currentAmount'].toDouble(),
      targetDate: DateTime.parse(map['targetDate']),
      status: _parseGoalStatus(map['status']),
      isCompleted: map['isCompleted'],
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
      progressPercentage: map['progressPercentage'].toDouble(),
      daysRemaining: map['daysRemaining'],
      userId: map['userId'],
      savingsAccountId: map['savingsAccountId'],
      savingsAccountName: map['savingsAccountName'],
    );
  }

  TransactionType _parseTransactionType(String type) {
    switch (type.toLowerCase()) {
      case 'income':
        return TransactionType.income;
      case 'expense':
        return TransactionType.expense;
      case 'transfer':
        return TransactionType.transfer;
      default:
        return TransactionType.expense;
    }
  }

  GoalStatus _parseGoalStatus(String status) {
    switch (status.toLowerCase()) {
      case 'inprogress':
        return GoalStatus.inProgress;
      case 'completed':
        return GoalStatus.completed;
      case 'cancelled':
        return GoalStatus.cancelled;
      case 'onhold':
        return GoalStatus.cancelled;
      default:
        return GoalStatus.inProgress;
    }
  }
}