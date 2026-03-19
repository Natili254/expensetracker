import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../models/app_models.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({
    super.key,
    required this.income,
    required this.expense,
    required this.txns,
  });

  final double income;
  final double expense;
  final List<Txn> txns;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Reports',
            style: TextStyle(fontSize: 42, fontWeight: FontWeight.w800),
          ),
          const Text(
            'Analyze your spending habits',
            style: TextStyle(fontSize: 28, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _simpleMoneyCard('Total Income', income, const Color(0xFF16A34A)),
              _simpleMoneyCard('Total Expenses', expense, const Color(0xFFDC2626)),
              _simpleMoneyCard(
                'Net Savings',
                income - expense,
                const Color(0xFF2563EB),
              ),
            ],
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final stacked = constraints.maxWidth < 1100;
              final months = _lastSixMonths();
              final expensePoints = _seriesFor(months, incomeSeries: false);
              final incomePoints = _seriesFor(months, incomeSeries: true);

              if (stacked) {
                return Column(
                  children: [
                    _chartCard(
                      title: 'Expenses by Month',
                      child: _monthlyExpenseBars(
                        months: months,
                        expenseSeries: expensePoints,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _chartCard(
                      title: 'Spending Trend',
                      child: _incomeExpenseTrend(
                        months: months,
                        incomeSeries: incomePoints,
                        expenseSeries: expensePoints,
                      ),
                    ),
                  ],
                );
              }
              return Row(
                children: [
                  Expanded(
                    child: _chartCard(
                      title: 'Expenses by Month',
                      child: _monthlyExpenseBars(
                        months: months,
                        expenseSeries: expensePoints,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _chartCard(
                      title: 'Spending Trend',
                      child: _incomeExpenseTrend(
                        months: months,
                        incomeSeries: incomePoints,
                        expenseSeries: expensePoints,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _simpleMoneyCard(String title, double amount, Color color) {
    return SizedBox(
      width: 320,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Color(0xFF64748B))),
              const SizedBox(height: 8),
              Text(
                '\$${amount.toStringAsFixed(2)}',
                style: TextStyle(
                  color: color,
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<DateTime> _lastSixMonths() {
    final now = DateTime.now();
    return List.generate(6, (index) {
      final date = DateTime(now.year, now.month - (5 - index), 1);
      return DateTime(date.year, date.month, 1);
    });
  }

  List<double> _seriesFor(List<DateTime> months, {required bool incomeSeries}) {
    return months.map((monthStart) {
      return txns
          .where(
            (t) =>
                t.date.year == monthStart.year &&
                t.date.month == monthStart.month &&
                t.isIncome == incomeSeries,
          )
          .fold<double>(0, (sum, t) => sum + t.amount);
    }).toList();
  }

  Widget _chartCard({required String title, required Widget child}) {
    return Card(
      child: SizedBox(
        height: 420,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 18),
              Expanded(child: child),
            ],
          ),
        ),
      ),
    );
  }

  Widget _monthlyExpenseBars({
    required List<DateTime> months,
    required List<double> expenseSeries,
  }) {
    final maxY = _maxValue(expenseSeries);
    if (maxY == 0) {
      return const Center(
        child: Text(
          'No expenses in this period',
          style: TextStyle(color: Color(0xFF94A3B8), fontSize: 24),
        ),
      );
    }

    return BarChart(
      BarChartData(
        maxY: maxY * 1.2,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: (maxY * 1.2) / 4,
          getDrawingHorizontalLine: (value) =>
              const FlLine(color: Color(0xFFE2E8F0), strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: (maxY * 1.2) / 4,
              reservedSize: 48,
              getTitlesWidget: (value, meta) {
                return Text(
                  value == 0 ? '0' : value.toStringAsFixed(0),
                  style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 11),
                );
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                final i = value.toInt();
                if (i < 0 || i >= months.length) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    DateFormat('MMM').format(months[i]),
                    style:
                        const TextStyle(color: Color(0xFF94A3B8), fontSize: 11),
                  ),
                );
              },
            ),
          ),
        ),
        barGroups: List.generate(
          expenseSeries.length,
          (i) => BarChartGroupData(
            x: i,
            barRods: [
              BarChartRodData(
                toY: expenseSeries[i],
                width: 20,
                borderRadius: BorderRadius.circular(6),
                color: const Color(0xFFEF4444),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _incomeExpenseTrend({
    required List<DateTime> months,
    required List<double> incomeSeries,
    required List<double> expenseSeries,
  }) {
    final maxY = _maxValue([...incomeSeries, ...expenseSeries]);
    if (maxY == 0) {
      return const Center(
        child: Text(
          'No trend data available',
          style: TextStyle(color: Color(0xFF94A3B8), fontSize: 24),
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: LineChart(
            LineChartData(
              maxY: maxY * 1.2,
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: (maxY * 1.2) / 4,
                getDrawingHorizontalLine: (value) =>
                    const FlLine(color: Color(0xFFE2E8F0), strokeWidth: 1),
              ),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                topTitles:
                    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles:
                    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: (maxY * 1.2) / 4,
                    reservedSize: 48,
                    getTitlesWidget: (value, meta) {
                      return Text(
                        value == 0 ? '0' : value.toStringAsFixed(0),
                        style:
                            const TextStyle(color: Color(0xFF94A3B8), fontSize: 11),
                      );
                    },
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      final i = value.toInt();
                      if (i < 0 || i >= months.length) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          DateFormat('MMM').format(months[i]),
                          style: const TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 11,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              lineBarsData: [
                LineChartBarData(
                  spots: List.generate(
                    incomeSeries.length,
                    (i) => FlSpot(i.toDouble(), incomeSeries[i]),
                  ),
                  isCurved: true,
                  color: const Color(0xFF16A34A),
                  barWidth: 3,
                  dotData: const FlDotData(show: false),
                ),
                LineChartBarData(
                  spots: List.generate(
                    expenseSeries.length,
                    (i) => FlSpot(i.toDouble(), expenseSeries[i]),
                  ),
                  isCurved: true,
                  color: const Color(0xFFEF4444),
                  barWidth: 3,
                  dotData: const FlDotData(show: false),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _LegendDot(color: Color(0xFF16A34A), label: 'Income'),
            SizedBox(width: 18),
            _LegendDot(color: Color(0xFFEF4444), label: 'Expense'),
          ],
        ),
      ],
    );
  }

  double _maxValue(List<double> values) {
    if (values.isEmpty) {
      return 0;
    }
    final max = values.reduce((a, b) => a > b ? a : b);
    return max < 10 ? 10 : max;
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 14, height: 14, color: color),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
