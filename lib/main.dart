import 'package:flutter/material.dart';
import 'theme.dart';
import 'login_screen.dart';
import 'dashboard_screen.dart';
import 'projects_screen.dart';
import 'phases_screen.dart';
import 'materials_screen.dart';
import 'expenses_screen.dart';
import 'documents_screen.dart';
import 'team_management_screen.dart';
import 'role_management_screen.dart';
import 'reports_screen.dart';
import 'calendar_screen.dart';
import 'settings_screen.dart';






void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BuildMyHomes',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  static const List<String> _titles = [
    'Dashboard',
    'Projects',
    'Phases',
    'Materials',
    'Expenses',
    'Reports',
    'Calendar',
    'Document Archive',
    'Users',
    'Role Management',
    'Settings',
  ];



  final List<Widget> _screens = [
    const DashboardScreen(),
    const ProjectsScreen(),
    const PhasesScreen(),
    const MaterialsScreen(),
    const ExpensesScreen(),
    const ReportsScreen(),
    const CalendarScreen(),
    const DocumentsScreen(),

    const TeamManagementScreen(),
    const RoleManagementScreen(),
    const SettingsScreen(),
  ];




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_outlined),
            onPressed: () {},
          ),
          const CircleAvatar(
            radius: 16,
            backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=mathew'),
          ),
          const SizedBox(width: 16),
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              currentAccountPicture: const CircleAvatar(
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=mathew'),
              ),
              accountName: const Text('Mathew Fedrick'),
              accountEmail: const Text('mathewfedrick04@gmail.com'),
              decoration: const BoxDecoration(color: AppTheme.primaryBlue),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildDrawerItem(0, Icons.dashboard_outlined, 'Dashboard'),
                  _buildDrawerItem(1, Icons.assignment_outlined, 'Projects'),
                  _buildDrawerItem(2, Icons.layers_outlined, 'Phases'),
                  _buildDrawerItem(3, Icons.inventory_2_outlined, 'Materials'),
                  _buildDrawerItem(4, Icons.account_balance_wallet_outlined, 'Expenses'),
                  const Divider(),
                  _buildDrawerItem(5, Icons.bar_chart_outlined, 'Reports'),
                  _buildDrawerItem(6, Icons.calendar_month_outlined, 'Calendar'),
                  _buildDrawerItem(7, Icons.folder_open_outlined, 'Document Archive'),
                  _buildDrawerItem(8, Icons.people_outline, 'Users'),
                  _buildDrawerItem(9, Icons.admin_panel_settings_outlined, 'Role Management'),
                  _buildDrawerItem(10, Icons.settings_outlined, 'Settings'),
                ],
              ),
            ),
          ],
        ),
      ),
      body: _screens[_selectedIndex],
    );
  }

  Widget _buildDrawerItem(int index, IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: _selectedIndex == index ? AppTheme.primaryBlue : AppTheme.textMedium),
      title: Text(
        title,
        style: TextStyle(
          color: _selectedIndex == index ? AppTheme.primaryBlue : AppTheme.textDark,
          fontWeight: _selectedIndex == index ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: _selectedIndex == index,
      onTap: () {
        setState(() => _selectedIndex = index);
        Navigator.pop(context);
      },
    );
  }
}

