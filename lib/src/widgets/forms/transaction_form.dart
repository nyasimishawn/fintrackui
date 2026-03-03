import 'package:flutter/material.dart';
import 'package:fintrack/src/models/account/account_response.dart';
import 'package:fintrack/src/models/category/category_response.dart';
import 'package:fintrack/src/widgets/common/app_button.dart';
import 'package:fintrack/src/widgets/common/app_text_field.dart';
import 'package:fintrack/src/utils/validators/form_validators.dart';
import 'package:fintrack/src/utils/formatters/currency_formatter.dart';

class TransactionForm extends StatefulWidget {
  final Function(
      int accountId,
      int? categoryId,
      int? toAccountId,
      double amount,
      String type,
      String description,
      DateTime transactionDate,
      String? notes,
      ) onSubmit;
  final List<AccountResponse> accounts;
  final List<CategoryResponse> categories;
  final bool isLoading;
  final String initialType;

  const TransactionForm({
    super.key,
    required this.onSubmit,
    required this.accounts,
    required this.categories,
    this.isLoading = false,
    this.initialType = 'EXPENSE',
  });

  @override
  State<TransactionForm> createState() => _TransactionFormState();
}

class _TransactionFormState extends State<TransactionForm> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _notesController = TextEditingController();

  String _selectedType = 'EXPENSE';
  int? _selectedAccountId;
  int? _selectedCategoryId;
  int? _selectedToAccountId;
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _selectedType = widget.initialType;
    if (widget.accounts.isNotEmpty) {
      _selectedAccountId = widget.accounts.first.id;
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate() && _selectedAccountId != null) {
      widget.onSubmit(
        _selectedAccountId!,
        _selectedCategoryId,
        _selectedType == 'TRANSFER' ? _selectedToAccountId : null,
        double.parse(_amountController.text),
        _selectedType,
        _descriptionController.text.trim(),
        _selectedDate,
        _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
      );
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final availableToAccounts = widget.accounts
        .where((account) => account.id != _selectedAccountId)
        .toList();

    return Form(
      key: _formKey,
      child: Column(
        children: [
          DropdownButtonFormField<String>(
            value: _selectedType,
            decoration: const InputDecoration(
              labelText: 'Transaction Type',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(
                value: 'EXPENSE',
                child: Text('Expense'),
              ),
              DropdownMenuItem(
                value: 'INCOME',
                child: Text('Income'),
              ),
              DropdownMenuItem(
                value: 'TRANSFER',
                child: Text('Transfer'),
              ),
            ],
            onChanged: (value) {
              setState(() {
                _selectedType = value!;
                if (_selectedType != 'TRANSFER') {
                  _selectedToAccountId = null;
                }
              });
            },
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<int>(
            value: _selectedAccountId,
            decoration: const InputDecoration(
              labelText: 'Account',
              border: OutlineInputBorder(),
            ),
            items: widget.accounts.map((account) {
              return DropdownMenuItem(
                value: account.id,
                child: Text(account.name),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedAccountId = value;
              });
            },
            validator: (value) => value == null ? 'Please select an account' : null,
          ),
          const SizedBox(height: 16),
          if (_selectedType == 'TRANSFER') ...[
            DropdownButtonFormField<int>(
              value: _selectedToAccountId,
              decoration: const InputDecoration(
                labelText: 'To Account',
                border: OutlineInputBorder(),
              ),
              items: availableToAccounts.map((account) {
                return DropdownMenuItem(
                  value: account.id,
                  child: Text(account.name),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedToAccountId = value;
                });
              },
              validator: (value) => value == null ? 'Please select destination account' : null,
            ),
            const SizedBox(height: 16),
          ] else ...[
            DropdownButtonFormField<int>(
              value: _selectedCategoryId,
              decoration: const InputDecoration(
                labelText: 'Category (Optional)',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem(
                  value: null,
                  child: Text('No Category'),
                ),
                ...widget.categories.map((category) {
                  return DropdownMenuItem(
                    value: category.id,
                    child: Text(category.name),
                  );
                }).toList(),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedCategoryId = value;
                });
              },
            ),
            const SizedBox(height: 16),
          ],
          AppTextField(
            controller: _amountController,
            labelText: 'Amount',
            hintText: '0.00',
            prefixIcon: Icon(Icons.attach_money_outlined),
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            validator: FormValidators.validateAmount,
            textInputAction: TextInputAction.next,
            label: '',
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _descriptionController,
            labelText: 'Description',
            hintText: 'Enter transaction description',
            prefixIcon: Icon(Icons.description_outlined),
            validator: (value) => FormValidators.validateRequired(value, fieldName: 'Description'),
            textInputAction: TextInputAction.next,
            label: '',
          ),
          const SizedBox(height: 16),
          TextFormField(
            readOnly: true,
            decoration: const InputDecoration(
              labelText: 'Date',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.calendar_today_outlined),
            ),
            controller: TextEditingController(
              text: '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
            ),
            onTap: () => _selectDate(context),
            validator: (value) => value == null || value.isEmpty ? 'Please select date' : null,
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _notesController,
            labelText: 'Notes (Optional)',
            hintText: 'Add any additional notes',
            prefixIcon: Icon(Icons.notes_outlined),
            maxLines: 3,
            textInputAction: TextInputAction.done,
            label: '',
          ),
          const SizedBox(height: 24),
          AppButton(
            onPressed: _submitForm,
            text: 'Add Transaction',
            isLoading: widget.isLoading,
            fullWidth: true,
          ),
        ],
      ),
    );
  }
}