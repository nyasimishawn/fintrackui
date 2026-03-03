import 'package:flutter/material.dart';
import 'package:fintrack/src/widgets/common/app_button.dart';
import 'package:fintrack/src/widgets/common/app_text_field.dart';
import 'package:fintrack/src/utils/validators/form_validators.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/asset_constants.dart';

class ForgotPasswordPage extends StatefulWidget {
  final Function(String email) onResetPassword;
  final Function() onBackToLogin;
  final bool isLoading;

  const ForgotPasswordPage({
    super.key,
    required this.onResetPassword,
    required this.onBackToLogin,
    this.isLoading = false,
  });

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      widget.onResetPassword(_emailController.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: widget.onBackToLogin,
        ),
      ),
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
                'Forgot Password',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Enter your email address and we\'ll send you a link to reset your password',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 40),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    AppTextField(
                      controller: _emailController,
                      labelText: 'Email',
                      hintText: 'Enter your email',

                      keyboardType: TextInputType.emailAddress,

                      textInputAction: TextInputAction.done, label: '',
                    ),
                    const SizedBox(height: 24),
                    AppButton(
                      onPressed: _submitForm,
                      text: 'Send Reset Link',
                      isLoading: widget.isLoading,

                    ),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: widget.onBackToLogin,
                      child: const Text('Back to Login'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}