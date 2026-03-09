import 'package:flutter/material.dart';
import 'package:fintrack/src/widgets/common/app_button.dart';
import 'package:fintrack/src/widgets/common/app_text_field.dart';
import 'package:fintrack/src/utils/enums/transaction_type.dart';
import 'package:fintrack/src/utils/enums/account_type.dart';
import 'package:fintrack/src/models/account/account_response.dart';
import 'package:fintrack/src/models/category/category_response.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/utils/validators/form_validators.dart';
import 'package:intl/intl.dart';

class TransactionForm extends StatefulWidget {
  final Function(
      int accountId,
      int? categoryId,
      int? toAccountId,
      double amount,
      TransactionType type, // Changed from String to TransactionType
      String description,
      DateTime transactionDate,
      String? notes,
      ) onSubmit;

  final bool isLoading;
  final List<AccountResponse> accounts;
  final List<CategoryResponse> categories;
  final String? error; // Added error parameter
  final TransactionType? initialType;
  final int? initialAccountId;
  final int? initialCategoryId;
  final int? initialToAccountId;
  final double? initialAmount;
  final String? initialDescription;
  final DateTime? initialDate;
  final String? initialNotes;

  const TransactionForm({
    super.key,
    required this.onSubmit,
    required this.accounts,
    required this.categories,
    this.isLoading = false,
    this.error, // Added this
    this.initialType,
    this.initialAccountId,
    this.initialCategoryId,
    this.initialToAccountId,
    this.initialAmount,
    this.initialDescription,
    this.initialDate,
    this.initialNotes,
  });

  @override
  State<TransactionForm> createState() => _TransactionFormState();
}

class _TransactionFormState extends State<TransactionForm> {
  final _formKey = GlobalKey<FormState>();

  late TransactionType _selectedType;
  late int? _selectedAccountId;
  late int? _selectedCategoryId;
  late int? _selectedToAccountId;
  late TextEditingController _amountController;
  late TextEditingController _descriptionController;
  late TextEditingController _notesController;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedType = widget.initialType ?? TransactionType.expense;
    _selectedAccountId = widget.initialAccountId;
    _selectedCategoryId = widget.initialCategoryId;
    _selectedToAccountId = widget.initialToAccountId;
    _amountController = TextEditingController(
      text: widget.initialAmount?.toString() ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.initialDescription ?? '',
    );
    _notesController = TextEditingController(
      text: widget.initialNotes ?? '',
    );
    _selectedDate = widget.initialDate ?? DateTime.now();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  List<CategoryResponse> get _filteredCategories {
    return widget.categories
        .where((c) => c.transactionType == _selectedType)
        .toList();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_selectedAccountId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select an account')),
        );
        return;
      }

      widget.onSubmit(
        _selectedAccountId!,
        _selectedCategoryId,
        _selectedToAccountId,
        double.parse(_amountController.text),
        _selectedType,
        _descriptionController.text.trim(),
        _selectedDate,
        _notesController.text.trim().isNotEmpty ? _notesController.text.trim() : null,
      );
    }
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Error message if any
          if (widget.error != null) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.error_outline, color: AppColors.error, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.error!,
                      style: TextStyle(
                        color: AppColors.error,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Transaction Type Selection
          const Text(
            'Transaction Type',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: TransactionType.values.map((type) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(type.displayName),
                    selected: _selectedType == type,
                    onSelected: (selected) {
                      setState(() {
                        _selectedType = type;
                        _selectedCategoryId = null;
                        _selectedToAccountId = null;
                      });
                    },
                    backgroundColor: AppColors.surfaceVariant,
                    selectedColor: _getTypeColor(type).withOpacity(0.2),
                    checkmarkColor: _getTypeColor(type),
                    labelStyle: TextStyle(
                      color: _selectedType == type
                          ? _getTypeColor(type)
                          : AppColors.textSecondary,
                      fontWeight: _selectedType == type
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          // Account Selection
          AppTextField(
            controller: TextEditingController(
              text: _selectedAccountId != null
                  ? widget.accounts
                  .firstWhere((a) => a.id == _selectedAccountId)
                  .name
                  : '',
            ),
            label: 'Account',
            hintText: 'Select an account',
            prefixIcon: const Icon(Icons.account_balance_wallet_outlined),
            readOnly: true,
            onTap: _showAccountPicker,
            validator: (value) => _selectedAccountId == null
                ? 'Please select an account'
                : null,
            labelText: 'Account',
          ),
          const SizedBox(height: 16),

          // Category Selection (for income/expense)
          if (_selectedType != TransactionType.transfer) ...[
            AppTextField(
              controller: TextEditingController(
                text: _selectedCategoryId != null
                    ? widget.categories
                    .firstWhere((c) => c.id == _selectedCategoryId)
                    .name
                    : '',
              ),
              label: 'Category',
              hintText: 'Select a category',
              prefixIcon: const Icon(Icons.category_outlined),
              readOnly: true,
              onTap: _showCategoryPicker,
              labelText: 'Category',
            ),
            const SizedBox(height: 16),
          ],

          // Destination Account (for transfers)
          if (_selectedType == TransactionType.transfer) ...[
            AppTextField(
              controller: TextEditingController(
                text: _selectedToAccountId != null
                    ? widget.accounts
                    .firstWhere((a) => a.id == _selectedToAccountId)
                    .name
                    : '',
              ),
              label: 'Destination Account',
              hintText: 'Select destination account',
              prefixIcon: const Icon(Icons.arrow_forward),
              readOnly: true,
              onTap: _showDestinationAccountPicker,
              validator: (value) => _selectedToAccountId == null
                  ? 'Please select destination account'
                  : null,
              labelText: 'Destination Account',
            ),
            const SizedBox(height: 16),
          ],


          AppTextField(
            controller: _amountController,
            label: 'Amount',
            hintText: '0.00',
            prefixIcon: const Icon(Icons.attach_money),
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            validator: FormValidators.validateAmount, // Changed from validatePositiveNumber
            textInputAction: TextInputAction.next,
            labelText: 'Amount',
          ),
          const SizedBox(height: 16),

          // Date Field
          AppTextField(
            controller: TextEditingController(
              text: DateFormat('yyyy-MM-dd').format(_selectedDate),
            ),
            label: 'Date',
            hintText: 'Select date',
            prefixIcon: const Icon(Icons.calendar_today_outlined),
            readOnly: true,
            onTap: _selectDate,
            validator: (value) => value == null || value.isEmpty
                ? 'Please select a date'
                : null,
            labelText: 'Date',
          ),
          const SizedBox(height: 16),

          // Description Field
          AppTextField(
            controller: _descriptionController,
            label: 'Description',
            hintText: 'Enter description',
            prefixIcon: const Icon(Icons.description_outlined),
            validator: FormValidators.validateRequired,
            textInputAction: TextInputAction.next,
            labelText: 'Description',
          ),
          const SizedBox(height: 16),

          // Notes Field (Optional)
          AppTextField(
            controller: _notesController,
            label: 'Notes (Optional)',
            hintText: 'Add any additional notes',
            prefixIcon: const Icon(Icons.note_outlined),
            maxLines: 3,
            textInputAction: TextInputAction.done,
            labelText: 'Notes',
          ),
          const SizedBox(height: 24),

          // Submit Button
          AppButton(
            text: widget.initialType == null ? 'Add Transaction' : 'Update Transaction',
            onPressed: _submitForm,
            type: ButtonType.primary,
            size: ButtonSize.large,
            isLoading: widget.isLoading,
            disabled: widget.isLoading,
            fullWidth: true,
          ),
        ],
      ),
    );
  }

  void _showAccountPicker() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Select Account',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              ...widget.accounts.map((account) {
                return ListTile(
                  leading: Icon(
                    Icons.account_balance_wallet_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(account.name),
                  subtitle: Text('Balance: \$${account.balance.toStringAsFixed(2)}'),
                  onTap: () {
                    setState(() {
                      _selectedAccountId = account.id;
                    });
                    Navigator.pop(context);
                  },
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }

  void _showCategoryPicker() {
    final categories = _filteredCategories;
    if (categories.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('No categories found for ${_selectedType.displayName}'),
        ),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Select ${_selectedType.displayName} Category',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              ...categories.map((category) {
                return ListTile(
                  leading: Icon(
                    Icons.category_outlined,
                    color: _getTypeColor(_selectedType),
                  ),
                  title: Text(category.name),
                  subtitle: Text(category.description ?? ''),
                  onTap: () {
                    setState(() {
                      _selectedCategoryId = category.id;
                    });
                    Navigator.pop(context);
                  },
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }

  void _showDestinationAccountPicker() {
    final availableAccounts = widget.accounts
        .where((a) => a.id != _selectedAccountId)
        .toList();

    if (availableAccounts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No other accounts available for transfer'),
        ),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Select Destination Account',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              ...availableAccounts.map((account) {
                return ListTile(
                  leading: Icon(
                    Icons.account_balance_wallet_outlined,
                    color: AppColors.transfer,
                  ),
                  title: Text(account.name),
                  subtitle: Text('Balance: \$${account.balance.toStringAsFixed(2)}'),
                  onTap: () {
                    setState(() {
                      _selectedToAccountId = account.id;
                    });
                    Navigator.pop(context);
                  },
                );
              }).toList(),
            ],
          ),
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
}