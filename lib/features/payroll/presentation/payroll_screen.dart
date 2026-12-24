import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/security/rbac.dart';
import '../../../core/state/app_providers.dart';
import '../../../core/theme/app_theme.dart';

class PayrollScreen extends ConsumerStatefulWidget {
  const PayrollScreen({super.key});

  @override
  ConsumerState<PayrollScreen> createState() => _PayrollScreenState();
}

class _PayrollScreenState extends ConsumerState<PayrollScreen> {
  String _stage = 'Draft';

  static const _stages = ['Draft', 'Review', 'Locked', 'Disbursed'];

  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final role = ref.watch(currentRoleProvider);
    final employees = ref.watch(seededEmployeesProvider);
    final canManage = RbacPolicy.hasPermission(role, HrPermission.managePayroll);
    final canLock = RbacPolicy.hasPermission(role, HrPermission.lockPayroll);

    final gross = employees.fold<double>(
      0,
      (s, e) => s + e.baseSalary + e.allowances,
    );
    final net = employees.fold<double>(0, (s, e) => s + e.netSalary);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: ListView(
        children: [
          Row(
            children: [
              Text(
                isAr
                    ? 'الرواتب والأجور — ٢٠٢٦-١٢'
                    : 'Payroll & Compensation — 2026-12',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              Chip(label: Text(_stage)),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    '${isAr ? 'الإجمالي' : 'Gross'}: \$${gross.toStringAsFixed(0)}',
                    style:
                        AppTheme.tabular(const TextStyle(fontSize: 18)),
                  ),
                  Text(
                    '${isAr ? 'الصافي' : 'Net'}: \$${net.toStringAsFixed(0)}',
                    style:
                        AppTheme.tabular(const TextStyle(fontSize: 18)),
                  ),
                  Text(
                    '${isAr ? 'الانحراف' : 'Variance'}: +1.8%',
                    style:
                        AppTheme.tabular(const TextStyle(fontSize: 18)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: [
              for (final s in _stages)
                FilledButton.tonal(
                  onPressed: (!canManage || (s == 'Locked' && !canLock))
                      ? null
                      : () => setState(() => _stage = s),
                  child: Text(s),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
