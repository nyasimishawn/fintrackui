import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import '../../config/theme_config.dart';

class PieChartData {
  final String category;
  final double value;
  final Color color;

  PieChartData({
    required this.category,
    required this.value,
    required this.color,
  });
}

class PieChartWidget extends StatelessWidget {
  final List<PieChartData> data;
  final String title;
  final double height;
  final bool showLegend;
  final bool showValues;
  final LegendPosition legendPosition;

  const PieChartWidget({
    super.key,
    required this.data,
    required this.title,
    this.height = 300,
    this.showLegend = true,
    this.showValues = true,
    this.legendPosition = LegendPosition.bottom,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(ThemeConfig.spacingM),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusL),
        boxShadow: ThemeConfig.shadowSmall,
      ),
      child: Column(
        children: [
          Text(
            title,
            style: ThemeTextStyles.titleMedium(),
          ),
          const SizedBox(height: ThemeConfig.spacingM),
          Expanded(
            child: SfCircularChart(
              legend: showLegend
                  ? Legend(
                isVisible: true,
                position: legendPosition,
                overflowMode: LegendItemOverflowMode.wrap,
              )
                  : const Legend(isVisible: false),
              series: <CircularSeries>[
                DoughnutSeries<PieChartData, String>(
                  dataSource: data,
                  xValueMapper: (PieChartData data, _) => data.category,
                  yValueMapper: (PieChartData data, _) => data.value,
                  pointColorMapper: (PieChartData data, _) => data.color,
                  dataLabelMapper: (PieChartData data, _) =>
                  showValues ? '\$${data.value.toStringAsFixed(0)}' : null,
                  dataLabelSettings: const DataLabelSettings(
                    isVisible: true,
                    labelPosition: ChartDataLabelPosition.outside,
                    textStyle: TextStyle(fontSize: 12),
                  ),
                  radius: '70%',
                  innerRadius: '40%',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryPieChart extends StatelessWidget {
  final Map<String, double> categoryData;
  final String title;
  final double height;

  const CategoryPieChart({
    super.key,
    required this.categoryData,
    required this.title,
    this.height = 300,
  });

  @override
  Widget build(BuildContext context) {
    final chartData = _convertToChartData(categoryData);

    return PieChartWidget(
      data: chartData,
      title: title,
      height: height,
    );
  }

  List<PieChartData> _convertToChartData(Map<String, double> data) {
    final List<PieChartData> chartData = [];
    final colors = AppColors.chartColors;

    int colorIndex = 0;
    data.forEach((category, value) {
      if (value > 0) {
        chartData.add(PieChartData(
          category: category,
          value: value,
          color: colors[colorIndex % colors.length],
        ));
        colorIndex++;
      }
    });

    return chartData;
  }
}

class ExpensePieChart extends StatelessWidget {
  final Map<String, double> expenseData;
  final String title;

  const ExpensePieChart({
    super.key,
    required this.expenseData,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return CategoryPieChart(
      categoryData: expenseData,
      title: title,
    );
  }
}

class IncomePieChart extends StatelessWidget {
  final Map<String, double> incomeData;
  final String title;

  const IncomePieChart({
    super.key,
    required this.incomeData,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return CategoryPieChart(
      categoryData: incomeData,
      title: title,
    );
  }
}

class BudgetPieChart extends StatelessWidget {
  final double spent;
  final double remaining;
  final String title;

  const BudgetPieChart({
    super.key,
    required this.spent,
    required this.remaining,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final data = [
      PieChartData(
        category: 'Spent',
        value: spent,
        color: AppColors.expense,
      ),
      PieChartData(
        category: 'Remaining',
        value: remaining,
        color: AppColors.income,
      ),
    ];

    return PieChartWidget(
      data: data,
      title: title,
      height: 250,
      showValues: true,
    );
  }
}

class GoalProgressPieChart extends StatelessWidget {
  final double current;
  final double target;
  final String title;

  const GoalProgressPieChart({
    super.key,
    required this.current,
    required this.target,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final remaining = target - current;
    final data = [
      PieChartData(
        category: 'Saved',
        value: current,
        color: AppColors.success,
      ),
      PieChartData(
        category: 'Remaining',
        value: remaining > 0 ? remaining : 0,
        color: AppColors.surfaceVariant,
      ),
    ];

    return PieChartWidget(
      data: data,
      title: title,
      height: 250,
      showValues: true,
    );
  }
}