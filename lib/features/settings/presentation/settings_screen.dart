import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/security/rbac.dart';
import '../../../core/state/app_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final role = ref.watch(currentRoleProvider);
    final hijri = ref.watch(hijriCalendarProvider);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: ListView(
        children: [
          Text(
            isAr
                ? 'الصلاحيات وسجل التدقيق والإعدادات'
                : 'RBAC Matrix, Audit Logs & Settings',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          Card(
            child: SwitchListTile(
              title: Text(
                isAr
                    ? 'عرض التقويم الهجري بجانب الميلادي'
                    : 'Display Hijri Calendar Alongside Gregorian',
              ),
              value: hijri,
              onChanged: (v) =>
                  ref.read(hijriCalendarProvider.notifier).state = v,
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: DataTable(
              columns: [
                DataColumn(label: Text(isAr ? 'الدور' : 'Role')),
                const DataColumn(label: Text('Payroll')),
                const DataColumn(label: Text('Lock Payroll')),
                const DataColumn(label: Text('Audit Logs')),
              ],
              rows: HrRole.values
                  .map(
                    (r) => DataRow(
                      selected: r == role,
                      cells: [
                        DataCell(Text(isAr ? r.labelAr : r.labelEn)),
                        DataCell(
                          Icon(
                            RbacPolicy.hasPermission(
                              r,
                              HrPermission.managePayroll,
                            )
                                ? Icons.check
                                : Icons.close,
                          ),
                        ),
                        DataCell(
                          Icon(
                            RbacPolicy.hasPermission(
                              r,
                              HrPermission.lockPayroll,
                            )
                                ? Icons.check
                                : Icons.close,
                          ),
                        ),
                        DataCell(
                          Icon(
                            RbacPolicy.hasPermission(
                              r,
                              HrPermission.viewAuditLogs,
                            )
                                ? Icons.check
                                : Icons.close,
                          ),
                        ),
                      ],
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
