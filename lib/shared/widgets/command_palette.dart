import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/search/arabic_normalizer.dart';
import '../../core/security/rbac.dart';
import '../../core/state/app_providers.dart';

class PaletteEntry {
  final String id;
  final String scope; // '>', '@', '#', '!'
  final String titleEn;
  final String titleAr;
  final String subtitleEn;
  final String subtitleAr;
  final IconData icon;
  final String? hotkey;
  final HrPermission? requiredPermission;
  final VoidCallback onExecute;

  const PaletteEntry({
    required this.id,
    required this.scope,
    required this.titleEn,
    required this.titleAr,
    required this.subtitleEn,
    required this.subtitleAr,
    required this.icon,
    this.hotkey,
    this.requiredPermission,
    required this.onExecute,
  });
}

class CommandPaletteDialog extends ConsumerStatefulWidget {
  final String initialPrefix;
  const CommandPaletteDialog({super.key, this.initialPrefix = ''});

  @override
  ConsumerState<CommandPaletteDialog> createState() =>
      _CommandPaletteDialogState();
}

class _CommandPaletteDialogState extends ConsumerState<CommandPaletteDialog> {
  late final TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialPrefix);
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _focusNode.requestFocus(),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  List<PaletteEntry> _entries(BuildContext context, HrRole role) {
    final router = GoRouter.of(context);
    final entries = <PaletteEntry>[
      PaletteEntry(
        id: 'cmd_new_emp',
        scope: '>',
        titleEn: 'Create Employee',
        titleAr: 'إضافة موظف جديد',
        subtitleEn: 'Open Employee Directory & add record',
        subtitleAr: 'فتح دليل الموظفين وإضافة سجل',
        icon: Icons.person_add_alt_1,
        hotkey: 'Alt+N',
        requiredPermission: HrPermission.editEmployees,
        onExecute: () => router.go('/employees?action=create'),
      ),
      PaletteEntry(
        id: 'cmd_payroll_draft',
        scope: '>',
        titleEn: 'Run Payroll Draft',
        titleAr: 'تشغيل مسودة الرواتب',
        subtitleEn: 'Navigate to Payroll workflow',
        subtitleAr: 'الانتقال إلى سير عمل الرواتب',
        icon: Icons.payments,
        requiredPermission: HrPermission.managePayroll,
        onExecute: () => router.go('/payroll'),
      ),
      PaletteEntry(
        id: 'cmd_toggle_lang',
        scope: '>',
        titleEn: 'Switch Language (EN / AR)',
        titleAr: 'تبديل اللغة (العربية / الإنجليزية)',
        subtitleEn: 'Toggle RTL / LTR layout immediately',
        subtitleAr: 'تبديل اتجاه الواجهة فوراً',
        icon: Icons.translate,
        hotkey: 'Ctrl+L',
        onExecute: () {
          final current = ref.read(localeProvider);
          ref.read(localeProvider.notifier).state = current.languageCode == 'en'
              ? const Locale('ar')
              : const Locale('en');
        },
      ),
      PaletteEntry(
        id: 'cmd_toggle_theme',
        scope: '>',
        titleEn: 'Toggle Dark Mode',
        titleAr: 'تبديل الوضع الداكن',
        subtitleEn: 'Switch between Light and Dark Material 3 themes',
        subtitleAr: 'التبديل بين المظهر الفاتح والداكن',
        icon: Icons.dark_mode,
        onExecute: () {
          final current = ref.read(themeModeProvider);
          ref.read(themeModeProvider.notifier).state = current == ThemeMode.dark
              ? ThemeMode.light
              : ThemeMode.dark;
        },
      ),
      for (final emp in ref.read(seededEmployeesProvider))
        PaletteEntry(
          id: 'emp_${emp.id}',
          scope: '@',
          titleEn: '${emp.nameEn} (${emp.code})',
          titleAr: '${emp.nameAr} (${emp.code})',
          subtitleEn: '${emp.titleEn} · ${emp.departmentEn}',
          subtitleAr: '${emp.titleAr} · ${emp.departmentAr}',
          icon: Icons.badge,
          onExecute: () =>
              router.go('/employees?q=${Uri.encodeComponent(emp.code)}'),
        ),
      for (final dept in ref.read(seededDepartmentsProvider))
        PaletteEntry(
          id: 'dept_${dept.id}',
          scope: '#',
          titleEn: dept.nameEn,
          titleAr: dept.nameAr,
          subtitleEn:
              'Cost Center ${dept.costCenter} · ${dept.filledSeats}/${dept.headcountBudget}',
          subtitleAr:
              'مركز تكلفة ${dept.costCenter} · ${dept.filledSeats}/${dept.headcountBudget}',
          icon: Icons.apartment,
          onExecute: () => router.go('/org-structure'),
        ),
      PaletteEntry(
        id: 'alert_1',
        scope: '!',
        titleEn: '3 Pending Leave Approvals',
        titleAr: '٣ طلبات إجازة بانتظار الموافقة',
        subtitleEn: 'SLA due within 24h',
        subtitleAr: 'يستحق خلال ٢٤ ساعة',
        icon: Icons.pending_actions,
        onExecute: () => router.go('/leave'),
      ),
      PaletteEntry(
        id: 'alert_2',
        scope: '!',
        titleEn: 'Contract Expiry Watch (2 Staff)',
        titleAr: 'تنبيه انتهاء العقود (موظفان)',
        subtitleEn: 'Review documents & renewal queue',
        subtitleAr: 'مراجعة الوثائق وقائمة التجديد',
        icon: Icons.warning_amber_rounded,
        onExecute: () => router.go('/employees'),
      ),
    ];

    return entries.where((e) {
      if (e.requiredPermission == null) return true;
      return RbacPolicy.hasPermission(role, e.requiredPermission!);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final role = ref.watch(currentRoleProvider);
    final rawQuery = _controller.text.trim();
    final scope =
        rawQuery.isNotEmpty && const {'>', '@', '#', '!'}.contains(rawQuery[0])
        ? rawQuery[0]
        : null;
    final needle = scope != null ? rawQuery.substring(1).trim() : rawQuery;

    final all = _entries(context, role);
    final filtered =
        all
            .where((e) => scope == null || e.scope == scope)
            .map((e) {
              final label = isAr
                  ? '${e.titleAr} ${e.subtitleAr}'
                  : '${e.titleEn} ${e.subtitleEn}';
              final score = ArabicSearchNormalizer.fuzzyScore(needle, label);
              return (entry: e, score: score);
            })
            .where((item) => needle.isEmpty || item.score > 0)
            .toList()
          ..sort((a, b) => b.score.compareTo(a.score));

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            Navigator.of(context).pop(),
        const SingleActivator(LogicalKeyboardKey.arrowDown): () {
          if (filtered.isNotEmpty) {
            setState(
              () => _selectedIndex = (_selectedIndex + 1) % filtered.length,
            );
          }
        },
        const SingleActivator(LogicalKeyboardKey.arrowUp): () {
          if (filtered.isNotEmpty) {
            setState(
              () => _selectedIndex =
                  (_selectedIndex - 1 + filtered.length) % filtered.length,
            );
          }
        },
      },
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 120, vertical: 64),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720, maxHeight: 520),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  onChanged: (_) => setState(() => _selectedIndex = 0),
                  onSubmitted: (_) {
                    if (filtered.isNotEmpty) {
                      final chosen =
                          filtered[_selectedIndex.clamp(0, filtered.length - 1)]
                              .entry;
                      Navigator.of(context).pop();
                      chosen.onExecute();
                    }
                  },
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: isAr
                        ? 'ابحث عن أمر (>)، موظف (@)، قسم (#)، تنبيه (!) ...'
                        : 'Search commands (>), employees (@), departments (#), alerts (!) ...',
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final item = filtered[index].entry;
                    final selected = index == _selectedIndex;
                    return ListTile(
                      selected: selected,
                      leading: Icon(item.icon),
                      title: Text(isAr ? item.titleAr : item.titleEn),
                      subtitle: Text(isAr ? item.subtitleAr : item.subtitleEn),
                      trailing: item.hotkey != null
                          ? Chip(
                              label: Text(
                                item.hotkey!,
                                style: const TextStyle(fontSize: 11),
                              ),
                            )
                          : Text(item.scope),
                      onTap: () {
                        Navigator.of(context).pop();
                        item.onExecute();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
