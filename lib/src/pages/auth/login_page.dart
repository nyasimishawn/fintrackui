import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/widgets/forms/login_form.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/asset_constants.dart';
import 'package:fintrack/src/providers/auth_provider.dart';
import 'package:fintrack/src/config/routes.dart';
import 'package:fintrack/src/services/navigation/navigation_service.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key}); // Remove callbacks

  @override
  Widget build(BuildContext context) {
    final navigationService = NavigationService();

    return Consumer<AuthProvider>(
      builder: (context, authProvider, _) {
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
                    onLogin: (email, password) async {
                      await authProvider.login(email, password);
                      if (authProvider.isAuthenticated && context.mounted) {
                        navigationService.pushReplacementNamed(Routes.dashboard);
                      }
                    },
                    onForgotPassword: () {
                      navigationService.pushNamed(Routes.forgotPassword);
                    },
                    onRegister: () {
                      navigationService.pushNamed(Routes.register);
                    },
                    isLoading: authProvider.isLoading,
                    error: authProvider.error,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}