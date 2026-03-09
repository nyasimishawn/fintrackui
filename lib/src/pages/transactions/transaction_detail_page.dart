import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/models/transaction/transaction_response.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/utils/formatters/currency_formatter.dart';
import 'package:fintrack/src/utils/formatters/date_formatter.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';
import 'package:fintrack/src/providers/transaction_provider.dart';
import 'package:fintrack/src/config/routes.dart';
import 'package:fintrack/src/services/navigation/navigation_service.dart';

class TransactionDetailPage extends StatefulWidget {
  final int transactionId; // Change to accept ID instead of transaction object

  const TransactionDetailPage({super.key, required this.transactionId});

  @override
  State<TransactionDetailPage> createState() => _TransactionDetailPageState();
}

class _TransactionDetailPageState extends State<TransactionDetailPage> {
  TransactionResponse? _transaction;
  final NavigationService _navigationService = NavigationService();

  @override
  void initState() {
    super.initState();
    _loadTransaction();
  }

  Future<void> _loadTransaction() async {
    final provider = Provider.of<TransactionProvider>(context, listen: false);
    await provider.loadTransactions();
    setState(() {
      _transaction = provider.getTransactionById(widget.transactionId);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_transaction == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: _editTransaction,
          ),
          IconButton(
            icon: const Icon(Icons.delete_outlined),
            onPressed: _deleteTransaction,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Transaction Amount Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Amount',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _formatAmountForDisplay(_transaction!.amount, _transaction!.type),
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: _getAmountColor(_transaction!.type),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getTypeColor(_transaction!.type).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _transaction!.type.displayName,
                        style: TextStyle(
                          color: _getTypeColor(_transaction!.type),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Transaction Details
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Transaction Details',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildDetailRow('Description', _transaction!.description),
                    _buildDetailRow('Date', DateFormatter.formatDate(_transaction!.transactionDate)),
                    _buildDetailRow('Account', _transaction!.accountName),
                    if (_transaction!.categoryName != null)
                      _buildDetailRow('Category', _transaction!.categoryName!),
                    if (_transaction!.toAccountName != null)
                      _buildDetailRow('To Account', _transaction!.toAccountName!),
                    if (_transaction!.notes != null && _transaction!.notes!.isNotEmpty)
                      _buildDetailRow('Notes', _transaction!.notes!),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Additional Information
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Additional Information',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildDetailRow('Transaction ID', '#${_transaction!.id}'),
                    _buildDetailRow('Created', DateFormatter.formatDateTime(_transaction!.createdAt)),
                    _buildDetailRow('Last Updated', DateFormatter.formatDateTime(_transaction!.updatedAt)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatAmountForDisplay(double amount, TransactionType type) {
    switch (type) {
      case TransactionType.income:
        return '+${CurrencyFormatter.format(amount)}';
      case TransactionType.expense:
        return '-${CurrencyFormatter.format(amount)}';
      case TransactionType.transfer:
        return CurrencyFormatter.format(amount);
    }
  }

  Color _getAmountColor(TransactionType type) {
    switch (type) {
      case TransactionType.income:
        return AppColors.income;
      case TransactionType.expense:
        return AppColors.expense;
      case TransactionType.transfer:
        return AppColors.transfer;
    }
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

  void _editTransaction() {
    _navigationService.pushNamed(
      Routes.editTransaction,
      arguments: _transaction!.id,
    );
  }

  void _deleteTransaction() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Transaction'),
        content: const Text('Are you sure you want to delete this transaction? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final provider = Provider.of<TransactionProvider>(context, listen: false);
              final success = await provider.deleteTransaction(_transaction!.id);
              if (success && mounted) {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              }
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}