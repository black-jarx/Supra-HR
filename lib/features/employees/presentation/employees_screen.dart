import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/search/arabic_normalizer.dart';
import '../../../core/security/rbac.dart';
import '../../../core/state/app_providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/models/hr_models.dart';

class EmployeesScreen extends ConsumerStatefulWidget {
  final String initialQuery;
  const EmployeesScreen({super.key, this.initialQuery = ''});

  @override
  ConsumerState<EmployeesScreen> createState() => _EmployeesScreenState();
}

class _EmployeesScreenState extends ConsumerState<EmployeesScreen> {
  late final TextEditingController _searchController;
  String _statusFilter = 'All';
  Employee? _selected;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final role = ref.watch(currentRoleProvider);
    final density = ref.watch(densityProvider);
    final employees = ref.watch(seededEmployeesProvider);

    final query = _searchController.text.trim();
    final filtered = employees.where((e) {
      if (_statusFilter != 'All' && e.status != _statusFilter) return false;
      if (query.isEmpty) return true;
      final hay =
          '${e.code} ${e.nameEn} ${e.nameAr} ${e.email} ${e.departmentEn} ${e.departmentAr}';
      return ArabicSearchNormalizer.fuzzyScore(query, hay) > 0;
    }).toList();

    final canViewComp = RbacPolicy.hasPermission(
      role,
      HrPermission.viewCompensation,
    );

    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      isAr ? 'دليل الموظفين' : 'Employee Directory',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const Spacer(),
                    DropdownButton<String>(
                      value: _statusFilter,
                      items: const [
                        DropdownMenuItem(value: 'All', child: Text('All')),
                        DropdownMenuItem(
                          value: 'Active',
                          child: Text('Active'),
                        ),
                        DropdownMenuItem(
                          value: 'Probation',
                          child: Text('Probation'),
                        ),
                        DropdownMenuItem(
                          value: 'On Leave',
                          child: Text('On Leave'),
                        ),
                      ],
                      onChanged: (v) =>
                          setState(() => _statusFilter = v ?? 'All'),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 260,
                      child: TextField(
                        controller: _searchController,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search),
                          hintText: isAr
                              ? 'بحث بالاسم أو الرمز...'
                              : 'Search name or code...',
                          isDense: true,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: Card(
                    child: ListView.separated(
                      itemCount: filtered.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final emp = filtered[index];
                        return SizedBox(
                          height: AppTheme.rowHeight(density) + 12,
                          child: ListTile(
                            selected: _selected?.id == emp.id,
                            leading: CircleAvatar(
                              child: Text(emp.code.split('-').last),
                            ),
                            title: Text(isAr ? emp.nameAr : emp.nameEn),
                            subtitle: Text(
                              '${emp.code} · ${isAr ? emp.titleAr : emp.titleEn} · ${isAr ? emp.departmentAr : emp.departmentEn}',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (canViewComp)
                                  Text(
                                    '\$${emp.netSalary.toStringAsFixed(0)}',
                                    style: AppTheme.tabular(
                                      const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                const SizedBox(width: 12),
                                Chip(label: Text(emp.status)),
                              ],
                            ),
                            onTap: () => setState(() => _selected = emp),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_selected != null) ...[
          const VerticalDivider(width: 1),
          SizedBox(
            width: 380,
            child: DefaultTabController(
              length: 4,
              child: Column(
                children: [
                  ListTile(
                    title: Text(isAr ? _selected!.nameAr : _selected!.nameEn),
                    subtitle: Text(_selected!.email),
                    trailing: IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => setState(() => _selected = null),
                    ),
                  ),
                  TabBar(
                    isScrollable: true,
                    tabs: [
                      Tab(text: isAr ? 'نظرة عامة' : 'Overview'),
                      Tab(text: isAr ? 'الرواتب' : 'Compensation'),
                      Tab(text: isAr ? 'حقول مخصصة' : 'Custom Fields'),
                      Tab(text: isAr ? 'السجل' : 'Audit'),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${isAr ? 'الهوية' : 'National ID'}: ${RbacPolicy.maskNationalId(_selected!.nationalIdMasked, role)}',
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${isAr ? 'القسم' : 'Department'}: ${isAr ? _selected!.departmentAr : _selected!.departmentEn}',
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${isAr ? 'الحالة' : 'Status'}: ${_selected!.status}',
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            canViewComp
                                ? 'Base: \$${_selected!.baseSalary} | Allowances: \$${_selected!.allowances} | Net: \$${_selected!.netSalary}'
                                : (isAr
                                    ? 'غير مصرح بعرض الرواتب'
                                    : 'Compensation restricted by RBAC'),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: _selected!.customFields.entries
                                .map(
                                  (entry) => Text('${entry.key}: ${entry.value}'),
                                )
                                .toList(),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            isAr
                                ? 'سجل التدقيق غير قابل للتعديل'
                                : 'Immutable audit trail active.',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
