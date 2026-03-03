import 'package:flutter/material.dart';
import 'package:fintrack/src/widgets/common/app_button.dart';
import 'package:fintrack/src/utils/validators/form_validators.dart';
import 'package:fintrack/src/widgets/common/app_text_field.dart';

class AccountForm extends StatefulWidget {
  final Function(
      String name,
      String type,
      double balance,
      String currency,
      String? description,
      ) onSubmit;
  final bool isLoading;
  final String? initialName;
  final String? initialType;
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
  final _nameController = TextEditingController();
  final _balanceController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _selectedType = 'CHECKING';
  String _selectedCurrency = 'USD';

  @override
  void initState() {
    super.initState();
    if (widget.initialName != null) {
      _nameController.text = widget.initialName!;
    }
    if (widget.initialType != null) {
      _selectedType = widget.initialType!;
    }
    if (widget.initialBalance != null) {
      _balanceController.text = widget.initialBalance!.toString();
    }
    if (widget.initialCurrency != null) {
      _selectedCurrency = widget.initialCurrency!;
    }
    if (widget.initialDescription != null) {
      _descriptionController.text = widget.initialDescription!;
    }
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
      widget.onSubmit(
        _nameController.text.trim(),
        _selectedType,
        double.parse(_balanceController.text),
        _selectedCurrency,
        _descriptionController.text.trim().isEmpty ? null : _descriptionController.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          AppTextField(
            controller: _nameController,
            labelText: 'Account Name',
            hintText: 'Enter account name',
            prefixIcon: Icon(Icons.account_balance_wallet_outlined),
            validator: FormValidators.validateRequired,
            textInputAction: TextInputAction.next,
            label: '',
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _selectedType,
            decoration: const InputDecoration(
              labelText: 'Account Type',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(
                value: 'CHECKING',
                child: Text('Checking Account'),
              ),
              DropdownMenuItem(
                value: 'SAVINGS',
                child: Text('Savings Account'),
              ),
              DropdownMenuItem(
                value: 'CREDIT_CARD',
                child: Text('Credit Card'),
              ),
              DropdownMenuItem(
                value: 'CASH',
                child: Text('Cash'),
              ),
              DropdownMenuItem(
                value: 'INVESTMENT',
                child: Text('Investment'),
              ),
              DropdownMenuItem(
                value: 'LOAN',
                child: Text('Loan'),
              ),
            ],
            onChanged: (value) {
              setState(() {
                _selectedType = value!;
              });
            },
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: AppTextField(
                  controller: _balanceController,
                  labelText: 'Initial Balance',
                  hintText: '0.00',
                  prefixIcon: Icon(Icons.attach_money_outlined),
                  keyboardType: TextInputType.number,
                  validator: FormValidators.validateAmount,
                  textInputAction: TextInputAction.next,
                  label: '',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 1,
                child: DropdownButtonFormField<String>(
                  value: _selectedCurrency,
                  decoration: const InputDecoration(
                    labelText: 'Currency',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'USD',
                      child: Text('USD'),
                    ),
                    DropdownMenuItem(
                      value: 'EUR',
                      child: Text('EUR'),
                    ),
                    DropdownMenuItem(
                      value: 'GBP',
                      child: Text('GBP'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedCurrency = value!;
                    });
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _descriptionController,
            labelText: 'Description (Optional)',
            hintText: 'Add account description',
            prefixIcon: Icon(Icons.description_outlined),
            maxLines: 3,
            textInputAction: TextInputAction.done,
            label: '',
          ),
          const SizedBox(height: 24),
          AppButton(
            onPressed: _submitForm,
            text: widget.initialName != null ? 'Update Account' : 'Create Account',
            isLoading: widget.isLoading,
            fullWidth: true,
          ),
        ],
      ),
    );
  }
}