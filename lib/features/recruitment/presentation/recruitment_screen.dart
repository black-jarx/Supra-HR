import 'package:flutter/material.dart';

class RecruitmentScreen extends StatelessWidget {
  const RecruitmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isAr ? 'التوظيف والتهيئة (ATS Lite)' : 'Recruitment & Onboarding (ATS Lite)',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          const Card(
            child: ListTile(
              leading: Icon(Icons.work),
              title: Text('Senior Flutter Desktop Engineer'),
              subtitle: Text(
                'Pipeline: Applied (12) · Interview (4) · Offer (1)',
              ),
              trailing: Chip(label: Text('Open')),
            ),
          ),
        ],
      ),
    );
  }
}
