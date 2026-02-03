import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'theme.dart';
import 'widgets.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGray,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFinancialSummary(),
            const SizedBox(height: 24),
            Text(
              'Monthly Financial Trend',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildTrendChart(),
            const SizedBox(height: 24),
            Text(
              'Consolidated Reports',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildReportList(context),
          ],
        ),
      ),
    );
  }

  Widget _buildFinancialSummary() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildKPICard('Total Income', '₹5,170', Colors.green, Icons.trending_up),
          const SizedBox(width: 12),
          _buildKPICard('Total Expenses', '₹5,927', Colors.red, Icons.trending_down),
          const SizedBox(width: 12),
          _buildKPICard('Net Profit', '-₹757', AppTheme.errorRed, Icons.currency_rupee),
        ],
      ),
    );
  }

  Widget _buildKPICard(String title, String value, Color color, IconData icon) {
    return CustomCard(
      width: 150,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 12),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(title, style: AppTheme.lightTheme.textTheme.labelSmall),
        ],
      ),
    );
  }

  Widget _buildTrendChart() {
    return CustomCard(
      height: 250,
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: const [FlSpot(0, 3), FlSpot(1, 4), FlSpot(2, 2), FlSpot(3, 5)],
              isCurved: true,
              color: Colors.green,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(show: true, color: Colors.green.withOpacity(0.1)),
            ),
            LineChartBarData(
              spots: const [FlSpot(0, 2), FlSpot(1, 3), FlSpot(2, 4), FlSpot(3, 3)],
              isCurved: true,
              color: Colors.red,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(show: true, color: Colors.red.withOpacity(0.1)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReportList(BuildContext context) {
    final reports = [
      {'title': 'Annual Financial Statement 2025', 'type': 'PDF', 'date': 'Jan 01, 2026'},
      {'title': 'Q4 Project Expense Summary', 'type': 'XLSX', 'date': 'Dec 15, 2025'},
      {'title': 'KG Mall Tax Report', 'type': 'PDF', 'date': 'Nov 30, 2025'},
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: reports.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final r = reports[index];
        return CustomCard(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(
                r['type'] == 'PDF' ? Icons.picture_as_pdf : Icons.table_chart,
                color: AppTheme.primaryBlue,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(r['title']!, style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text(r['date']!, style: AppTheme.lightTheme.textTheme.labelSmall),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.download_outlined),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Downloading ${r['title']}...')),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
