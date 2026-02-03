import 'package:flutter/material.dart';
import 'theme.dart';
import 'widgets.dart';
import 'models.dart';

class MaterialsScreen extends StatefulWidget {
  const MaterialsScreen({super.key});

  @override
  State<MaterialsScreen> createState() => _MaterialsScreenState();
}

class _MaterialsScreenState extends State<MaterialsScreen> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 800;
        return SingleChildScrollView(
          padding: EdgeInsets.all(isMobile ? 12 : 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Material Catalog',
                          style: TextStyle(fontSize: isMobile ? 22 : 28, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                        ),
                        if (!isMobile) const SizedBox(height: 4),
                        Text(
                          'Manage your construction materials with rates and specifications',
                          style: TextStyle(color: AppTheme.textLight, fontSize: isMobile ? 12 : 14),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    onPressed: () => _showAddMaterial(context),
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(isMobile ? 'Add' : 'Add Material'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryBlue,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 20, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildSearchBar(isMobile),
              const SizedBox(height: 24),
              _buildStatsCards(isMobile),
              const SizedBox(height: 24),
              const Text(
                'Showing 2 of 2 materials',
                style: TextStyle(color: AppTheme.textLight, fontSize: 13),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: MockData.materials.map((material) {
                  return SizedBox(
                    width: isMobile ? constraints.maxWidth - (isMobile ? 24 : 48) : (constraints.maxWidth - 64) / 2,
                    child: _buildMaterialCard(context, material),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSearchBar(bool isMobile) {
    if (isMobile) {
      return Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Search materials...',
              prefixIcon: const Icon(Icons.search, color: AppTheme.textLight),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade200)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade200)),
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              fillColor: Colors.white,
              filled: true,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                const Icon(Icons.filter_list, color: AppTheme.textLight),
                const SizedBox(width: 8),
                _buildFilterDropdown('Categories', ['Cement', 'Steel'], width: 120),
                const SizedBox(width: 8),
                _buildFilterDropdown('Suppliers', ['UltraTech', 'JSW'], width: 120),
                const SizedBox(width: 8),
                _buildFilterDropdown('Projects', ['KG Mall', 'Cineplex'], width: 120),
              ],
            ),
          ),
        ],
      );
    }
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search materials, suppliers, categories...',
                prefixIcon: const Icon(Icons.search, color: AppTheme.textLight),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade200)),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade200)),
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Icon(Icons.filter_list, color: AppTheme.textLight),
          const SizedBox(width: 12),
          Expanded(child: _buildFilterDropdown('All Categories', ['Cement', 'Steel'])),
          const SizedBox(width: 12),
          Expanded(child: _buildFilterDropdown('All Suppliers', ['UltraTech', 'JSW'])),
          const SizedBox(width: 12),
          Expanded(child: _buildFilterDropdown('All Projects', ['KG Mall', 'Cineplex'])),
        ],
      ),
    );
  }

  Widget _buildFilterDropdown(String label, List<String> items, {double? width}) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          hint: Text(label, style: const TextStyle(fontSize: 12)),
          isExpanded: true,
          items: items.map((String item) {
            return DropdownMenuItem<String>(value: item, child: Text(item, style: const TextStyle(fontSize: 12)));
          }).toList(),
          onChanged: (v) {},
        ),
      ),
    );
  }

  Widget _buildStatsCards(bool isMobile) {
    if (isMobile) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final double cardWidth = (constraints.maxWidth - 12) / 2;
          return Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              SizedBox(width: cardWidth, child: _buildStatCard('Total', '2', Icons.view_in_ar, AppTheme.primaryBlue, isMobile: true)),
              SizedBox(width: cardWidth, child: _buildStatCard('Avg Rate', '₹50.5', Icons.attach_money, AppTheme.accentEmerald, isMobile: true)),
              SizedBox(width: cardWidth, child: _buildStatCard('Cats', '1', Icons.category_outlined, AppTheme.textDark.withOpacity(0.7), isMobile: true)),
              SizedBox(width: cardWidth, child: _buildStatCard('Supps', '2', Icons.business, Colors.orange, isMobile: true)),
            ],
          );
        },
      );
    }
    return Row(
      children: [
        _buildStatCard('Total Materials', '2', Icons.view_in_ar, AppTheme.primaryBlue),
        const SizedBox(width: 16),
        _buildStatCard('Avg. Rate', '₹50.5', Icons.attach_money, AppTheme.accentEmerald),
        const SizedBox(width: 16),
        _buildStatCard('Categories', '1', Icons.category_outlined, AppTheme.textDark.withOpacity(0.7)),
        const SizedBox(width: 16),
        _buildStatCard('Suppliers', '2', Icons.business, Colors.orange),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color, {bool isMobile = false}) {
    final cardContent = Container(
      padding: EdgeInsets.all(isMobile ? 12 : 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(label, style: const TextStyle(color: AppTheme.textLight, fontSize: 11)),
                const SizedBox(height: 2),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(value, style: TextStyle(fontSize: isMobile ? 18 : 24, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: color, size: isMobile ? 18 : 24),
          ),
        ],
      ),
    );

    return isMobile ? cardContent : Expanded(child: cardContent);
  }

  Widget _buildMaterialCard(BuildContext context, MaterialItem material) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.primaryBlue.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryBlue,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.inventory_2, color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            material.name,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          Text(
                            material.description,
                            style: const TextStyle(color: AppTheme.textLight, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: Checkbox(
                        value: false,
                        onChanged: (v) {},
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.textLight.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        material.category,
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppTheme.textMedium),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '₹${material.rate.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.accentEmerald,
                          ),
                        ),
                        Text(
                          'per ${material.unit}',
                          style: const TextStyle(fontSize: 10, color: AppTheme.textLight),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Text('# ', style: TextStyle(color: AppTheme.textLight, fontWeight: FontWeight.bold)),
                    Text(
                      'Qty: ${material.quantity.toStringAsFixed(0)}',
                      style: const TextStyle(fontSize: 12, color: AppTheme.textLight),
                    ),
                    const Spacer(),
                    const Icon(Icons.person_outline, size: 14, color: AppTheme.textLight),
                    const SizedBox(width: 4),
                    Text(
                      material.supplier,
                      style: const TextStyle(fontSize: 12, color: AppTheme.textLight),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.textLight.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'Project: ${material.projectName}',
                    style: const TextStyle(fontSize: 11, color: AppTheme.textMedium),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: material.status == 'In Stock'
                        ? AppTheme.accentEmerald.withOpacity(0.1)
                        : (material.status == 'Ordered' ? AppTheme.warningGold.withOpacity(0.1) : AppTheme.accentEmerald.withOpacity(0.1)),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    material.status,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: material.status == 'In Stock'
                          ? AppTheme.accentEmerald
                          : (material.status == 'Ordered' ? AppTheme.warningGold : AppTheme.accentEmerald),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                Text(
                  'Updated ${_formatDate(material.lastUpdated)}',
                  style: const TextStyle(fontSize: 11, color: AppTheme.textLight),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.visibility_outlined, size: 18, color: AppTheme.primaryBlue),
                  onPressed: () => _showMaterialDetails(context, material),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  visualDensity: VisualDensity.compact,
                ),
                const SizedBox(width: 12),
                IconButton(
                  icon: const Icon(Icons.credit_card_outlined, size: 18, color: AppTheme.accentEmerald),
                  onPressed: () => _showEditMaterial(context, material),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  visualDensity: VisualDensity.compact,
                ),
                const SizedBox(width: 12),
                IconButton(
                  icon: const Icon(Icons.delete_outline, size: 18, color: Colors.redAccent),
                  onPressed: () {},
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _showMaterialDetails(BuildContext context, MaterialItem material) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryBlue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.inventory_2, color: Colors.white),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            material.name,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            material.description,
                            style: const TextStyle(color: AppTheme.textLight, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _buildDetailSection('Basic Information', [
                  _buildDetailRow('Category', material.category),
                  _buildDetailRow('Unit', material.unit),
                  _buildDetailRow('Supplier', material.supplier),
                  _buildDetailRow('HSN Code', material.hsnCode),
                ]),
                const SizedBox(height: 24),
                _buildDetailSection('Pricing & Quantity', [
                  _buildDetailRow('Unit Cost', '₹${material.rate.toStringAsFixed(0)}', isPrice: true),
                  _buildDetailRow('Quantity Required', '${material.quantity.toStringAsFixed(0)} ${material.unit}'),
                  _buildDetailRow('Total Cost', '₹${(material.rate * material.quantity).toStringAsFixed(0)}', isPrice: true, isTotal: true),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Text('Status ', style: TextStyle(color: AppTheme.textLight, fontSize: 13)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.accentEmerald.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          material.status,
                          style: const TextStyle(color: AppTheme.accentEmerald, fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ]),
                const SizedBox(height: 24),
                _buildDetailSection('Project Information', [
                  Text(material.projectName, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(
                    'Last updated: ${_formatDate(material.lastUpdated)}, 1:06:00 pm',
                    style: const TextStyle(color: AppTheme.textLight, fontSize: 12),
                  ),
                ], useGreyBg: true),
                const SizedBox(height: 24),
                _buildDetailSection('Specifications', [
                  Text(material.specifications, style: const TextStyle(color: AppTheme.textLight)),
                ], useGreyBg: true),
                const SizedBox(height: 24),
                _buildDetailSection('Created By', [
                  Text(material.createdBy, style: const TextStyle(fontWeight: FontWeight.bold)),
                ], useBlueBg: true),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          _showEditMaterial(context, material);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryBlue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text('Edit Material'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text('Close'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailSection(String title, List<Widget> children, {bool useGreyBg = false, bool useBlueBg = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: useGreyBg || useBlueBg ? const EdgeInsets.all(12) : EdgeInsets.zero,
          decoration: BoxDecoration(
            color: useBlueBg ? AppTheme.primaryBlue.withOpacity(0.05) : (useGreyBg ? AppTheme.textLight.withOpacity(0.05) : Colors.transparent),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isPrice = false, bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppTheme.textLight, fontSize: 13)),
          Text(
            value,
            style: TextStyle(
              fontWeight: isPrice ? FontWeight.bold : FontWeight.normal,
              color: isPrice ? (isTotal ? AppTheme.primaryBlue : AppTheme.accentEmerald) : Colors.black,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  void _showAddMaterial(BuildContext context) {
    _showMaterialForm(context, title: 'Add New Material', buttonLabel: 'Add Material');
  }

  void _showEditMaterial(BuildContext context, MaterialItem material) {
    _showMaterialForm(context, material: material, title: 'Edit Material', buttonLabel: 'Update Material');
  }

  void _showMaterialForm(BuildContext context, {MaterialItem? material, required String title, required String buttonLabel}) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.95,
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(child: _buildTextField('Material Name *', material?.name ?? '', hint: 'Enter material name')),
                    const SizedBox(width: 12),
                    Expanded(
                        child: _buildDropdownField('Category', material?.category ?? 'Cement & Concrete', ['Cement & Concrete', 'Steel', 'Plumbing'])),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildTextField('Quantity Required *', material?.quantity.toStringAsFixed(0) ?? '', hint: 'Enter quantity')),
                    const SizedBox(width: 12),
                    Expanded(child: _buildDropdownField('Unit', material?.unit ?? 'Kg', ['Kg', 'Bag', 'Unit'])),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildTextField('Unit Cost *', material?.rate.toStringAsFixed(0) ?? '', hint: 'Enter unit cost')),
                    const SizedBox(width: 12),
                    Expanded(child: _buildDropdownField('Project *', material?.projectName ?? 'Select Project', ['Select Project', 'Cineplex', 'KG Mall', 'Unknown'])),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildTextField('Supplier', material?.supplier ?? '', hint: 'Enter supplier name')),
                    const SizedBox(width: 12),
                    Expanded(child: _buildTextField('HSN Code', material?.hsnCode == 'Not Specified' ? '' : (material?.hsnCode ?? ''), hint: 'Enter HSN code')),
                  ],
                ),
                const SizedBox(height: 16),
                _buildDropdownField('Status', material?.status ?? 'In Stock', ['In Stock', 'Ordered', 'Out of Stock']),
                const SizedBox(height: 16),
                _buildTextField('Description', material?.description ?? '', hint: 'Enter material description', maxLines: 3),
                const SizedBox(height: 16),
                _buildTextField('Specifications', material?.specifications ?? '', hint: 'Enter specifications', maxLines: 3),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.grey.shade100,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('Cancel', style: TextStyle(color: AppTheme.textMedium)),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryBlue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(buttonLabel),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String initialValue, {int maxLines = 1, String? hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        TextFormField(
          initialValue: initialValue,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(String label, String value, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item, style: const TextStyle(fontSize: 14)),
                );
              }).toList(),
              onChanged: (v) {},
            ),
          ),
        ),
      ],
    );
  }
}
