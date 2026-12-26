import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/state/app_providers.dart';

class OrgStructureScreen extends ConsumerWidget {
  const OrgStructureScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final departments = ref.watch(seededDepartmentsProvider);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isAr
                ? 'الهيكل التنظيمي والحقول المخصصة'
                : 'Organization Structure & Custom Fields',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Card(
              child: ListView.separated(
                itemCount: departments.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, i) {
                  final d = departments[i];
                  return ListTile(
                    leading: const Icon(Icons.account_tree),
                    title: Text(isAr ? d.nameAr : d.nameEn),
                    subtitle: Text(
                      '${isAr ? 'مركز التكلفة' : 'Cost Center'}: ${d.costCenter}',
                    ),
                    trailing: Text('${d.filledSeats} / ${d.headcountBudget}'),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
