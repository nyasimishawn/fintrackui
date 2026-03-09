import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/widgets/cards/transaction_card.dart';
import 'package:fintrack/src/widgets/common/empty_state.dart';
import 'package:fintrack/src/widgets/custom/search_bar.dart';
import 'package:fintrack/src/widgets/custom/filter_chip.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/asset_constants.dart';
import 'package:fintrack/src/pages/transactions/TransactionViewModel.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';
import 'package:fintrack/src/config/routes.dart';
import 'package:fintrack/src/services/navigation/navigation_service.dart';

class TransactionsPage extends StatefulWidget {
  const TransactionsPage({super.key});

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  final NavigationService _navigationService = NavigationService();
  final TextEditingController _searchController = TextEditingController();
  List<TransactionType> _selectedTypes = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadTransactions();

    // Add listener to search controller
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
      _applyFilters();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadTransactions() async {
    await context.read<TransactionViewModel>().loadTransactions();
  }

  void _applyFilters() {
    context.read<TransactionViewModel>().filterTransactions(
      searchQuery: _searchQuery,
      types: _selectedTypes.isEmpty ? null : _selectedTypes,
    );
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _selectedTypes.clear();
      _searchQuery = '';
    });
    context.read<TransactionViewModel>().clearFilters();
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
      body: Consumer<TransactionViewModel>(
        builder: (context, vm, _) {
          return Column(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.all(16),
                child: SearchBarWithFilters(
                  hintText: 'Search transactions...',
                  onSearch: (query) {
                    setState(() {
                      _searchQuery = query;
                    });
                    _applyFilters();
                  },
                  onFilter: _showFilterDialog,
                  hasActiveFilters: _selectedTypes.isNotEmpty || _searchQuery.isNotEmpty,
                  // If your SearchBarWithFilters doesn't have controller, use onSearch callback instead
                ),
              ),

              // Active Filters Display
              if (_selectedTypes.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _selectedTypes.length,
                      itemBuilder: (context, index) {
                        final type = _selectedTypes[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(type.displayName),
                            selected: true,
                            onSelected: (_) {
                              setState(() {
                                _selectedTypes.removeAt(index);
                                _applyFilters();
                              });
                            },
                            backgroundColor: AppColors.surfaceVariant,
                            selectedColor: _getTypeColor(type).withOpacity(0.2),
                            checkmarkColor: _getTypeColor(type),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],

              // Transactions List
              Expanded(
                child: vm.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : vm.transactions.isEmpty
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
                  itemCount: vm.transactions.length,
                  itemBuilder: (context, index) {
                    final transaction = vm.transactions[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: TransactionCard(
                        transaction: transaction,
                        onTap: () => _viewTransactionDetails(transaction.id),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTransaction,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      'Filter Transactions',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Transaction Type',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: TransactionType.values.map((type) {
                      final isSelected = _selectedTypes.contains(type);
                      return FilterChip(
                        label: Text(type.displayName),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              _selectedTypes.add(type);
                            } else {
                              _selectedTypes.remove(type);
                            }
                          });
                        },
                        backgroundColor: AppColors.surfaceVariant,
                        selectedColor: _getTypeColor(type).withOpacity(0.2),
                        checkmarkColor: _getTypeColor(type),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            setState(() {
                              _selectedTypes.clear();
                            });
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            side: const BorderSide(color: AppColors.border),
                          ),
                          child: const Text('Clear All'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            _applyFilters();
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text('Apply'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Color _getTypeColor(TransactionType type) {
    switch (type) {
      case TransactionType.income:
        return AppColors.income;
      case TransactionType.expense:
        return AppColors.expense;
      case TransactionType.transfer:
        return AppColors.transfer;
    }
  }

  void _addTransaction() {
    _navigationService.pushNamed(Routes.addTransaction);
  }

  void _viewTransactionDetails(int id) {
    _navigationService.pushNamed(RoutePaths.transactionDetailPath(id));
  }
}