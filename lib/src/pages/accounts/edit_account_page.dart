import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/models/account/account_response.dart';
import 'package:fintrack/src/widgets/forms/account_form.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/providers/account_provider.dart';
import 'package:fintrack/src/utils/enums/account_type.dart';

class EditAccountPage extends StatefulWidget {
  final int accountId;

  const EditAccountPage({super.key, required this.accountId});

  @override
  State<EditAccountPage> createState() => _EditAccountPageState();
}

class _EditAccountPageState extends State<EditAccountPage> {
  AccountResponse? _account;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadAccount();
  }

  Future<void> _loadAccount() async {
    final provider = Provider.of<AccountProvider>(context, listen: false);
    await provider.loadAccounts();
    setState(() {
      _account = provider.getAccountById(widget.accountId);
    });
  }

  Future<void> _updateAccount(
      String name,
      AccountType type,
      double balance,
      String currency,
      String? description,
      ) async {
    setState(() => _isLoading = true);

    try {
      final provider = Provider.of<AccountProvider>(context, listen: false);
      final success = await provider.updateAccount(
        id: widget.accountId,
        name: name,
        type: type,
        balance: balance,
        description: description,
        currency: currency,
      );

      if (success && mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update account: $e'),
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
    if (_account == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Account'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: AccountForm(
          onSubmit: _updateAccount,
          isLoading: _isLoading,
          initialName: _account!.name,
          initialType: _account!.type,
          initialBalance: _account!.balance,
          initialCurrency: _account!.currency,
          initialDescription: _account!.description,
        ),
      ),
    );
  }
}