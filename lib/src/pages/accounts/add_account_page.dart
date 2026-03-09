import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/widgets/forms/account_form.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/providers/account_provider.dart';
import 'package:fintrack/src/utils/enums/account_type.dart';

class AddAccountPage extends StatefulWidget {
  const AddAccountPage({super.key}); // Remove the required callback

  @override
  State<AddAccountPage> createState() => _AddAccountPageState();
}

class _AddAccountPageState extends State<AddAccountPage> {
  bool _isLoading = false;

  Future<void> _createAccount(
      String name,
      AccountType type,
      double balance,
      String currency,
      String? description,
      ) async {
    setState(() => _isLoading = true);

    try {
      final provider = Provider.of<AccountProvider>(context, listen: false);
      final success = await provider.createAccount(
        name: name,
        type: type,
        balance: balance,
        description: description,
        currency: currency,
      );

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Account created successfully'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to create account: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Account'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: AccountForm(
          onSubmit: _createAccount,
          isLoading: _isLoading,
        ),
      ),
    );
  }
}