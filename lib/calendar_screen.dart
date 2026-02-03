import 'package:flutter/material.dart';
import 'theme.dart';
import 'widgets.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGray,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCalendarHeader(),
            const SizedBox(height: 24),
            Text(
              'Upcoming Deadlines',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildDeadlineList(),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendarHeader() {
    return CustomCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'January 2026',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              Row(
                children: [
                  IconButton(onPressed: () {}, icon: const Icon(Icons.chevron_left)),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.chevron_right)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['S', 'M', 'T', 'W', 'T', 'F', 'S'].map((day) {
              return Text(day, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textLight));
            }).toList(),
          ),
          const SizedBox(height: 12),
          // Simple placeholder grid for calendar days
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1,
            ),
            itemCount: 31,
            itemBuilder: (context, index) {
              final day = index + 1;
              final isToday = day == 8; 
              final hasEvent = [10, 15, 22].contains(day);

              return Center(
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: isToday ? AppTheme.primaryBlue : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$day',
                          style: TextStyle(
                            color: isToday ? Colors.white : AppTheme.textDark,
                            fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                        if (hasEvent)
                          Container(
                            width: 4,
                            height: 4,
                            decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDeadlineList() {
    final deadlines = [
      {'title': 'Foundation Inspection', 'project': 'KG Mall', 'date': 'Jan 10, 2026', 'status': 'Urgent'},
      {'title': 'Material Delivery', 'project': 'Cineplex', 'date': 'Jan 15, 2026', 'status': 'Pending'},
      {'title': 'Phase 2 Completion', 'project': 'Green Valley', 'date': 'Jan 22, 2026', 'status': 'Important'},
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: deadlines.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final d = deadlines[index];
        return CustomCard(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 40,
                decoration: BoxDecoration(
                  color: _getStatusColor(d['status']!),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(d['title']!, style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text('${d['project']} • ${d['date']}', style: AppTheme.lightTheme.textTheme.labelSmall),
                  ],
                ),
              ),
              const Icon(Icons.campaign_outlined, color: AppTheme.textLight, size: 20),
            ],
          ),
        );
      },
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Urgent':
        return AppTheme.errorRed;
      case 'Pending':
        return AppTheme.warningGold;
      case 'Important':
        return AppTheme.primaryBlue;
      default:
        return AppTheme.textLight;
    }
  }
}
