import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import '../../config/theme_config.dart';

class LoadingIndicator extends StatelessWidget {
  final double size;
  final Color color;
  final double strokeWidth;
  final String? message;

  const LoadingIndicator({
    super.key,
    this.size = 40,
    this.color = AppColors.primary,
    this.strokeWidth = 4,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(color),
              strokeWidth: strokeWidth,
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: ThemeConfig.spacingM),
            Text(
              message!,
              style: ThemeTextStyles.bodyMedium(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

class PageLoadingIndicator extends StatelessWidget {
  final String message;

  const PageLoadingIndicator({
    super.key,
    this.message = 'Loading...',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const LoadingIndicator(size: 60),
            const SizedBox(height: ThemeConfig.spacingL),
            Text(
              message,
              style: ThemeTextStyles.titleMedium(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ButtonLoadingIndicator extends StatelessWidget {
  final Color color;

  const ButtonLoadingIndicator({
    super.key,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );
  }
}

class ShimmerLoading extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const ShimmerLoading({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = ThemeConfig.borderRadiusM,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    );
  }
}

class ListShimmerLoading extends StatelessWidget {
  final int itemCount;
  final bool hasLeading;

  const ListShimmerLoading({
    super.key,
    this.itemCount = 5,
    this.hasLeading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(ThemeConfig.spacingM),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: ThemeConfig.spacingM),
          padding: const EdgeInsets.all(ThemeConfig.spacingM),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusM),
            boxShadow: ThemeConfig.shadowSmall,
          ),
          child: Row(
            children: [
              if (hasLeading) ...[
                const ShimmerLoading(
                  width: 40,
                  height: 40,
                  borderRadius: ThemeConfig.borderRadiusCircle,
                ),
                const SizedBox(width: ThemeConfig.spacingM),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ShimmerLoading(
                      width: double.infinity,
                      height: 16,
                      borderRadius: ThemeConfig.borderRadiusS,
                    ),
                    const SizedBox(height: ThemeConfig.spacingS),
                    const ShimmerLoading(
                      width: 120,
                      height: 14,
                      borderRadius: ThemeConfig.borderRadiusS,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: ThemeConfig.spacingM),
              const ShimmerLoading(
                width: 60,
                height: 20,
                borderRadius: ThemeConfig.borderRadiusS,
              ),
            ],
          ),
        );
      },
    );
  }
}

class CardShimmerLoading extends StatelessWidget {
  final int itemCount;

  const CardShimmerLoading({
    super.key,
    this.itemCount = 3,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(ThemeConfig.spacingM),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: ThemeConfig.spacingM,
        mainAxisSpacing: ThemeConfig.spacingM,
        childAspectRatio: 1.2,
      ),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return Container(
          padding: const EdgeInsets.all(ThemeConfig.spacingM),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusL),
            boxShadow: ThemeConfig.shadowSmall,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ShimmerLoading(
                width: 40,
                height: 40,
                borderRadius: ThemeConfig.borderRadiusCircle,
              ),
              const SizedBox(height: ThemeConfig.spacingM),
              const ShimmerLoading(
                width: double.infinity,
                height: 16,
                borderRadius: ThemeConfig.borderRadiusS,
              ),
              const SizedBox(height: ThemeConfig.spacingS),
              const ShimmerLoading(
                width: 80,
                height: 20,
                borderRadius: ThemeConfig.borderRadiusS,
              ),
              const Spacer(),
              const ShimmerLoading(
                width: double.infinity,
                height: 12,
                borderRadius: ThemeConfig.borderRadiusS,
              ),
            ],
          ),
        );
      },
    );
  }
}