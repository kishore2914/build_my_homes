import 'package:flutter/material.dart';
import 'theme.dart';
import 'models.dart';
import 'widgets.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final String _selectedProject = 'All Projects';
  final String _selectedTime = 'Last Month';
  bool _isCardView = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGray,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Financial Transactions', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            _buildStatsGrid(),
            const SizedBox(height: 24),
            _buildTransactionOverview(),
            const SizedBox(height: 24),
            _buildActionToolbar(),
            const SizedBox(height: 24),
            _buildFiltersAndSecondaryActions(),
            const SizedBox(height: 16),
            _buildTransactionTable(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildFinancialCard('Total Income', '₹11,852', '15 transactions', AppTheme.accentEmerald, Icons.trending_up, true)),
            const SizedBox(width: 12),
            Expanded(child: _buildFinancialCard('Total Expenses', '₹7,717', '13 transactions', AppTheme.errorRed, Icons.trending_down, false)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildFinancialCard('Net Balance', '₹4,135', 'Surplus', AppTheme.primaryBlue, Icons.account_balance_wallet, false)),
            const SizedBox(width: 12),
            Expanded(child: _buildFinancialCard('Utilization', '65.1%', 'Expense to Income Ratio', AppTheme.warningGold, Icons.pie_chart, false)),
          ],
        ),
      ],
    );
  }

  Widget _buildFinancialCard(String title, String amount, String subtitle, Color color, IconData icon, bool isSelected) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: color, width: 4)),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(5), blurRadius: 4, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(color: AppTheme.textMedium, fontSize: 13)),
              Icon(icon, color: color, size: 16),
            ],
          ),
          const SizedBox(height: 8),
          Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: AppTheme.textDark)),
          const SizedBox(height: 4),
          Text(subtitle, style: TextStyle(color: color, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildTransactionOverview() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Transaction Overview', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildCategoryList('Top Expense Categories', true)),
              const SizedBox(width: 24),
              Expanded(child: _buildCategoryList('Top Income Categories', false)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryList(String title, bool isExpense) {
  final categories = isExpense
      ? [
          {'label': 'Plumbing', 'value': '₹2,500', 'color': AppTheme.errorRed},
          {'label': 'Transport', 'value': '₹1,600', 'color': AppTheme.errorRed},
          {'label': 'Store-1', 'value': '₹1,500', 'color': AppTheme.errorRed},
          {'label': 'Tiles & Flooring', 'value': '₹1,000', 'color': AppTheme.errorRed},
          {'label': 'Labour', 'value': '₹512', 'color': AppTheme.errorRed},
          {'label': 'Materials', 'value': '₹421', 'color': AppTheme.errorRed},
          {'label': 'Vendor Payment', 'value': '₹100', 'color': AppTheme.errorRed},
        ]
      : [
          {'label': 'Lavanya', 'value': '₹5,650', 'color': AppTheme.accentEmerald},
          {'label': 'Kevin', 'value': '₹2,000', 'color': AppTheme.accentEmerald},
          {'label': 'Milestone Payment', 'value': '₹1,000', 'color': AppTheme.accentEmerald},
          {'label': 'Advance Payment', 'value': '₹1,000', 'color': AppTheme.accentEmerald},
          {'label': 'Other Income', 'value': '₹1,000', 'color': AppTheme.accentEmerald},
          {'label': 'Consultancy', 'value': '₹500', 'color': AppTheme.accentEmerald},
        ];

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: const TextStyle(color: AppTheme.textMedium, fontSize: 12, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      SizedBox(
        height: 180,
        child: SingleChildScrollView(
          child: Column(
            children: categories.map((cat) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: (cat['color'] as Color).withAlpha(15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          cat['label'] as String,
                          style: const TextStyle(fontSize: 12, color: AppTheme.textDark),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        cat['value'] as String,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: cat['color'] as Color,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    ],
  );
}

  Widget _buildActionToolbar() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _buildActionButton('Bulk Upload', Icons.cloud_upload_outlined, const Color(0xFFF16529)),
        _buildActionButton('Export', Icons.ios_share_outlined, AppTheme.accentEmerald),
        _buildActionButton('Payment Link', Icons.link, AppTheme.warningGold),
        _buildActionButton('View Links (3)', Icons.remove_red_eye_outlined, AppTheme.primaryBlue),
        const SizedBox(width: 16),
        _buildViewToggle(),
      ],
    );
  }

  Widget _buildActionButton(String label, IconData icon, Color color) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 16),
      label: Text(label, style: const TextStyle(fontSize: 12)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 0,
      ),
    );
  }

  Widget _buildViewToggle() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withAlpha(50)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildToggleItem(Icons.grid_view_rounded, 'Cards', _isCardView, () => setState(() => _isCardView = true)),
          _buildToggleItem(Icons.table_chart_rounded, 'Table', !_isCardView, () => setState(() => _isCardView = false)),
        ],
      ),
    );
  }

  Widget _buildToggleItem(IconData icon, String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryBlue : Colors.transparent,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: isSelected ? Colors.white : AppTheme.textMedium),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(fontSize: 12, color: isSelected ? Colors.white : AppTheme.textMedium, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
          ],
        ),
      ),
    );
  }

  Widget _buildFiltersAndSecondaryActions() {
    return Column(
      children: [
        Row(
          children: [
            _buildAddButton('Add Income', AppTheme.accentEmerald),
            const SizedBox(width: 8),
            _buildAddButton('Add Expense', AppTheme.errorRed),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              width: 200,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.withAlpha(50)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: AppTheme.textLight, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search...',
                        border: InputBorder.none,
                        isDense: true,
                      ),
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
            _buildSimpleFilter(['All Projects', 'KG Mall', 'Cineplex'], _selectedProject, (val) {}),
            _buildSimpleFilter(['Last Month', 'Last 7 Days', 'This Year'], _selectedTime, (val) {}),
          ],
        ),
      ],
    );
  }

  Widget _buildAddButton(String label, Color color) {
    return Expanded(
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.add, size: 16),
        label: Text(label, style: const TextStyle(fontSize: 12)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
        ),
      ),
    );
  }

  Widget _buildSimpleFilter(List<String> options, String selected, ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withAlpha(50)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selected,
          items: options.map((String val) {
            return DropdownMenuItem<String>(value: val, child: Text(val, style: const TextStyle(fontSize: 12)));
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildTransactionTable() {
    final transactions = MockData.transactions;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.withAlpha(50)),
        ),
        child: DataTable(
          headingRowColor: WidgetStateProperty.all(AppTheme.backgroundGray.withAlpha(100)),
          columns: const [
            DataColumn(label: Text('Type')),
            DataColumn(label: Text('Project')),
            DataColumn(label: Text('Phase')),
            DataColumn(label: Text('Category')),
            DataColumn(label: Text('Vendor')),
            DataColumn(label: Text('Amount')),
            DataColumn(label: Text('GST')),
            DataColumn(label: Text('Total')),
            DataColumn(label: Text('Date')),
          ],
          rows: transactions.map((tx) {
            return DataRow(cells: [
              DataCell(_buildStatusBadge(tx.isIncome ? 'Income' : 'Expense')),
              DataCell(Text(tx.projectTitle)),
              DataCell(Text(tx.phaseTitle)),
              DataCell(Text(tx.category)),
              DataCell(Text(tx.vendor)),
              DataCell(Text('₹${tx.amount.toInt()}')),
              DataCell(Text(tx.gstAmount > 0 ? '₹${tx.gstAmount.toInt()}' : 'No GST')),
              DataCell(Text('₹${(tx.amount + tx.gstAmount).toInt()}', style: const TextStyle(fontWeight: FontWeight.bold))),
              DataCell(Text('${tx.date.day}/${tx.date.month}/${tx.date.year}')),
            ]);
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    final color = status == 'Income' ? AppTheme.accentEmerald : AppTheme.errorRed;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: color.withAlpha(20), borderRadius: BorderRadius.circular(4)),
      child: Text(status, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }
}
