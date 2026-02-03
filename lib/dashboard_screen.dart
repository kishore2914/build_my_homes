import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'theme.dart';
import 'widgets.dart';
import 'models.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.white,
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            labelColor: AppTheme.primaryBlue,
            unselectedLabelColor: AppTheme.textLight,
            indicatorColor: AppTheme.primaryBlue,
            indicatorWeight: 3,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal, fontSize: 13),
            tabs: const [
              Tab(text: 'Overview'),
              Tab(text: 'Project Analytics'),
              Tab(text: 'Financial Reports'),
              Tab(text: 'Material Tracking'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildOverviewTab(context),
              _buildAnalyticsTab(context),
              _buildReportsTab(context),
              _buildTrackingTab(context),
            ],
          ),
        ),
      ],
    );
  }

  // --- OVERVIEW TAB ---
  Widget _buildOverviewTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildKPICard('Total Projects', '2', AppTheme.primaryBlue, Icons.folder_open_outlined, '0 active'),
              const SizedBox(width: 12),
              _buildKPICard('Net Profit', '-₹757', AppTheme.errorRed, Icons.trending_down, '₹5,170 income'),
              const SizedBox(width: 12),
              _buildKPICard('Expense Ratio', '114%', AppTheme.warningGold, Icons.percent_rounded, 'High utilization'),
              const SizedBox(width: 12),
              _buildKPICard('Total Expenses', '₹5,927', AppTheme.warningGold, Icons.currency_rupee, '10 transactions'),
              const SizedBox(width: 12),
              _buildKPICard('Materials', '2', Colors.orange, Icons.inventory_2_outlined, '0 pending'),
              const SizedBox(width: 12),
              _buildKPICard('Active Phases', '0', Colors.purple, Icons.layers_outlined, '7 total phases'),

            ],
          ),
        ),
        const SizedBox(height: 24),
        CustomCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Financial Overview', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 24),
              SizedBox(
                height: 200,
                child: LineChart(_getFinancialOverviewData()),
              ),
              const SizedBox(height: 16),
              _buildChartLegend([
                {'label': 'Income', 'color': Colors.green},
                {'label': 'Expenses', 'color': Colors.red},
              ]),
            ],
          ),
        ),
        const SizedBox(height: 16),
        CustomCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Expense Categories', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: SizedBox(
                      height: 150,
                      child: PieChart(_getExpensePieData()),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildPieLegendItem('Plumbing', Colors.blue, '42.2%'),
                        _buildPieLegendItem('Transport', Colors.cyan, '27.0%'),
                        _buildPieLegendItem('Tiles & Flooring', Colors.green, '16.9%'),
                        _buildPieLegendItem('Labour', Colors.orange, '8.6%'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- ANALYTICS TAB ---
  Widget _buildAnalyticsTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CustomCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Project Performance Analytics', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 16),
              ...MockData.projects.map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Expanded(child: Text(p.title, style: const TextStyle(fontWeight: FontWeight.w500))),
                    Expanded(child: Text('${(p.progress * 100).toInt()}%', textAlign: TextAlign.center)),
                    Expanded(child: Text('₹${p.spent.toInt()}', textAlign: TextAlign.right, style: const TextStyle(fontWeight: FontWeight.bold))),
                  ],
                ),
              )),
            ],
          ),
        ),
        const SizedBox(height: 16),
        CustomCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Phase Distribution', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 24),
              SizedBox(
                height: 150,
                child: PieChart(PieChartData(
                  sections: [
                    PieChartSectionData(color: Colors.blue, value: 2, title: '2', radius: 40, titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    PieChartSectionData(color: Colors.green, value: 3, title: '3', radius: 40, titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    PieChartSectionData(color: Colors.orange, value: 2, title: '2', radius: 40, titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                )),
              ),
              const SizedBox(height: 16),
              _buildChartLegend([
                {'label': 'Not Started', 'color': Colors.blue},
                {'label': 'Completed', 'color': Colors.green},
                {'label': 'In Progress', 'color': Colors.orange},
              ]),
            ],
          ),
        ),
      ],
    );
  }

  // --- REPORTS TAB ---
  Widget _buildReportsTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildKPICard('Total Income', '₹5,170', Colors.green, Icons.trending_up, ''),
              const SizedBox(width: 12),
              _buildKPICard('Total Expenses', '₹5,927', Colors.red, Icons.trending_down, ''),
              const SizedBox(width: 12),
              _buildKPICard('Net Profit', '-₹757', AppTheme.errorRed, Icons.currency_rupee, ''),
              const SizedBox(width: 12),
              _buildKPICard('Avg Monthly', '₹1,723', Colors.blue, Icons.bar_chart, ''),
            ],
          ),
        ),
        const SizedBox(height: 24),
        CustomCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Monthly Financial Trend', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 24),
              SizedBox(
                height: 200,
                child: LineChart(_getMonthlyTrendData()),
              ),
              const SizedBox(height: 16),
              _buildChartLegend([
                {'label': 'Expenses', 'color': Colors.red},
                {'label': 'Income', 'color': Colors.green},
                {'label': 'Profit', 'color': Colors.blue},
              ]),
            ],
          ),
        ),
      ],
    );
  }

  // --- TRACKING TAB ---
  Widget _buildTrackingTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CustomCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Material Inventory Tracking', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 16),
              ...MockData.materials.map((m) => ListTile(
                title: Text(m.name),
                subtitle: Text(m.supplier),
                trailing: Text('₹${m.rate}', style: const TextStyle(fontWeight: FontWeight.bold)),
              )),
            ],
          ),
        ),
        const SizedBox(height: 16),
        CustomCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Material Status Distribution', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 24),
              SizedBox(
                height: 150,
                child: PieChart(PieChartData(
                  sections: [
                    PieChartSectionData(color: Colors.blue, value: 1, title: '1', radius: 40),
                    PieChartSectionData(color: Colors.green, value: 1, title: '1', radius: 40),
                  ],
                )),
              ),
              const SizedBox(height: 16),
              _buildChartLegend([
                {'label': 'Ordered', 'color': Colors.blue},
                {'label': 'In Stock', 'color': Colors.green},
              ]),
            ],
          ),
        ),
      ],
    );
  }

  // --- HELPER WIDGETS ---
  Widget _buildKPICard(String title, String value, Color color, IconData icon, String subtitle) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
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
          const SizedBox(height: 16),
          Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
          Text(title, style: const TextStyle(fontSize: 12, color: AppTheme.textLight)),
          if (subtitle.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(subtitle, style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w500)),
          ],
        ],
      ),
    );
  }

  Widget _buildChartLegend(List<Map<String, dynamic>> items) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: items.map((item) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: [
            Container(width: 8, height: 8, decoration: BoxDecoration(color: item['color'], shape: BoxShape.circle)),
            const SizedBox(width: 4),
            Text(item['label'], style: const TextStyle(fontSize: 10, color: AppTheme.textLight)),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildPieLegendItem(String label, Color color, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(width: 10, height: 10, color: color),
          const SizedBox(width: 8),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 11))),
          Text(value, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // --- CHART DATA ---
  LineChartData _getFinancialOverviewData() {
    return LineChartData(
      gridData: const FlGridData(show: false),
      titlesData: const FlTitlesData(show: false),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          spots: const [FlSpot(0, 1), FlSpot(2, 3), FlSpot(4, 2), FlSpot(6, 4)],
          isCurved: true,
          color: Colors.green,
          dotData: const FlDotData(show: false),
        ),
        LineChartBarData(
          spots: const [FlSpot(0, 2), FlSpot(2, 1), FlSpot(4, 3), FlSpot(6, 2)],
          isCurved: true,
          color: Colors.red,
          dotData: const FlDotData(show: false),
        ),
      ],
    );
  }

  LineChartData _getMonthlyTrendData() {
    return LineChartData(
      gridData: const FlGridData(show: false),
      titlesData: const FlTitlesData(show: false),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          spots: const [FlSpot(0, 4), FlSpot(3, 1), FlSpot(6, 2)],
          isCurved: true,
          color: Colors.red,
        ),
        LineChartBarData(
          spots: const [FlSpot(0, 3), FlSpot(3, 0.5), FlSpot(6, 2.5)],
          isCurved: true,
          color: Colors.green,
        ),
        LineChartBarData(
          spots: const [FlSpot(0, -1), FlSpot(3, -0.5), FlSpot(6, 0.5)],
          isCurved: true,
          color: Colors.blue,
        ),
      ],
    );
  }

  PieChartData _getExpensePieData() {
    return PieChartData(
      sections: [
        PieChartSectionData(color: Colors.blue, value: 42.2, showTitle: false, radius: 25),
        PieChartSectionData(color: Colors.cyan, value: 27.0, showTitle: false, radius: 25),
        PieChartSectionData(color: Colors.green, value: 16.9, showTitle: false, radius: 25),
        PieChartSectionData(color: Colors.orange, value: 8.6, showTitle: false, radius: 25),
      ],
      centerSpaceRadius: 30,
    );
  }
}
