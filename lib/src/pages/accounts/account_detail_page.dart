import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/models/account/account_response.dart';
import 'package:fintrack/src/models/transaction/transaction_response.dart';
import 'package:fintrack/src/widgets/cards/transaction_card.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/providers/account_provider.dart';
import 'package:fintrack/src/providers/transaction_provider.dart';
import 'package:fintrack/src/config/routes.dart';
import 'package:fintrack/src/services/navigation/navigation_service.dart';

class AccountDetailPage extends StatefulWidget {
  final int accountId;

  const AccountDetailPage({super.key, required this.accountId});

  @override
  State<AccountDetailPage> createState() => _AccountDetailPageState();
}

class _AccountDetailPageState extends State<AccountDetailPage> {
  AccountResponse? _account;
  List<TransactionResponse> _transactions = [];
  final NavigationService _navigationService = NavigationService();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final accountProvider = Provider.of<AccountProvider>(context, listen: false);
    final transactionProvider = Provider.of<TransactionProvider>(context, listen: false);

    await accountProvider.loadAccounts();
    await transactionProvider.loadAccountTransactions(widget.accountId);

    setState(() {
      _account = accountProvider.getAccountById(widget.accountId);
      _transactions = transactionProvider.transactions;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_account == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_account!.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: _editAccount,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Account Summary Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Current Balance',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '\$${_account!.balance.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: _getBalanceColor(_account!.balance),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildAccountInfo('Initial Balance', '\$${_account!.initialBalance.toStringAsFixed(2)}'),
                        _buildAccountInfo('Account Type', _account!.type.displayName),
                        _buildAccountInfo('Currency', _account!.currency),
                      ],
                    ),
                    if (_account!.description != null) ...[
                      const SizedBox(height: 16),
                      Text(
                        _account!.description!,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                          fontStyle: FontStyle.italic,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Recent Transactions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Transactions',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextButton(
                  onPressed: _viewAllTransactions,
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ..._transactions.take(5).map((transaction) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: TransactionCard(
                transaction: transaction,
                onTap: () => _viewTransactionDetails(transaction.id),
                showAccount: false,
              ),
            ))
          ],
        ),
      ),
    );
  }

  Widget _buildAccountInfo(String label, String value) {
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

  Color _getBalanceColor(double balance) {
    if (balance > 0) return AppColors.income;
    if (balance < 0) return AppColors.expense;
    return AppColors.textSecondary;
  }

  void _editAccount() {
    _navigationService.pushNamed(Routes.editAccount, arguments: _account!.id);
  }

  void _viewAllTransactions() {
    _navigationService.pushNamed(Routes.transactions, arguments: {'accountId': _account!.id});
  }

  void _viewTransactionDetails(int transactionId) {
    _navigationService.pushNamed(Routes.transactionDetail, arguments: transactionId);
  }
}