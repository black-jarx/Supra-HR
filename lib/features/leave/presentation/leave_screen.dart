import 'package:flutter/material.dart';

class LeaveScreen extends StatelessWidget {
  const LeaveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isAr ? 'إدارة الإجازات والغياب' : 'Leave & Absence Management',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.event_available),
              title: Text(
                isAr
                    ? 'نادية الخالد — إجازة سنوية'
                    : 'Nadia Al-Khaled — Annual Leave',
              ),
              subtitle: const Text('2026-12-20 to 2026-12-30 (10 days)'),
              trailing: const Chip(label: Text('Approved')),
            ),
          ),
        ],
      ),
    );
  }
}
