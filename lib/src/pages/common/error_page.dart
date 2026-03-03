import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/asset_constants.dart';

class ErrorPage extends StatelessWidget {
  final String title;
  final String message;
  final String actionText;
  final VoidCallback onAction;
  final VoidCallback? onRetry;

  const ErrorPage({
    super.key,
    required this.title,
    required this.message,
    required this.actionText,
    required this.onAction,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                AssetConstants.error,
                width: 200,
                height: 200,
              ),
              const SizedBox(height: 32),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                message,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onAction,
                      child: Text(actionText),
                    ),
                  ),
                  if (onRetry != null) ...[
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: onRetry,
                      child: const Text('Try Again'),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NotFoundPage extends StatelessWidget {
  final VoidCallback onGoHome;

  const NotFoundPage({super.key, required this.onGoHome});

  @override
  Widget build(BuildContext context) {
    return ErrorPage(
      title: 'Page Not Found',
      message: 'The page you are looking for doesn\'t exist or has been moved.',
      actionText: 'Go to Home',
      onAction: onGoHome,
    );
  }
}

class MaintenancePage extends StatelessWidget {
  final VoidCallback onRetry;

  const MaintenancePage({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return ErrorPage(
      title: 'Under Maintenance',
      message: 'We\'re currently performing some maintenance. Please check back later.',
      actionText: 'Check Status',
      onAction: onRetry,
      onRetry: onRetry,
    );
  }
}