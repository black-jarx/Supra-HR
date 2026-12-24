import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/state/app_providers.dart';
import '../../../core/theme/app_theme.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final employees = ref.watch(seededEmployeesProvider);
    final departments = ref.watch(seededDepartmentsProvider);

    final totalPayroll = employees.fold<double>(
      0,
      (sum, e) => sum + e.netSalary,
    );

    return Padding(
      padding: const EdgeInsets.all(20),
      child: ListView(
        children: [
          Text(
            isAr ? 'لوحة القيادة التنفيذية' : 'Executive & HR Dashboard',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _KpiCard(
                title: isAr ? 'إجمالي الموظفين' : 'Headcount',
                value: '${employees.length}',
                icon: Icons.people,
              ),
              _KpiCard(
                title: isAr ? 'العقود النشطة' : 'Active Contracts',
                value: '${employees.where((e) => e.status == 'Active').length}',
                icon: Icons.verified_user,
              ),
              _KpiCard(
                title: isAr ? 'نسبة الحضور' : 'Attendance Rate',
                value: '96.4%',
                icon: Icons.schedule,
              ),
              _KpiCard(
                title: isAr ? 'الموافقات المعلقة' : 'Pending Approvals',
                value: '3',
                icon: Icons.pending_actions,
              ),
              _KpiCard(
                title: isAr ? 'الرواتب الشهرية' : 'Monthly Payroll Burn',
                value: '\$${totalPayroll.toStringAsFixed(0)}',
                icon: Icons.payments,
              ),
            ],
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isAr
                        ? 'توزيع الموظفين حسب الأقسام'
                        : 'Headcount by Department',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  for (final d in departments) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(isAr ? d.nameAr : d.nameEn),
                        Text(
                          '${d.filledSeats} / ${d.headcountBudget}',
                          style: AppTheme.tabular(
                            const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(
                      value: d.filledSeats / d.headcountBudget,
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _KpiCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 230,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title, style: Theme.of(context).textTheme.bodyMedium),
                  Icon(icon, size: 20),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                value,
                style: AppTheme.tabular(
                  Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
