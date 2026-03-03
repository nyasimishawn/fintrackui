import 'package:flutter/material.dart';
import 'package:fintrack/src/widgets/forms/login_form.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/asset_constants.dart';

class LoginPage extends StatefulWidget {
  final Function(String email, String password) onLogin;
  final Function() onRegister;
  final Function() onForgotPassword;
  final bool isLoading;

  const LoginPage({
    super.key,
    required this.onLogin,
    required this.onRegister,
    required this.onForgotPassword,
    this.isLoading = false,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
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
                'Welcome Back',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Sign in to continue managing your finances',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 40),
              LoginForm(
                onLogin: widget.onLogin,
                onForgotPassword: widget.onForgotPassword,
                onRegister: widget.onRegister,
                isLoading: widget.isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}