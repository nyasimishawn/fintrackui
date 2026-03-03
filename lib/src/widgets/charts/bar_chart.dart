/*import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:intl/intl.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import '../../config/theme_config.dart';

class BarChartData {
  final String label;
  final double value;
  final Color color;

  BarChartData({
    required this.label,
    required this.value,
    required this.color,
  });
}

class BarChartWidget extends StatelessWidget {
  final List<BarChartData> data;
  final String title;
  final String yAxisTitle;
  final double height;
  final bool isVertical;
  final bool showGridLines;

  const BarChartWidget({
    super.key,
    required this.data,
    required this.title,
    this.yAxisTitle = 'Amount',
    this.height = 300,
    this.isVertical = true,
    this.showGridLines = true,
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
            child: SfCartesianChart(
              primaryXAxis: CategoryAxis(
                labelRotation: data.length > 6 ? -45 : 0,
              ),
              primaryYAxis: NumericAxis(
                title: AxisTitle(text: yAxisTitle),
                numberFormat: NumberFormat.currency(symbol: '\$'),
              ),
              series: <CartesianSeries>[
                ColumnSeries<BarChartData, String>(
                  dataSource: data,
                  xValueMapper: (BarChartData data, _) => data.label,
                  yValueMapper: (BarChartData data, _) => data.value,
                  pointColorMapper: (BarChartData data, _) => data.color,
                  dataLabelSettings: const DataLabelSettings(
                    isVisible: true,
                    labelAlignment: ChartDataLabelAlignment.outer,
                  ),
                ),
              ],
              tooltipBehavior: TooltipBehavior(enable: true),
            ),
          ),
        ],
      ),
    );
  }
}

class MonthlyBarChart extends StatelessWidget {
  final Map<String, double> monthlyData;
  final String title;
  final Color barColor;

  const MonthlyBarChart({
    super.key,
    required this.monthlyData,
    required this.title,
    this.barColor = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    final chartData = _convertToChartData(monthlyData, barColor);

    return BarChartWidget(
      data: chartData,
      title: title,
      yAxisTitle: 'Amount',
    );
  }

  List<BarChartData> _convertToChartData(
      Map<String, double> data,
      Color color,
      ) {
    return data.entries.map((entry) {
      return BarChartData(
        label: entry.key,
        value: entry.value,
        color: color,
      );
    }).toList();
  }
}

class IncomeExpenseBarChart extends StatelessWidget {
  final Map<String, double> incomeData;
  final Map<String, double> expenseData;
  final String title;

  const IncomeExpenseBarChart({
    super.key,
    required this.incomeData,
    required this.expenseData,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    // Convert Map to List of BarChartData for proper typing
    final incomeChartData = _convertToChartData(incomeData, AppColors.income);
    final expenseChartData = _convertToChartData(expenseData, AppColors.expense);

    return Container(
      height: 350,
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
            child: SfCartesianChart(
              primaryXAxis: const CategoryAxis(),
              primaryYAxis: NumericAxis(
                title: const AxisTitle(text: 'Amount'),
                numberFormat: NumberFormat.currency(symbol: '\$'),
              ),
              series: <CartesianSeries>[
                ColumnSeries<BarChartData, String>(
                  dataSource: incomeChartData,
                  xValueMapper: (BarChartData data, _) => data.label,
                  yValueMapper: (BarChartData data, _) => data.value,
                  name: 'Income',
                  color: AppColors.income,
                ),
                ColumnSeries<BarChartData, String>(
                  dataSource: expenseChartData,
                  xValueMapper: (BarChartData data, _) => data.label,
                  yValueMapper: (BarChartData data, _) => data.value,
                  name: 'Expense',
                  color: AppColors.expense,
                ),
              ],
              legend: const Legend(
                isVisible: true,
                position: LegendPosition.bottom,
              ),
              tooltipBehavior: TooltipBehavior(enable: true),
            ),
          ),
        ],
      ),
    );
  }

  List<BarChartData> _convertToChartData(Map<String, double> data, Color color) {
    return data.entries.map((entry) {
      return BarChartData(
        label: entry.key,
        value: entry.value,
        color: color,
      );
    }).toList();
  }
}

class CategorySpendingBarChart extends StatelessWidget {
  final Map<String, double> categorySpending;
  final String title;

  const CategorySpendingBarChart({
    super.key,
    required this.categorySpending,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final chartData = _convertToChartData(categorySpending);

    return BarChartWidget(
      data: chartData,
      title: title,
      yAxisTitle: 'Spent',
    );
  }

  List<BarChartData> _convertToChartData(Map<String, double> data) {
    final List<BarChartData> chartData = [];
    final colors = AppColors.chartColors;

    int colorIndex = 0;
    data.forEach((category, amount) {
      if (amount > 0) {
        chartData.add(BarChartData(
          label: category,
          value: amount,
          color: colors[colorIndex % colors.length],
        ));
        colorIndex++;
      }
    });

    // Sort by value descending
    chartData.sort((a, b) => b.value.compareTo(a.value));

    return chartData;
  }
}

class HorizontalBarChart extends StatelessWidget {
  final List<BarChartData> data;
  final String title;

  const HorizontalBarChart({
    super.key,
    required this.data,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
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
            child: SfCartesianChart(
              primaryXAxis: NumericAxis(
                numberFormat: NumberFormat.currency(symbol: '\$'),
              ),
              primaryYAxis: const CategoryAxis(),
              series: <CartesianSeries>[
                BarSeries<BarChartData, String>(
                  dataSource: data,
                  xValueMapper: (BarChartData data, _) => data.value,
                  yValueMapper: (BarChartData data, _) => data.label,
                  pointColorMapper: (BarChartData data, _) => data.color,
                  dataLabelSettings: DataLabelSettings(
                    isVisible: true,
                    labelPosition: ChartDataLabelPosition.outer,
                  ),
                ),
              ],
              tooltipBehavior: TooltipBehavior(enable: true),
            ),
          ),
        ],
      ),
    );
  }
}*/