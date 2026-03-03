import 'package:flutter/material.dart';
import 'package:fintrack/src/widgets/forms/register_form.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/asset_constants.dart';

class RegisterPage extends StatefulWidget {
  final Function(String firstName, String lastName, String email, String password) onRegister;
  final Function() onLogin;
  final bool isLoading;

  const RegisterPage({
    super.key,
    required this.onRegister,
    required this.onLogin,
    this.isLoading = false,
  });

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Center(
                child: Image.asset(
                  AssetConstants.appLogo,
                  width: 80,
                  height: 80,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Create Account',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Start managing your finances effectively',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 40),
              RegisterForm(
                onRegister: widget.onRegister,
                onLogin: widget.onLogin,
                isLoading: widget.isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}