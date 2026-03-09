import 'package:flutter/material.dart';
import 'package:fintrack/src/widgets/common/app_button.dart';
import 'package:fintrack/src/widgets/common/app_text_field.dart';
import 'package:fintrack/src/utils/validators/form_validators.dart';
import 'package:fintrack/src/utils/enums/account_type.dart';

class AccountForm extends StatefulWidget {
  final Function(
      String name,
      AccountType type, // Changed from String to AccountType
      double balance,
      String currency,
      String? description,
      ) onSubmit;
  final bool isLoading;
  final String? initialName;
  final AccountType? initialType; // Changed from String? to AccountType?
  final double? initialBalance;
  final String? initialCurrency;
  final String? initialDescription;

  const AccountForm({
    super.key,
    required this.onSubmit,
    this.isLoading = false,
    this.initialName,
    this.initialType,
    this.initialBalance,
    this.initialCurrency,
    this.initialDescription,
  });

  @override
  State<AccountForm> createState() => _AccountFormState();
}

class _AccountFormState extends State<AccountForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _balanceController;
  late TextEditingController _descriptionController;
  late AccountType _selectedType;
  late String _selectedCurrency;

  final List<String> _currencies = ['USD', 'EUR', 'GBP', 'JPY', 'CAD', 'AUD'];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName ?? '');
    _balanceController = TextEditingController(
      text: widget.initialBalance?.toString() ?? '',
    );
    _descriptionController = TextEditingController(text: widget.initialDescription ?? '');
    _selectedType = widget.initialType ?? AccountType.bank;
    _selectedCurrency = widget.initialCurrency ?? 'USD';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _balanceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final balance = double.parse(_balanceController.text);
      widget.onSubmit(
        _nameController.text.trim(),
        _selectedType, // Pass AccountType directly
        balance,
        _selectedCurrency,
        _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // Account Name
          AppTextField(
            controller: _nameController,
            label: 'Account Name',
            hintText: 'e.g., Main Checking',
            prefixIcon: const Icon(Icons.account_balance),
            validator: FormValidators.validateRequired,
            textInputAction: TextInputAction.next,
            labelText: 'Account Name',
          ),
          const SizedBox(height: 16),

          // Account Type Dropdown
          DropdownButtonFormField<AccountType>(
            value: _selectedType,
            decoration: const InputDecoration(
              labelText: 'Account Type',
              prefixIcon: Icon(Icons.category),
              border: OutlineInputBorder(),
            ),
            items: AccountType.values.map((type) {
              return DropdownMenuItem(
                value: type,
                child: Text(type.displayName),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedType = value!;
              });
            },
          ),
          const SizedBox(height: 16),

          // Balance
          AppTextField(
            controller: _balanceController,
            label: 'Initial Balance',
            hintText: '0.00',
            prefixIcon: const Icon(Icons.attach_money),
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            validator: FormValidators.validateAmount,
            textInputAction: TextInputAction.next,
            labelText: 'Initial Balance',
          ),
          const SizedBox(height: 16),

          // Currency Dropdown
          DropdownButtonFormField<String>(
            value: _selectedCurrency,
            decoration: const InputDecoration(
              labelText: 'Currency',
              prefixIcon: Icon(Icons.currency_exchange),
              border: OutlineInputBorder(),
            ),
            items: _currencies.map((currency) {
              return DropdownMenuItem(
                value: currency,
                child: Text(currency),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedCurrency = value!;
              });
            },
          ),
          const SizedBox(height: 16),

          // Description (Optional)
          AppTextField(
            controller: _descriptionController,
            label: 'Description (Optional)',
            hintText: 'Add any notes about this account',
            prefixIcon: const Icon(Icons.description),
            maxLines: 3,
            textInputAction: TextInputAction.done,
            labelText: 'Description',
          ),
          const SizedBox(height: 24),

          // Submit Button
          AppButton(
            text: widget.initialName == null ? 'Create Account' : 'Update Account',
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
}