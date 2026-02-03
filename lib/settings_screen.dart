import 'package:flutter/material.dart';
import 'theme.dart';
import 'widgets.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGray,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Company Profile'),
            CustomCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const CustomTextField(label: 'Company Name', hintText: 'BuildMyHomes'),
                  const SizedBox(height: 16),
                  const CustomTextField(label: 'Company Email', hintText: 'contact@buildmyhomes.in'),
                  const SizedBox(height: 16),
                  PrimaryButton(text: 'Save Profile', onPressed: () {}),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSectionHeader('Branding'),
            CustomCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  ListTile(
                    title: const Text('Company Logo'),
                    trailing: const CircleAvatar(backgroundColor: AppTheme.primaryBlue, radius: 16, child: Icon(Icons.business, color: Colors.white, size: 16)),
                    onTap: () {},
                  ),
                  const Divider(),
                  ListTile(
                    title: const Text('Primary Color'),
                    trailing: Container(width: 24, height: 24, color: AppTheme.primaryBlue),
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSectionHeader('Notifications'),
            CustomCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                   _buildToggleItem('Email Notifications', true),
                   _buildToggleItem('Push Notifications', true),
                   _buildToggleItem('Project Updates', false),
                ],
              ),
            ),
            const SizedBox(height: 48),
            PrimaryButton(
              text: 'Logout',
              color: AppTheme.errorRed,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.textMedium),
      ),
    );
  }

  Widget _buildToggleItem(String title, bool value) {
    return SwitchListTile(
      title: Text(title, style: const TextStyle(fontSize: 14)),
      value: value,
      onChanged: (val) {},
      activeColor: AppTheme.primaryBlue,
    );
  }
}
