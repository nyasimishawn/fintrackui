import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/string_constants.dart';

class SnackbarHelper {
  static void showSuccess({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    _showSnackBar(
      context: context,
      message: message,
      backgroundColor: AppColors.success,
      duration: duration,
      action: action,
    );
  }

  static void showError({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 5),
    SnackBarAction? action,
  }) {
    _showSnackBar(
      context: context,
      message: message,
      backgroundColor: AppColors.error,
      duration: duration,
      action: action,
    );
  }

  static void showWarning({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 4),
    SnackBarAction? action,
  }) {
    _showSnackBar(
      context: context,
      message: message,
      backgroundColor: AppColors.warning,
      duration: duration,
      action: action,
    );
  }

  static void showInfo({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    _showSnackBar(
      context: context,
      message: message,
      backgroundColor: AppColors.info,
      duration: duration,
      action: action,
    );
  }

  static void showNeutral({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    _showSnackBar(
      context: context,
      message: message,
      duration: duration,
      action: action,
    );
  }

  static void showWithAction({
    required BuildContext context,
    required String message,
    required String actionLabel,
    required VoidCallback onAction,
    Color? backgroundColor,
    Duration duration = const Duration(seconds: 5),
  }) {
    _showSnackBar(
      context: context,
      message: message,
      backgroundColor: backgroundColor,
      duration: duration,
      action: SnackBarAction(
        label: actionLabel,
        onPressed: onAction,
        textColor: Colors.white,
      ),
    );
  }

  static void showRetry({
    required BuildContext context,
    required String message,
    required VoidCallback onRetry,
    Duration duration = const Duration(seconds: 5),
  }) {
    showWithAction(
      context: context,
      message: message,
      actionLabel: AppStrings.retry,
      onAction: onRetry,
      backgroundColor: AppColors.error,
      duration: duration,
    );
  }

  static void showUndo({
    required BuildContext context,
    required String message,
    required VoidCallback onUndo,
    Duration duration = const Duration(seconds: 5),
  }) {
    showWithAction(
      context: context,
      message: message,
      actionLabel: 'Undo',
      onAction: onUndo,
      duration: duration,
    );
  }

  static void showNetworkError({
    required BuildContext context,
    VoidCallback? onRetry,
  }) {
    if (onRetry != null) {
      showRetry(
        context: context,
        message: 'Network error. Please check your connection.',
        onRetry: onRetry,
      );
    } else {
      showError(
        context: context,
        message: 'Network error. Please check your connection.',
      );
    }
  }

  static void showServerError({
    required BuildContext context,
    VoidCallback? onRetry,
  }) {
    if (onRetry != null) {
      showRetry(
        context: context,
        message: 'Server error. Please try again.',
        onRetry: onRetry,
      );
    } else {
      showError(
        context: context,
        message: 'Server error. Please try again.',
      );
    }
  }

  static void showAuthenticationError({
    required BuildContext context,
  }) {
    showError(
      context: context,
      message: 'Authentication failed. Please login again.',
      duration: const Duration(seconds: 4),
    );
  }

  static void showPermissionDenied({
    required BuildContext context,
  }) {
    showError(
      context: context,
      message: 'Permission denied. Please check app permissions.',
    );
  }

  static void showFeatureNotAvailable({
    required BuildContext context,
  }) {
    showInfo(
      context: context,
      message: 'This feature is not available in the current version.',
    );
  }

  static void showComingSoon({
    required BuildContext context,
  }) {
    showInfo(
      context: context,
      message: 'This feature is coming soon!',
    );
  }

  static void showCopiedToClipboard({
    required BuildContext context,
  }) {
    showSuccess(
      context: context,
      message: 'Copied to clipboard',
      duration: const Duration(seconds: 2),
    );
  }

  static void showSaved({
    required BuildContext context,
  }) {
    showSuccess(
      context: context,
      message: 'Saved successfully',
      duration: const Duration(seconds: 2),
    );
  }

  static void showDeleted({
    required BuildContext context,
  }) {
    showSuccess(
      context: context,
      message: 'Deleted successfully',
      duration: const Duration(seconds: 2),
    );
  }

  static void showUpdated({
    required BuildContext context,
  }) {
    showSuccess(
      context: context,
      message: 'Updated successfully',
      duration: const Duration(seconds: 2),
    );
  }

  static void hideCurrent(BuildContext context) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
  }

  static void removeCurrent(BuildContext context) {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
  }

  static void clearAll(BuildContext context) {
    ScaffoldMessenger.of(context).clearSnackBars();
  }

  static void _showSnackBar({
    required BuildContext context,
    required String message,
    Color? backgroundColor,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
    double? elevation,
    ShapeBorder? shape,
    EdgeInsets? margin,
    EdgeInsets? padding,
    double? width,
    SnackBarBehavior? behavior,
  }) {
    // Hide any existing snackbar
    hideCurrent(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: backgroundColor,
        duration: duration,
        action: action,
        elevation: elevation,
        shape: shape,
        margin: margin,
        padding: padding,
        width: width,
        behavior: behavior,
      ),
    );
  }
}