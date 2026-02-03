import 'package:flutter/material.dart';
import 'theme.dart';
import 'widgets.dart';

class RoleManagementScreen extends StatelessWidget {
  const RoleManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGray,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomCard(
              child: Row(
                children: [
                  Icon(Icons.shield_outlined, color: AppTheme.primaryBlue, size: 48),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Permission Management',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          'Define granular access levels for your team members.',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Available Roles',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('New Role'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildRoleList(),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleList() {
    final roles = [
      {
        'title': 'Admin',
        'permissions': ['full_access', 'manage_team', 'delete_projects'],
        'color': AppTheme.primaryBlue
      },
      {
        'title': 'Engineer',
        'permissions': ['view_projects', 'edit_phases', 'log_materials'],
        'color': Colors.purple
      },
      {
        'title': 'Accountant',
        'permissions': ['view_expenses', 'add_income', 'export_reports'],
        'color': AppTheme.accentEmerald
      },
      {
        'title': 'Contractor',
        'permissions': ['view_assigned_phases', 'upload_photos'],
        'color': Colors.orange
      },
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: roles.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final role = roles[index];
        return CustomCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    role['title'] as String,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: role['color'] as Color,
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppTheme.textLight),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: (role['permissions'] as List<String>).map((p) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      p.replaceAll('_', ' '),
                      style: const TextStyle(fontSize: 11, color: AppTheme.textMedium),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}
