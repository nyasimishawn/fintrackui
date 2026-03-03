import 'package:flutter/material.dart';
import 'package:fintrack/src/models/account/account_response.dart';
import 'package:fintrack/src/widgets/forms/account_form.dart';
import 'package:fintrack/src/constants/color_constants.dart';

class EditAccountPage extends StatefulWidget {
  final AccountResponse account;
  final Function(
      String name,
      String type,
      double balance,
      String currency,
      String? description,
      ) onUpdateAccount;

  const EditAccountPage({
    super.key,
    required this.account,
    required this.onUpdateAccount,
  });

  @override
  State<EditAccountPage> createState() => _EditAccountPageState();
}

class _EditAccountPageState extends State<EditAccountPage> {
  bool _isLoading = false;

  void _updateAccount(
      String name,
      String type,
      double balance,
      String currency,
      String? description,
      ) async {
    setState(() {
      _isLoading = true;
    });

    try {
      await widget.onUpdateAccount(name, type, balance, currency, description);
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      // Handle error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update account: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Account'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: AccountForm(
          onSubmit: _updateAccount,
          isLoading: _isLoading,
          initialName: widget.account.name,
          initialType: widget.account.type.name,
          initialBalance: widget.account.balance,
          initialCurrency: widget.account.currency,
          initialDescription: widget.account.description,
        ),
      ),
    );
  }
}