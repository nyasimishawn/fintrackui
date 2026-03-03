import 'package:flutter/material.dart';
import 'package:fintrack/src/models/category/category_response.dart';
import 'package:fintrack/src/widgets/common/app_button.dart';
import 'package:fintrack/src/widgets/common/app_text_field.dart';
import 'package:fintrack/src/utils/validators/form_validators.dart';
import 'package:fintrack/src/utils/formatters/currency_formatter.dart';

class BudgetForm extends StatefulWidget {
  final Function(
      String name,
      double amount,
      DateTime startDate,
      DateTime endDate,
      int? categoryId,
      String? description,
      ) onSubmit;
  final List<CategoryResponse> categories;
  final bool isLoading;
  final String? initialName;
  final double? initialAmount;
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;
  final int? initialCategoryId;
  final String? initialDescription;

  const BudgetForm({
    super.key,
    required this.onSubmit,
    required this.categories,
    this.isLoading = false,
    this.initialName,
    this.initialAmount,
    this.initialStartDate,
    this.initialEndDate,
    this.initialCategoryId,
    this.initialDescription,
  });

  @override
  State<BudgetForm> createState() => _BudgetFormState();
}

class _BudgetFormState extends State<BudgetForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(const Duration(days: 30));
  int? _selectedCategoryId;

  @override
  void initState() {
    super.initState();
    if (widget.initialName != null) {
      _nameController.text = widget.initialName!;
    }
    if (widget.initialAmount != null) {
      _amountController.text = widget.initialAmount!.toString();
    }
    if (widget.initialStartDate != null) {
      _startDate = widget.initialStartDate!;
    }
    if (widget.initialEndDate != null) {
      _endDate = widget.initialEndDate!;
    }
    if (widget.initialCategoryId != null) {
      _selectedCategoryId = widget.initialCategoryId;
    }
    if (widget.initialDescription != null) {
      _descriptionController.text = widget.initialDescription!;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      widget.onSubmit(
        _nameController.text.trim(),
        double.parse(_amountController.text),
        _startDate,
        _endDate,
        _selectedCategoryId,
        _descriptionController.text.trim().isEmpty ? null : _descriptionController.text.trim(),
      );
    }
  }

  Future<void> _selectStartDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _startDate) {
      setState(() {
        _startDate = picked;
        if (_endDate.isBefore(picked)) {
          _endDate = picked.add(const Duration(days: 30));
        }
      });
    }
  }

  Future<void> _selectEndDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _endDate,
      firstDate: _startDate,
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _endDate) {
      setState(() {
        _endDate = picked;
      });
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
            labelText: 'Budget Name',
            hintText: 'Enter budget name',
            prefixIcon: Icon(Icons.account_balance_wallet_outlined),
            validator: FormValidators.validateRequired,
            textInputAction: TextInputAction.next,
            label: '',
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _amountController,
            labelText: 'Budget Amount',
            hintText: '0.00',
            prefixIcon: Icon(Icons.attach_money_outlined),
            keyboardType: TextInputType.number,
            validator: FormValidators.validateAmount,
            textInputAction: TextInputAction.next,
            label: '',
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<int>(
            value: _selectedCategoryId,
            decoration: const InputDecoration(
              labelText: 'Category (Optional)',
              border: OutlineInputBorder(),
            ),
            items: [
              const DropdownMenuItem(
                value: null,
                child: Text('All Categories'),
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
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  readOnly: true,
                  decoration: const InputDecoration(
                    labelText: 'Start Date',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                  controller: TextEditingController(
                    text: '${_startDate.day}/${_startDate.month}/${_startDate.year}',
                  ),
                  onTap: () => _selectStartDate(context),
                  validator: (value) => value == null || value.isEmpty ? 'Please select start date' : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextFormField(
                  readOnly: true,
                  decoration: const InputDecoration(
                    labelText: 'End Date',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                  controller: TextEditingController(
                    text: '${_endDate.day}/${_endDate.month}/${_endDate.year}',
                  ),
                  onTap: () => _selectEndDate(context),
                  validator: (value) => value == null || value.isEmpty ? 'Please select end date' : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _descriptionController,
            labelText: 'Description (Optional)',
            hintText: 'Add budget description',
            prefixIcon: Icon(Icons.description_outlined),
            maxLines: 3,
            textInputAction: TextInputAction.done,
            label: '',
          ),
          const SizedBox(height: 24),
          AppButton(
            onPressed: _submitForm,
            text: widget.initialName != null ? 'Update Budget' : 'Create Budget',
            isLoading: widget.isLoading,
            fullWidth: true,
          ),
        ],
      ),
    );
  }
}