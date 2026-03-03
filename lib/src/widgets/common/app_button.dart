import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/constants/app_constants.dart';
import '../../config/theme_config.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final ButtonType type;
  final ButtonSize size;
  final bool isLoading;
  final bool disabled;
  final IconData? icon;
  final double? width;
  final double? height;
  final bool fullWidth;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = ButtonType.primary,
    this.size = ButtonSize.medium,
    this.isLoading = false,
    this.disabled = false,
    this.icon,
    this.width,
    this.height,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = !disabled && !isLoading;

    return SizedBox(
      width: _getWidth(size, fullWidth, width),
      height: height ?? _getHeight(size),
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: _getButtonStyle(context, type, size, isEnabled),
        child: _buildChild(),
      ),
    );
  }

  Widget _buildChild() {
    if (isLoading) {
      return SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: _getTextColor(type, true),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: _getIconSize(size)),
          const SizedBox(width: 8),
          Text(
            text,
            style: _getTextStyle(size),
          ),
        ],
      );
    }

    return Text(
      text,
      style: _getTextStyle(size),
    );
  }

  ButtonStyle _getButtonStyle(
      BuildContext context,
      ButtonType type,
      ButtonSize size,
      bool isEnabled,
      ) {
    final colorScheme = Theme.of(context).colorScheme;

    final backgroundColor = isEnabled
        ? _getBackgroundColor(type, colorScheme)
        : Colors.grey.shade300;

    final foregroundColor = isEnabled
        ? _getTextColor(type, false)
        : Colors.grey.shade500;

    final padding = _getPadding(size);

    return ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      padding: padding,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusM),
      ),
      textStyle: _getTextStyle(size),
    );
  }

  Color _getBackgroundColor(ButtonType type, ColorScheme colorScheme) {
    switch (type) {
      case ButtonType.primary:
        return AppColors.primary;
      case ButtonType.secondary:
        return AppColors.secondary;
      case ButtonType.success:
        return AppColors.success;
      case ButtonType.warning:
        return AppColors.warning;
      case ButtonType.error:
        return AppColors.error;
      case ButtonType.outline:
        return Colors.transparent;
      case ButtonType.text:
        return Colors.transparent;
    }
  }

  Color _getTextColor(ButtonType type, bool isLoading) {
    if (isLoading) {
      return Colors.white;
    }

    switch (type) {
      case ButtonType.primary:
      case ButtonType.secondary:
      case ButtonType.success:
      case ButtonType.warning:
      case ButtonType.error:
        return Colors.white;
      case ButtonType.outline:
        return AppColors.primary;
      case ButtonType.text:
        return AppColors.primary;
    }
  }

  EdgeInsets _getPadding(ButtonSize size) {
    switch (size) {
      case ButtonSize.small:
        return const EdgeInsets.symmetric(
          horizontal: ThemeConfig.spacingM,
          vertical: ThemeConfig.spacingS,
        );
      case ButtonSize.medium:
        return const EdgeInsets.symmetric(
          horizontal: ThemeConfig.spacingL,
          vertical: ThemeConfig.spacingM,
        );
      case ButtonSize.large:
        return const EdgeInsets.symmetric(
          horizontal: ThemeConfig.spacingXL,
          vertical: ThemeConfig.spacingL,
        );
    }
  }

  double? _getWidth(ButtonSize size, bool fullWidth, double? customWidth) {
    // If custom width is provided, use it
    if (customWidth != null) return customWidth;

    // If fullWidth is true, make button take full available width
    if (fullWidth) return double.infinity;

    // Otherwise use the default size-based width
    switch (size) {
      case ButtonSize.small:
        return 120;
      case ButtonSize.medium:
        return 200;
      case ButtonSize.large:
        return double.infinity; // Large size is already full width by default
    }
  }

  double _getHeight(ButtonSize size) {
    switch (size) {
      case ButtonSize.small:
        return ThemeConfig.buttonHeightS;
      case ButtonSize.medium:
        return ThemeConfig.buttonHeightM;
      case ButtonSize.large:
        return ThemeConfig.buttonHeightL;
    }
  }

  double _getIconSize(ButtonSize size) {
    switch (size) {
      case ButtonSize.small:
        return ThemeConfig.iconSizeS;
      case ButtonSize.medium:
        return ThemeConfig.iconSizeM;
      case ButtonSize.large:
        return ThemeConfig.iconSizeL;
    }
  }

  TextStyle _getTextStyle(ButtonSize size) {
    switch (size) {
      case ButtonSize.small:
        return ThemeTextStyles.labelMedium();
      case ButtonSize.medium:
        return ThemeTextStyles.labelLarge();
      case ButtonSize.large:
        return ThemeTextStyles.titleSmall();
    }
  }
}

enum ButtonType {
  primary,
  secondary,
  success,
  warning,
  error,
  outline,
  text,
}

enum ButtonSize {
  small,
  medium,
  large,
}

// Specialized button variants

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final ButtonSize size;
  final bool isLoading;
  final bool disabled;
  final IconData? icon;
  final double? width;
  final double? height;
  final bool fullWidth;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.size = ButtonSize.medium,
    this.isLoading = false,
    this.disabled = false,
    this.icon,
    this.width,
    this.height,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: ButtonType.primary,
      size: size,
      isLoading: isLoading,
      disabled: disabled,
      icon: icon,
      width: width,
      height: height,
      fullWidth: fullWidth,
    );
  }
}

class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final ButtonSize size;
  final bool isLoading;
  final bool disabled;
  final IconData? icon;
  final double? width;
  final double? height;
  final bool fullWidth;

  const SecondaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.size = ButtonSize.medium,
    this.isLoading = false,
    this.disabled = false,
    this.icon,
    this.width,
    this.height,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: ButtonType.secondary,
      size: size,
      isLoading: isLoading,
      disabled: disabled,
      icon: icon,
      width: width,
      height: height,
      fullWidth: fullWidth,
    );
  }
}

class SuccessButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final ButtonSize size;
  final bool isLoading;
  final bool disabled;
  final IconData? icon;
  final double? width;
  final double? height;
  final bool fullWidth;

  const SuccessButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.size = ButtonSize.medium,
    this.isLoading = false,
    this.disabled = false,
    this.icon,
    this.width,
    this.height,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: ButtonType.success,
      size: size,
      isLoading: isLoading,
      disabled: disabled,
      icon: icon,
      width: width,
      height: height,
      fullWidth: fullWidth,
    );
  }
}

class DeleteButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final ButtonSize size;
  final bool isLoading;
  final bool disabled;
  final IconData? icon;
  final double? width;
  final double? height;
  final bool fullWidth;

  const DeleteButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.size = ButtonSize.medium,
    this.isLoading = false,
    this.disabled = false,
    this.icon,
    this.width,
    this.height,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: ButtonType.error,
      size: size,
      isLoading: isLoading,
      disabled: disabled,
      icon: icon,
      width: width,
      height: height,
      fullWidth: fullWidth,
    );
  }
}