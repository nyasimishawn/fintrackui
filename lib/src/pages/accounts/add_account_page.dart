import 'package:flutter/material.dart';
import 'package:fintrack/src/widgets/forms/account_form.dart';
import 'package:fintrack/src/constants/color_constants.dart';

class AddAccountPage extends StatefulWidget {
  final Function(
      String name,
      String type,
      double balance,
      String currency,
      String? description,
      ) onCreateAccount;

  const AddAccountPage({super.key, required this.onCreateAccount});

  @override
  State<AddAccountPage> createState() => _AddAccountPageState();
}

class _AddAccountPageState extends State<AddAccountPage> {
  bool _isLoading = false;

  void _createAccount(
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
      await widget.onCreateAccount(name, type, balance, currency, description);
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      // Handle error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to create account: $e'),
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