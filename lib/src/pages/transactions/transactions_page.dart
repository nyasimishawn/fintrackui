import 'package:flutter/material.dart';
import 'package:fintrack/src/widgets/cards/transaction_card.dart';
import 'package:fintrack/src/widgets/common/empty_state.dart';
import 'package:fintrack/src/widgets/custom/search_bar.dart';
import 'package:fintrack/src/widgets/custom/filter_chip.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/asset_constants.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';
import 'package:fintrack/src/models/transaction/transaction_response.dart';

class TransactionsPage extends StatefulWidget {
  const TransactionsPage({super.key});

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  final List<TransactionResponse> _transactions = [
    TransactionResponse(
      id: 1,
      description: 'Grocery Shopping',
      amount: 156.75,
      type: TransactionType.expense,
      transactionDate: DateTime.now().subtract(const Duration(days: 1)),
      accountId: 1,
      accountName: 'Main Account',
      categoryId: 1,
      categoryName: 'Food',
      userId: 1,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    TransactionResponse(
      id: 2,
      description: 'Salary Deposit',
      amount: 4500.00,
      type: TransactionType.income,
      transactionDate: DateTime.now().subtract(const Duration(days: 5)),
      accountId: 1,
      accountName: 'Main Account',
      categoryId: 2,
      categoryName: 'Salary',
      userId: 1,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      updatedAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    TransactionResponse(
      id: 3,
      description: 'Electricity Bill',
      amount: 120.30,
      type: TransactionType.expense,
      transactionDate: DateTime.now().subtract(const Duration(days: 8)),
      accountId: 1,
      accountName: 'Main Account',
      categoryId: 3,
      categoryName: 'Utilities',
      userId: 1,
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
      updatedAt: DateTime.now().subtract(const Duration(days: 8)),
    ),
    TransactionResponse(
      id: 4,
      description: 'Freelance Work',
      amount: 800.00,
      type: TransactionType.income,
      transactionDate: DateTime.now().subtract(const Duration(days: 10)),
      accountId: 1,
      accountName: 'Main Account',
      categoryId: 4,
      categoryName: 'Freelance',
      userId: 1,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      updatedAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
  ];

  final List<TransactionResponse> _filteredTransactions = [];
  String _searchQuery = '';
  final List<String> _selectedTypes = [];
  final List<String> _selectedCategories = [];

  @override
  void initState() {
    super.initState();
    _filteredTransactions.addAll(_transactions);
  }

  void _filterTransactions() {
    setState(() {
      _filteredTransactions.clear();
      _filteredTransactions.addAll(_transactions.where((transaction) {
        final matchesSearch = transaction.description.toLowerCase().contains(_searchQuery.toLowerCase());
        final matchesType = _selectedTypes.isEmpty || _selectedTypes.contains(transaction.type.name);
        return matchesSearch && matchesType;
      }));
    });
  }

  void _onSearch(String query) {
    setState(() {
      _searchQuery = query;
    });
    _filterTransactions();
  }

  void _onTypeFilterChanged(List<String> selectedTypes) {
    setState(() {
      _selectedTypes.clear();
      _selectedTypes.addAll(selectedTypes);
    });
    _filterTransactions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addTransaction,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchBarWithFilters(
              hintText: 'Search transactions...',
              onSearch: _onSearch,
              onFilter: _showFilterDialog,
              hasActiveFilters: _selectedTypes.isNotEmpty || _selectedCategories.isNotEmpty,
            ),
          ),
          if (_selectedTypes.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    FilterChipGroup(
                      options: const [
                        FilterChipOption(value: 'income', label: 'Income'),
                        FilterChipOption(value: 'expense', label: 'Expense'),
                        FilterChipOption(value: 'transfer', label: 'Transfer'),
                      ],
                      selectedValues: _selectedTypes,
                      onSelectionChanged: _onTypeFilterChanged,
                      multiSelect: true,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
          Expanded(
            child: _filteredTransactions.isEmpty
                ? EmptyState(
              icon: AssetConstants.emptyTransactions,
              title: 'No Transactions Found',
              message: _searchQuery.isNotEmpty || _selectedTypes.isNotEmpty
                  ? 'Try changing your search or filters'
                  : 'Start by adding your first transaction',
              actionText: _searchQuery.isNotEmpty || _selectedTypes.isNotEmpty
                  ? 'Clear Filters'
                  : 'Add Transaction',
              onAction: _searchQuery.isNotEmpty || _selectedTypes.isNotEmpty
                  ? _clearFilters
                  : _addTransaction,
              imageAsset: '',
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filteredTransactions.length,
              itemBuilder: (context, index) {
                final transaction = _filteredTransactions[index];
                return TransactionCard(
                  transaction: transaction,
                  onTap: () => _viewTransactionDetails(transaction),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTransaction,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Transactions'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: [
              const Text('Transaction Type'),
              FilterChipGroup(
                options: const [
                  FilterChipOption(value: 'income', label: 'Income'),
                  FilterChipOption(value: 'expense', label: 'Expense'),
                  FilterChipOption(value: 'transfer', label: 'Transfer'),
                ],
                selectedValues: _selectedTypes,
                onSelectionChanged: _onTypeFilterChanged,
                multiSelect: true,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _clearFilters() {
    setState(() {
      _searchQuery = '';
      _selectedTypes.clear();
      _selectedCategories.clear();
      _filteredTransactions.clear();
      _filteredTransactions.addAll(_transactions);
    });
  }

  void _addTransaction() {
  }

  void _viewTransactionDetails(TransactionResponse transaction) {
  }
}