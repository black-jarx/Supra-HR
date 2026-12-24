import 'package:flutter/material.dart';

class PerformanceScreen extends StatelessWidget {
  const PerformanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isAr
                ? 'الأداء والأهداف والوثائق'
                : 'Performance, OKRs & Policy Library',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          const Card(
            child: ListTile(
              leading: Icon(Icons.policy),
              title: Text('Code of Conduct & Bilingual HR Handbook (v2026)'),
              subtitle: Text('Acknowledgments: 94% complete'),
              trailing: Chip(label: Text('Active')),
            ),
          ),
        ],
      ),
    );
  }
}
