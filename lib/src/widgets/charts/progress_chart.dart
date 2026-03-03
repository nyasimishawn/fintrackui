import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import '../../config/theme_config.dart';

class ProgressChart extends StatelessWidget {
  final double progress;
  final double total;
  final String title;
  final Color progressColor;
  final Color backgroundColor;
  final double height;
  final bool showPercentage;
  final bool showValues;

  const ProgressChart({
    super.key,
    required this.progress,
    required this.total,
    required this.title,
    this.progressColor = AppColors.primary,
    this.backgroundColor = AppColors.surfaceVariant,
    this.height = 120,
    this.showPercentage = true,
    this.showValues = true,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = total > 0 ? (progress / total) : 0;
    final percentageText = '${(percentage * 100).toStringAsFixed(1)}%';

    return Container(
      height: height,
      padding: const EdgeInsets.all(ThemeConfig.spacingM),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusL),
        boxShadow: ThemeConfig.shadowSmall,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: ThemeTextStyles.titleMedium(),
          ),
          const SizedBox(height: ThemeConfig.spacingM),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      // Background
                      Container(
                        height: double.infinity,
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusM),
                        ),
                      ),
                      // Progress
                      FractionallySizedBox(
                        widthFactor: percentage.clamp(0.0, 1.0).toDouble(),
                        child: Container(
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: progressColor,
                            borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusM),
                          ),
                        ),
                      ),
                      // Progress text
                      if (showPercentage)
                        Center(
                          child: Text(
                            percentageText,
                            style: ThemeTextStyles.titleLarge(
                              color: percentage > 0.5 ? Colors.white : AppColors.textPrimary,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                if (showValues) ...[
                  const SizedBox(width: ThemeConfig.spacingM),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '\$${progress.toStringAsFixed(2)}',
                        style: ThemeTextStyles.titleMedium(),
                      ),
                      Text(
                        'of \$${total.toStringAsFixed(2)}',
                        style: ThemeTextStyles.bodySmall(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BudgetProgressChart extends StatelessWidget {
  final double spent;
  final double budget;
  final String title;

  const BudgetProgressChart({
    super.key,
    required this.spent,
    required this.budget,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final progressColor = spent > budget ? AppColors.error : AppColors.primary;

    return ProgressChart(
      progress: spent,
      total: budget,
      title: title,
      progressColor: progressColor,
      showPercentage: true,
      showValues: true,
    );
  }
}

class GoalProgressChart extends StatelessWidget {
  final double saved;
  final double target;
  final String title;

  const GoalProgressChart({
    super.key,
    required this.saved,
    required this.target,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return ProgressChart(
      progress: saved,
      total: target,
      title: title,
      progressColor: AppColors.success,
      showPercentage: true,
      showValues: true,
    );
  }
}

class CircularProgressChart extends StatelessWidget {
  final double progress;
  final double total;
  final String title;
  final Color progressColor;
  final double size;
  final bool showPercentage;

  const CircularProgressChart({
    super.key,
    required this.progress,
    required this.total,
    required this.title,
    this.progressColor = AppColors.primary,
    this.size = 100,
    this.showPercentage = true,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = total > 0 ? (progress / total) : 0;
    final percentageText = '${(percentage * 100).toStringAsFixed(0)}%';

    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(ThemeConfig.spacingM),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusL),
        boxShadow: ThemeConfig.shadowSmall,
      ),
      child: Stack(
        children: [
          // Background circle
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.surfaceVariant,
                width: 8,
              ),
            ),
          ),
          // Progress circle
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: progressColor,
                width: 8,
              ),
            ),
            child: FractionallySizedBox(
              widthFactor: 1.0,
              heightFactor: percentage.clamp(0.0, 1.0).toDouble(),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: progressColor,
                ),
              ),
            ),
          ),
          // Percentage text
          if (showPercentage)
            Center(
              child: Text(
                percentageText,
                style: ThemeTextStyles.titleMedium(),
              ),
            ),
        ],
      ),
    );
  }
}

class MultiProgressChart extends StatelessWidget {
  final List<ProgressSegment> segments;
  final String title;
  final double height;

  const MultiProgressChart({
    super.key,
    required this.segments,
    required this.title,
    this.height = 120,
  });

  @override
  Widget build(BuildContext context) {
    final total = segments.fold(0.0, (sum, segment) => sum + segment.value);

    return Container(
      height: height,
      padding: const EdgeInsets.all(ThemeConfig.spacingM),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusL),
        boxShadow: ThemeConfig.shadowSmall,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: ThemeTextStyles.titleMedium(),
          ),
          const SizedBox(height: ThemeConfig.spacingM),
          Expanded(
            child: Row(
              children: segments.map((segment) {
                final widthFactor = total > 0 ? segment.value / total : 0;
                return Expanded(
                  flex: (widthFactor * 100).round(),
                  child: Container(
                    margin: const EdgeInsets.only(right: 2),
                    decoration: BoxDecoration(
                      color: segment.color,
                      borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusS),
                    ),
                    child: Center(
                      child: Text(
                        '${(widthFactor * 100).toStringAsFixed(0)}%',
                        style: ThemeTextStyles.labelSmall(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: ThemeConfig.spacingS),
          Wrap(
            spacing: ThemeConfig.spacingM,
            runSpacing: ThemeConfig.spacingS,
            children: segments.map((segment) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: segment.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: ThemeConfig.spacingXS),
                  Text(
                    segment.label,
                    style: ThemeTextStyles.bodySmall(),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class ProgressSegment {
  final String label;
  final double value;
  final Color color;

  ProgressSegment({
    required this.label,
    required this.value,
    required this.color,
  });
}