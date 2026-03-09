import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/widgets/cards/account_card.dart';
import 'package:fintrack/src/widgets/common/empty_state.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/asset_constants.dart';
import 'package:fintrack/src/providers/account_provider.dart';
import 'package:fintrack/src/config/routes.dart';
import 'package:fintrack/src/services/navigation/navigation_service.dart';

class AccountsPage extends StatefulWidget {
  const AccountsPage({super.key});

  @override
  State<AccountsPage> createState() => _AccountsPageState();
}

class _AccountsPageState extends State<AccountsPage> {
  final NavigationService _navigationService = NavigationService();

  @override
  void initState() {
    super.initState();
    _loadAccounts();
  }

  Future<void> _loadAccounts() async {
    await Provider.of<AccountProvider>(context, listen: false).loadAccounts();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AccountProvider>(
      builder: (context, provider, _) {
        final accounts = provider.accounts;
        final totalBalance = provider.totalBalance;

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
          body: provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : accounts.isEmpty
              ? EmptyState(
            icon: AssetConstants.emptyAccounts,
            title: 'No Accounts Yet',
            message: 'Start by adding your first account to track your finances',
            actionText: 'Add Account',
            onAction: _addAccount,
            imageAsset: '',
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
                        '\$${totalBalance.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _loadAccounts,
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: accounts.length,
                    itemBuilder: (context, index) {
                      final account = accounts[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: AccountCard(
                          account: account,
                          onTap: () => _viewAccountDetails(account.id),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: _addAccount,
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }

  void _addAccount() {
    _navigationService.pushNamed(Routes.addAccount);
  }

  void _viewAccountDetails(int accountId) {
    _navigationService.pushNamed(Routes.accountDetail, arguments: accountId);
  }
}