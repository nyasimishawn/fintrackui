import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/asset_constants.dart';
import 'package:fintrack/src/widgets/common/retry_button.dart';
import '../../config/theme_config.dart';
import 'package:fintrack/src/widgets/common/app_button.dart';

class ErrorWidget extends StatelessWidget {
  final String title;
  final String message;
  final String? details;
  final VoidCallback onRetry;
  final bool showRetryButton;

  const ErrorWidget({
    super.key,
    required this.title,
    required this.message,
    this.details,
    required this.onRetry,
    this.showRetryButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(ThemeConfig.spacingXL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AssetConstants.error,
              width: 120,
              height: 120,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: ThemeConfig.spacingXL),
            Text(
              title,
              style: ThemeTextStyles.titleLarge(
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: ThemeConfig.spacingM),
            Text(
              message,
              style: ThemeTextStyles.bodyMedium(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            if (details != null) ...[
              const SizedBox(height: ThemeConfig.spacingM),
              Text(
                details!,
                style: ThemeTextStyles.bodySmall(
                  color: AppColors.textTertiary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (showRetryButton) ...[
              const SizedBox(height: ThemeConfig.spacingXL),
              RetryButton(onRetry: onRetry),
            ],
          ],
        ),
      ),
    );
  }
}

class NetworkErrorWidget extends StatelessWidget {
  final VoidCallback onRetry;
  final String? customMessage;

  const NetworkErrorWidget({
    super.key,
    required this.onRetry,
    this.customMessage,
  });

  @override
  Widget build(BuildContext context) {
    return ErrorWidget(
      title: 'Network Error',
      message: customMessage ??
          'Unable to connect to the server. Please check your internet connection.',
      onRetry: onRetry,
    );
  }
}

class ServerErrorWidget extends StatelessWidget {
  final VoidCallback onRetry;
  final int? statusCode;

  const ServerErrorWidget({
    super.key,
    required this.onRetry,
    this.statusCode,
  });

  @override
  Widget build(BuildContext context) {
    return ErrorWidget(
      title: 'Server Error',
      message: statusCode != null
          ? 'The server returned an error (Status: $statusCode).'
          : 'The server encountered an error while processing your request.',
      onRetry: onRetry,
    );
  }
}

class AuthenticationErrorWidget extends StatelessWidget {
  final VoidCallback onRetry;
  final VoidCallback onLogout;

  const AuthenticationErrorWidget({
    super.key,
    required this.onRetry,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(ThemeConfig.spacingXL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AssetConstants.error,
              width: 120,
              height: 120,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: ThemeConfig.spacingXL),
            Text(
              'Authentication Failed',
              style: ThemeTextStyles.titleLarge(
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: ThemeConfig.spacingM),
            Text(
              'Your session has expired or you are not authorized to access this resource.',
              style: ThemeTextStyles.bodyMedium(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: ThemeConfig.spacingXL),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                PrimaryButton(
                  text: 'Try Again',
                  onPressed: onRetry,
                  size: ButtonSize.medium,
                ),
                const SizedBox(height: ThemeConfig.spacingM),
                SecondaryButton(
                  text: 'Logout',
                  onPressed: onLogout,
                  size: ButtonSize.medium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class PageErrorWidget extends StatelessWidget {
  final String error;
  final StackTrace? stackTrace;
  final VoidCallback onRetry;

  const PageErrorWidget({
    super.key,
    required this.error,
    this.stackTrace,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ErrorWidget(
        title: 'Something Went Wrong',
        message: 'We encountered an error while loading this page.',
        details: error,
        onRetry: onRetry,
      ),
    );
  }
}

class FormErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const FormErrorWidget({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(ThemeConfig.spacingM),
      decoration: BoxDecoration(
        color: AppColors.errorLight,
        borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusM),
        border: Border.all(color: AppColors.error),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.error_outline,
                color: AppColors.error,
                size: ThemeConfig.iconSizeM,
              ),
              const SizedBox(width: ThemeConfig.spacingS),
              Text(
                'Error',
                style: ThemeTextStyles.labelLarge(
                  color: AppColors.error,
                ),
              ),
            ],
          ),
          const SizedBox(height: ThemeConfig.spacingS),
          Text(
            message,
            style: ThemeTextStyles.bodyMedium(
              color: AppColors.errorDark,
            ),
          ),
          const SizedBox(height: ThemeConfig.spacingM),
          RetryButton(
            onRetry: onRetry,
            size: ButtonSize.small,
          ),
        ],
      ),
    );
  }
}