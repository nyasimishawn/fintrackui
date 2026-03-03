import 'package:flutter/material.dart';
import 'package:fintrack/src/models/account/account_response.dart';
import 'package:fintrack/src/widgets/common/app_button.dart';
import 'package:fintrack/src/widgets/common/app_text_field.dart';
import 'package:fintrack/src/utils/validators/form_validators.dart';
import 'package:fintrack/src/utils/formatters/currency_formatter.dart';

class GoalForm extends StatefulWidget {
  final Function(
      String name,
      double targetAmount,
      double currentAmount,
      DateTime? targetDate,
      int? savingsAccountId,
      String? description,
      ) onSubmit;
  final List<AccountResponse> accounts;
  final bool isLoading;
  final String? initialName;
  final double? initialTargetAmount;
  final double? initialCurrentAmount;
  final DateTime? initialTargetDate;
  final int? initialSavingsAccountId;
  final String? initialDescription;

  const GoalForm({
    super.key,
    required this.onSubmit,
    required this.accounts,
    this.isLoading = false,
    this.initialName,
    this.initialTargetAmount,
    this.initialCurrentAmount,
    this.initialTargetDate,
    this.initialSavingsAccountId,
    this.initialDescription,
  });

  @override
  State<GoalForm> createState() => _GoalFormState();
}

class _GoalFormState extends State<GoalForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _targetAmountController = TextEditingController();
  final _currentAmountController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime? _targetDate;
  int? _selectedSavingsAccountId;

  @override
  void initState() {
    super.initState();
    if (widget.initialName != null) {
      _nameController.text = widget.initialName!;
    }
    if (widget.initialTargetAmount != null) {
      _targetAmountController.text = widget.initialTargetAmount!.toString();
    }
    if (widget.initialCurrentAmount != null) {
      _currentAmountController.text = widget.initialCurrentAmount!.toString();
    } else {
      _currentAmountController.text = '0.00';
    }
    if (widget.initialTargetDate != null) {
      _targetDate = widget.initialTargetDate;
    }
    if (widget.initialSavingsAccountId != null) {
      _selectedSavingsAccountId = widget.initialSavingsAccountId;
    }
    if (widget.initialDescription != null) {
      _descriptionController.text = widget.initialDescription!;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _targetAmountController.dispose();
    _currentAmountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      widget.onSubmit(
        _nameController.text.trim(),
        double.parse(_targetAmountController.text),
        double.parse(_currentAmountController.text),
        _targetDate,
        _selectedSavingsAccountId,
        _descriptionController.text.trim().isEmpty ? null : _descriptionController.text.trim(),
      );
    }
  }

  Future<void> _selectTargetDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _targetDate ?? DateTime.now().add(const Duration(days: 365)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _targetDate) {
      setState(() {
        _targetDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final savingsAccounts = widget.accounts
        .where((account) => account.type.name == 'SAVINGS')
        .toList();

    return Form(
      key: _formKey,
      child: Column(
        children: [
          AppTextField(
            controller: _nameController,
            labelText: 'Goal Name',
            hintText: 'Enter goal name',
            prefixIcon: Icon(Icons.flag_outlined),
            validator: FormValidators.validateRequired,
            textInputAction: TextInputAction.next,
            label: '',
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _targetAmountController,
            labelText: 'Target Amount',
            hintText: '0.00',
            prefixIcon: Icon(Icons.attach_money_outlined),
            keyboardType: TextInputType.number,
            validator: FormValidators.validateAmount,
            textInputAction: TextInputAction.next,
            label: '',
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _currentAmountController,
            labelText: 'Current Amount',
            hintText: '0.00',
            prefixIcon: Icon(Icons.attach_money_outlined),
            keyboardType: TextInputType.number,
            validator: FormValidators.validateAmount,
            textInputAction: TextInputAction.next,
            label: '',
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<int>(
            value: _selectedSavingsAccountId,
            decoration: const InputDecoration(
              labelText: 'Savings Account (Optional)',
              border: OutlineInputBorder(),
            ),
            items: [
              const DropdownMenuItem(
                value: null,
                child: Text('No Account'),
              ),
              ...savingsAccounts.map((account) {
                return DropdownMenuItem(
                  value: account.id,
                  child: Text(account.name),
                );
              }).toList(),
            ],
            onChanged: (value) {
              setState(() {
                _selectedSavingsAccountId = value;
              });
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            readOnly: true,
            decoration: InputDecoration(
              labelText: 'Target Date (Optional)',
              border: const OutlineInputBorder(),
              prefixIcon: const Icon(Icons.calendar_today_outlined),
              suffixIcon: _targetDate != null
                  ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  setState(() {
                    _targetDate = null;
                  });
                },
              )
                  : null,
            ),
            controller: TextEditingController(
              text: _targetDate != null
                  ? '${_targetDate!.day}/${_targetDate!.month}/${_targetDate!.year}'
                  : '',
            ),
            onTap: () => _selectTargetDate(context),
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _descriptionController,
            labelText: 'Description (Optional)',
            hintText: 'Add goal description',
            prefixIcon: Icon(Icons.description_outlined),
            maxLines: 3,
            textInputAction: TextInputAction.done,
            label: '',
          ),
          const SizedBox(height: 24),
          AppButton(
            onPressed: _submitForm,
            text: widget.initialName != null ? 'Update Goal' : 'Create Goal',
            isLoading: widget.isLoading,
            fullWidth: true,
          ),
        ],
      ),
    );
  }
}