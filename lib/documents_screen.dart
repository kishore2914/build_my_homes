import 'package:flutter/material.dart';
import 'theme.dart';
import 'widgets.dart';

class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGray,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStorageUsage(context),
            const SizedBox(height: 24),
            Text(
              'Document Categories',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildCategoryGrid(),
            const SizedBox(height: 24),
            Text(
              'Recent Documents',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildRecentDocuments(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppTheme.primaryBlue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildStorageUsage(BuildContext context) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Storage Usage',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                '800 MB / 1 GB',
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: 0.8,
            backgroundColor: AppTheme.backgroundGray,
            color: AppTheme.primaryBlue,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.info_outline, size: 14, color: AppTheme.textLight),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  'Free Plan: You are using 80% of your storage.',
                  style: TextStyle(fontSize: 12, color: AppTheme.textLight),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('Upgrade'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryGrid() {
    final categories = [
      {'title': 'Site Plans', 'icon': Icons.map_outlined, 'count': 12},
      {'title': 'Permits', 'icon': Icons.description_outlined, 'count': 8},
      {'title': 'HVAC Plans', 'icon': Icons.ac_unit_outlined, 'count': 5},
      {'title': 'Electrical', 'icon': Icons.electric_bolt_outlined, 'count': 7},
      {'title': 'Plumbing', 'icon': Icons.water_drop_outlined, 'count': 4},
      {'title': 'Photos', 'icon': Icons.image_outlined, 'count': 45},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.5,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final cat = categories[index];
        return CustomCard(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(cat['icon'] as IconData, color: AppTheme.primaryBlue, size: 28),
              const SizedBox(height: 8),
              Text(
                cat['title'] as String,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              Text(
                '${cat['count']} files',
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRecentDocuments() {
    final documents = [
      {'name': 'Foundation_Layout.pdf', 'date': '2 days ago', 'size': '2.4 MB'},
      {'name': 'Site_Photo_01.jpg', 'date': '3 days ago', 'size': '4.1 MB'},
      {'name': 'Electrical_Permit.pdf', 'date': '1 week ago', 'size': '1.2 MB'},
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: documents.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final doc = documents[index];
        return CustomCard(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  doc['name']!.endsWith('.pdf') ? Icons.picture_as_pdf_outlined : Icons.image_outlined,
                  color: AppTheme.primaryBlue,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doc['name']!,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '${doc['date']} • ${doc['size']}',
                      style: AppTheme.lightTheme.textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () {},
              ),
            ],
          ),
        );
      },
    );
  }
}
