import 'package:flutter/material.dart';
import 'theme.dart';

class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.construction, size: 64, color: AppTheme.primaryBlue.withOpacity(0.5)),
            const SizedBox(height: 16),
            Text(
              '$title coming soon!',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppTheme.textMedium),
            ),
          ],
        ),
      ),
    );
  }
}
