import 'package:flutter/material.dart';
import 'package:fintrack/src/widgets/cards/account_card.dart';
import 'package:fintrack/src/widgets/common/empty_state.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/asset_constants.dart';
import 'package:fintrack/src/models/account/account.dart';
import 'package:fintrack/src/models/account/account_response.dart';
import 'package:fintrack/src/utils/enums/account_type.dart';


class AccountsPage extends StatefulWidget {
  const AccountsPage({super.key});

  @override
  State<AccountsPage> createState() => _AccountsPageState();
}

class _AccountsPageState extends State<AccountsPage> {
  final List<AccountResponse> _accounts = [
    AccountResponse(
      id: 1,
      name: 'Main Checking',
      type: AccountType.bank,
      balance: 8560.75,
      initialBalance: 8000.00,
      currency: 'USD',
      createdAt: DateTime.now().subtract(const Duration(days: 365)),
      updatedAt: DateTime.now(),
      userId: 1,
    ),
    AccountResponse(
      id: 2,
      name: 'Savings Account',
      type: AccountType.savings,
      balance: 4000.00,
      initialBalance: 3500.00,
      currency: 'USD',
      createdAt: DateTime.now().subtract(const Duration(days: 180)),
      updatedAt: DateTime.now(),
      userId: 1,
    ),
    AccountResponse(
      id: 3,
      name: 'Cash Wallet',
      type: AccountType.cash,
      balance: 250.50,
      initialBalance: 200.00,
      currency: 'USD',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
      userId: 1,
    ),
  ];

  double get _totalBalance {
    return _accounts.fold(0, (sum, account) => sum + account.balance);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accounts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addAccount,
          ),
        ],
      ),
      body: _accounts.isEmpty
          ? EmptyState(
        icon: AssetConstants.emptyAccounts,
        title: 'No Accounts Yet',
        message: 'Start by adding your first account to track your finances',
        actionText: 'Add Account',
        onAction: _addAccount, imageAsset: '',
      )
          : Column(
        children: [
          // Total Balance Card
          Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    'Total Balance',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '\$$_totalBalance',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildBalanceInfo('Accounts', _accounts.length.toString()),
                      _buildBalanceInfo('Income', '\$4,500'),
                      _buildBalanceInfo('Expense', '\$3,200'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _accounts.length,
              itemBuilder: (context, index) {
                final account = _accounts[index];
                return AccountCard(
                  account: account,
                  onTap: () => _viewAccountDetails(account),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addAccount,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBalanceInfo(String label, String value) {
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
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  void _addAccount() {
    // Navigate to add account page
  }

  void _viewAccountDetails(AccountResponse account) {
    // Navigate to account details page
  }
}