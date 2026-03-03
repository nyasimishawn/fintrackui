import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:intl/intl.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import '../../config/theme_config.dart';

class LineChartData {
  final DateTime date;
  final double value;

  LineChartData({
    required this.date,
    required this.value,
  });
}

class LineChartWidget extends StatelessWidget {
  final List<LineChartData> data;
  final String title;
  final String yAxisTitle;
  final Color lineColor;
  final double height;
  final bool showMarkers;
  final bool smoothLine;

  const LineChartWidget({
    super.key,
    required this.data,
    required this.title,
    this.yAxisTitle = 'Amount',
    this.lineColor = AppColors.primary,
    this.height = 300,
    this.showMarkers = true,
    this.smoothLine = false,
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
              primaryXAxis: DateTimeAxis(
                dateFormat: data.length > 30 ? DateFormat('MMM') : DateFormat('MMM dd'),
              ),
              primaryYAxis: NumericAxis(
                title: AxisTitle(text: yAxisTitle),
                numberFormat: NumberFormat.currency(symbol: '\$'),
              ),
              series: <CartesianSeries>[
                LineSeries<LineChartData, DateTime>(
                  dataSource: data,
                  xValueMapper: (LineChartData data, _) => data.date,
                  yValueMapper: (LineChartData data, _) => data.value,
                  color: lineColor,
                  markerSettings: MarkerSettings(
                    isVisible: showMarkers,
                    shape: DataMarkerType.circle,
                    borderWidth: 2,
                    borderColor: lineColor,
                    color: Colors.white,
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

class BalanceTrendChart extends StatelessWidget {
  final List<LineChartData> balanceData;
  final String title;

  const BalanceTrendChart({
    super.key,
    required this.balanceData,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return LineChartWidget(
      data: balanceData,
      title: title,
      yAxisTitle: 'Balance',
      lineColor: AppColors.primary,
      smoothLine: true,
    );
  }
}

class IncomeTrendChart extends StatelessWidget {
  final List<LineChartData> incomeData;
  final String title;

  const IncomeTrendChart({
    super.key,
    required this.incomeData,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return LineChartWidget(
      data: incomeData,
      title: title,
      yAxisTitle: 'Income',
      lineColor: AppColors.income,
      smoothLine: true,
    );
  }
}

class ExpenseTrendChart extends StatelessWidget {
  final List<LineChartData> expenseData;
  final String title;

  const ExpenseTrendChart({
    super.key,
    required this.expenseData,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return LineChartWidget(
      data: expenseData,
      title: title,
      yAxisTitle: 'Expense',
      lineColor: AppColors.expense,
      smoothLine: true,
    );
  }
}

class ComparisonLineChart extends StatelessWidget {
  final List<LineChartData> data1;
  final List<LineChartData> data2;
  final String title;
  final String series1Name;
  final String series2Name;
  final Color series1Color;
  final Color series2Color;

  const ComparisonLineChart({
    super.key,
    required this.data1,
    required this.data2,
    required this.title,
    required this.series1Name,
    required this.series2Name,
    this.series1Color = AppColors.income,
    this.series2Color = AppColors.expense,
  });

  @override
  Widget build(BuildContext context) {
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
              primaryXAxis: DateTimeAxis(
                dateFormat: DateFormat('MMM dd'),
              ),
              primaryYAxis: NumericAxis(
                title: const AxisTitle(text: 'Amount'),
                numberFormat: NumberFormat.currency(symbol: '\$'),
              ),
              series: <CartesianSeries>[
                LineSeries<LineChartData, DateTime>(
                  dataSource: data1,
                  xValueMapper: (LineChartData data, _) => data.date,
                  yValueMapper: (LineChartData data, _) => data.value,
                  name: series1Name,
                  color: series1Color,
                  markerSettings: const MarkerSettings(isVisible: true),
                ),
                LineSeries<LineChartData, DateTime>(
                  dataSource: data2,
                  xValueMapper: (LineChartData data, _) => data.date,
                  yValueMapper: (LineChartData data, _) => data.value,
                  name: series2Name,
                  color: series2Color,
                  markerSettings: const MarkerSettings(isVisible: true),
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
}

class BudgetProgressChart extends StatelessWidget {
  final List<LineChartData> spentData;
  final double budgetLimit;
  final String title;

  const BudgetProgressChart({
    super.key,
    required this.spentData,
    required this.budgetLimit,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    // Create budget limit data with same dates as spent data
    final budgetLimitData = spentData.map((data) =>
        LineChartData(date: data.date, value: budgetLimit)
    ).toList();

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
              primaryXAxis: DateTimeAxis(
                dateFormat: DateFormat('MMM dd'),
              ),
              primaryYAxis: NumericAxis(
                title: const AxisTitle(text: 'Amount'),
                numberFormat: NumberFormat.currency(symbol: '\$'),
              ),
              series: <CartesianSeries>[
                LineSeries<LineChartData, DateTime>(
                  dataSource: spentData,
                  xValueMapper: (LineChartData data, _) => data.date,
                  yValueMapper: (LineChartData data, _) => data.value,
                  name: 'Spent',
                  color: AppColors.expense,
                  markerSettings: const MarkerSettings(isVisible: true),
                ),
                LineSeries<LineChartData, DateTime>(
                  dataSource: budgetLimitData,
                  xValueMapper: (LineChartData data, _) => data.date,
                  yValueMapper: (LineChartData data, _) => data.value,
                  name: 'Budget Limit',
                  color: AppColors.warning,
                  dashArray: const <double>[5, 5],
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
}