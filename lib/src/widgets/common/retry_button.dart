import 'package:flutter/material.dart';
import 'package:fintrack/src/widgets/common/app_button.dart';
import '../../config/theme_config.dart';

class RetryButton extends StatelessWidget {
  final VoidCallback onRetry;
  final ButtonSize size;
  final bool outline;

  const RetryButton({
    super.key,
    required this.onRetry,
    this.size = ButtonSize.medium,
    this.outline = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppButton(
      text: 'Retry',
      onPressed: onRetry,
      type: outline ? ButtonType.outline : ButtonType.primary,
      size: size,
      icon: Icons.refresh,
    );
  }
}

class RetryAction extends StatelessWidget {
  final VoidCallback onRetry;
  final String message;

  const RetryAction({
    super.key,
    required this.onRetry,
    this.message = 'Failed to load. Tap to retry.',
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onRetry,
      child: Container(
        padding: const EdgeInsets.all(ThemeConfig.spacingL),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusM),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.refresh,
              size: ThemeConfig.iconSizeXL,
              color: Colors.grey.shade600,
            ),
            const SizedBox(height: ThemeConfig.spacingM),
            Text(
              message,
              style: ThemeTextStyles.bodyMedium(
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}