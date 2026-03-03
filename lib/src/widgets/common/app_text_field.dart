import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import '../../config/theme_config.dart';

class AppTextField extends StatelessWidget {
  final String label;
  final String? hintText;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final int maxLines;
  final int? maxLength;
  final String? errorText;
  final String? helperText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onFieldSubmitted;
  final FormFieldValidator<String>? validator;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final bool autofocus;
  final bool showCounter;
  final String labelText;

  const AppTextField({
    super.key,
    required this.label,
    this.hintText,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.maxLength,
    this.errorText,
    this.helperText,
    this.prefixIcon,
    this.suffixIcon,
    this.onTap,
    this.onChanged,
    this.onSubmitted,
    this.onFieldSubmitted,
    this.validator,
    this.textInputAction,
    this.focusNode,
    this.autofocus = false,
    this.showCounter = false,
    required this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: ThemeTextStyles.labelLarge(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: ThemeConfig.spacingXS),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          enabled: enabled,
          readOnly: readOnly,
          maxLines: maxLines,
          maxLength: maxLength,
          onTap: onTap,
          onChanged: onChanged,
          onFieldSubmitted: onFieldSubmitted,
          validator: validator,
          textInputAction: textInputAction,
          focusNode: focusNode,
          autofocus: autofocus,
          decoration: InputDecoration(
            hintText: hintText,
            helperText: helperText,
            errorText: errorText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            counterText: showCounter ? null : '',
            filled: !enabled,
            fillColor: !enabled ? AppColors.surfaceVariant : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusM),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusM),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusM),
              borderSide: const BorderSide(color: AppColors.primary),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusM),
              borderSide: const BorderSide(color: AppColors.error),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusM),
              borderSide: const BorderSide(color: AppColors.borderLight),
            ),
          ),
        ),
      ],
    );
  }
}

// Specialized text field variants

class EmailTextField extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final String? errorText;
  final bool enabled;

  const EmailTextField({
    super.key,
    this.controller,
    this.onChanged,
    this.onFieldSubmitted,
    this.errorText,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: 'Email',
      hintText: 'Enter your email',
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      prefixIcon: const Icon(Icons.email_outlined),
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      errorText: errorText,
      enabled: enabled,
      textInputAction: TextInputAction.next,
      labelText: '',
    );
  }
}

class PasswordTextField extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final String? errorText;
  final bool enabled;
  final bool showVisibilityToggle;

  const PasswordTextField({
    super.key,
    this.controller,
    this.onChanged,
    this.onFieldSubmitted,
    this.errorText,
    this.enabled = true,
    this.showVisibilityToggle = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: 'Password',
      hintText: 'Enter your password',
      controller: controller,
      obscureText: true,
      prefixIcon: const Icon(Icons.lock_outline),
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      errorText: errorText,
      enabled: enabled,
      textInputAction: TextInputAction.done,
      labelText: '',
    );
  }
}

class AmountTextField extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final String? errorText;
  final bool enabled;
  final String currencySymbol;

  const AmountTextField({
    super.key,
    this.controller,
    this.onChanged,
    this.onFieldSubmitted,
    this.errorText,
    this.enabled = true,
    this.currencySymbol = '\$',
  });

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: 'Amount',
      hintText: '0.00',
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(decimal: true),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 16, right: 8),
        child: Text(
          currencySymbol,
          style: ThemeTextStyles.titleMedium(
            color: AppColors.textSecondary,
          ),
        ),
      ),
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      errorText: errorText,
      enabled: enabled,
      textInputAction: TextInputAction.next,
      labelText: '',
    );
  }
}

class SearchTextField extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final VoidCallback? onClear;
  final String hintText;

  const SearchTextField({
    super.key,
    this.controller,
    this.onChanged,
    this.onFieldSubmitted,
    this.onClear,
    this.hintText = 'Search...',
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: const Icon(Icons.search),
        suffixIcon: controller?.text.isNotEmpty == true
            ? IconButton(
          icon: const Icon(Icons.clear),
          onPressed: onClear,
        )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusL),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: AppColors.surfaceVariant,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: ThemeConfig.spacingM,
          vertical: ThemeConfig.spacingS,
        ),
      ),
    );
  }
}

class DescriptionTextField extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final String? errorText;
  final bool enabled;
  final String label;
  final String? hintText;

  const DescriptionTextField({
    super.key,
    this.controller,
    this.onChanged,
    this.onFieldSubmitted,
    this.errorText,
    this.enabled = true,
    this.label = 'Description',
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: label,
      hintText: hintText ?? 'Enter description',
      controller: controller,
      maxLines: 3,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      errorText: errorText,
      enabled: enabled,
      textInputAction: TextInputAction.next,
      labelText: '',
    );
  }
}