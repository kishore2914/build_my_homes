import 'package:flutter/material.dart';
import 'theme.dart';
import 'widgets.dart';

class TeamManagementScreen extends StatelessWidget {
  const TeamManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGray,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTeamStats(),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Team Members',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('Add User'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildUserList(),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamStats() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard('Total Users', '12', Icons.groups_outlined, AppTheme.primaryBlue),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard('Admin Roles', '3', Icons.admin_panel_settings_outlined, AppTheme.accentEmerald),
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return CustomCard(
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
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text(title, style: AppTheme.lightTheme.textTheme.labelSmall),
        ],
      ),
    );
  }

  Widget _buildUserList() {
    final users = [
      {'name': 'Mathew Fedrick', 'role': 'Admin', 'email': 'mathew@example.com', 'image': 'https://i.pravatar.cc/150?u=1'},
      {'name': 'John Doe', 'role': 'Engineer', 'email': 'john@example.com', 'image': 'https://i.pravatar.cc/150?u=2'},
      {'name': 'Sarah Smith', 'role': 'Accountant', 'email': 'sarah@example.com', 'image': 'https://i.pravatar.cc/150?u=3'},
      {'name': 'Mike Ross', 'role': 'Contractor', 'email': 'mike@example.com', 'image': 'https://i.pravatar.cc/150?u=4'},
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: users.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final user = users[index];
        return CustomCard(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(user['image']!),
                radius: 20,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user['name']!,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      user['email']!,
                      style: AppTheme.lightTheme.textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getRoleColor(user['role']!).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  user['role']!,
                  style: TextStyle(
                    color: _getRoleColor(user['role']!),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.edit_outlined, size: 20),
                onPressed: () {},
              ),
            ],
          ),
        );
      },
    );
  }

  Color _getRoleColor(String role) {
    switch (role) {
      case 'Admin':
        return AppTheme.primaryBlue;
      case 'Engineer':
        return Colors.purple;
      case 'Accountant':
        return AppTheme.accentEmerald;
      case 'Contractor':
        return Colors.orange;
      default:
        return AppTheme.textLight;
    }
  }
}
