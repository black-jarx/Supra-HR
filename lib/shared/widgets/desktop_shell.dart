import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/security/rbac.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import 'command_palette.dart';

class DesktopShell extends ConsumerStatefulWidget {
  final String currentLocation;
  final Widget child;

  const DesktopShell({
    super.key,
    required this.currentLocation,
    required this.child,
  });

  @override
  ConsumerState<DesktopShell> createState() => _DesktopShellState();
}

class _DesktopShellState extends ConsumerState<DesktopShell> {
  bool _railExtended = true;

  static const _navItems = [
    (
      '/dashboard',
      Icons.dashboard_outlined,
      Icons.dashboard,
      'Dashboard',
      'لوحة القيادة',
    ),
    (
      '/employees',
      Icons.people_outline,
      Icons.people,
      'Employees',
      'الموظفون',
    ),
    (
      '/org-structure',
      Icons.account_tree_outlined,
      Icons.account_tree,
      'Organization',
      'الهيكل التنظيمي',
    ),
    (
      '/attendance',
      Icons.schedule_outlined,
      Icons.schedule,
      'Attendance',
      'الحضور والانصراف',
    ),
    (
      '/leave',
      Icons.event_available_outlined,
      Icons.event_available,
      'Leave',
      'الإجازات',
    ),
    ('/payroll', Icons.payments_outlined, Icons.payments, 'Payroll', 'الرواتب'),
    (
      '/recruitment',
      Icons.work_outline,
      Icons.work,
      'Recruitment',
      'التوظيف',
    ),
    (
      '/performance',
      Icons.trending_up_outlined,
      Icons.trending_up,
      'Performance',
      'الأداء',
    ),
    (
      '/settings',
      Icons.admin_panel_settings_outlined,
      Icons.admin_panel_settings,
      'RBAC & Settings',
      'الصلاحيات والإعدادات',
    ),
  ];

  void _openPalette([String prefix = '']) {
    showDialog<void>(
      context: context,
      builder: (_) => CommandPaletteDialog(initialPrefix: prefix),
    );
  }

  void _showShortcutsModal() {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isAr ? 'اختصارات لوحة المفاتيح' : 'Keyboard Shortcuts'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _shortcutRow(
              isAr ? 'لوحة الأوامر' : 'Command Palette',
              'Ctrl+K / Ctrl+P',
            ),
            _shortcutRow(
              isAr ? 'دليل الاختصارات' : 'Shortcuts Cheat Sheet',
              '? / Ctrl+/',
            ),
            _shortcutRow(isAr ? 'تبديل اللغة' : 'Switch EN / AR', 'Ctrl+L'),
            _shortcutRow(isAr ? 'إغلاق النوافذ' : 'Close Modal', 'Esc'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(isAr ? 'إغلاق' : 'Close'),
          ),
        ],
      ),
    );
  }

  Widget _shortcutRow(String label, String keys) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Chip(
            label: Text(
              keys,
              style: AppTheme.tabular(const TextStyle(fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final role = ref.watch(currentRoleProvider);
    final locked = ref.watch(sessionLockedProvider);
    final themeMode = ref.watch(themeModeProvider);
    final density = ref.watch(densityProvider);

    final selectedIndex = _navItems.indexWhere(
      (e) => e.$1 == widget.currentLocation,
    );

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.keyK, control: true): () =>
            _openPalette(),
        const SingleActivator(LogicalKeyboardKey.keyP, control: true): () =>
            _openPalette(),
        const SingleActivator(LogicalKeyboardKey.slash, control: true):
            _showShortcutsModal,
        const SingleActivator(LogicalKeyboardKey.keyL, control: true): () {
          ref.read(localeProvider.notifier).state = isAr
              ? const Locale('en')
              : const Locale('ar');
        },
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          body: Column(
            children: [
              // Top Utility Bar
              Container(
                height: 56,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  border: Border(
                    bottom: BorderSide(
                      color: Theme.of(context).dividerTheme.color!,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.menu),
                      onPressed: () =>
                          setState(() => _railExtended = !_railExtended),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      isAr ? 'سوبرا للموارد البشرية' : 'Supra HR',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: InkWell(
                        onTap: () => _openPalette(),
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          height: 36,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Theme.of(
                                context,
                              ).colorScheme.outlineVariant,
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.search, size: 18),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  isAr
                                      ? 'بحث شامل أو تنفيذ أمر (Ctrl+K)'
                                      : 'Global search or run command (Ctrl+K)',
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const Text(
                                'Ctrl+K',
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    DropdownButton<HrRole>(
                      value: role,
                      underline: const SizedBox.shrink(),
                      onChanged: (r) {
                        if (r != null) {
                          ref.read(currentRoleProvider.notifier).state = r;
                        }
                      },
                      items: HrRole.values
                          .map(
                            (r) => DropdownMenuItem(
                              value: r,
                              child: Text(isAr ? r.labelAr : r.labelEn),
                            ),
                          )
                          .toList(),
                    ),
                    IconButton(
                      tooltip: isAr ? 'تبديل اللغة' : 'Switch Language',
                      icon: const Icon(Icons.translate),
                      onPressed: () => ref.read(localeProvider.notifier).state =
                          isAr ? const Locale('en') : const Locale('ar'),
                    ),
                    IconButton(
                      tooltip: isAr ? 'تبديل المظهر' : 'Toggle Theme',
                      icon: Icon(
                        themeMode == ThemeMode.dark
                            ? Icons.light_mode
                            : Icons.dark_mode,
                      ),
                      onPressed: () =>
                          ref.read(themeModeProvider.notifier).state =
                              themeMode == ThemeMode.dark
                              ? ThemeMode.light
                              : ThemeMode.dark,
                    ),
                    IconButton(
                      tooltip: isAr ? 'كثافة العرض' : 'Density',
                      icon: const Icon(Icons.density_medium),
                      onPressed: () {
                        final next = switch (density) {
                          UiDensity.compact => UiDensity.comfortable,
                          UiDensity.comfortable => UiDensity.spacious,
                          UiDensity.spacious => UiDensity.compact,
                        };
                        ref.read(densityProvider.notifier).state = next;
                      },
                    ),
                    IconButton(
                      tooltip: isAr ? 'الاختصارات' : 'Shortcuts',
                      icon: const Icon(Icons.keyboard),
                      onPressed: _showShortcutsModal,
                    ),
                    IconButton(
                      tooltip: isAr ? 'قفل الجلسة' : 'Lock Session',
                      icon: const Icon(Icons.lock_outline),
                      onPressed: () =>
                          ref.read(sessionLockedProvider.notifier).state = true,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: locked
                    ? Center(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.lock, size: 48),
                                const SizedBox(height: 12),
                                Text(isAr ? 'الجلسة مقفلة' : 'Session Locked'),
                                const SizedBox(height: 16),
                                FilledButton(
                                  onPressed: () =>
                                      ref
                                              .read(
                                                sessionLockedProvider.notifier,
                                              )
                                              .state =
                                          false,
                                  child: Text(isAr ? 'إلغاء القفل' : 'Unlock'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    : Row(
                        children: [
                          NavigationRail(
                            extended: _railExtended,
                            selectedIndex: selectedIndex < 0 ? 0 : selectedIndex,
                            onDestinationSelected: (idx) =>
                                context.go(_navItems[idx].$1),
                            destinations: _navItems
                                .map(
                                  (item) => NavigationRailDestination(
                                    icon: Icon(item.$2),
                                    selectedIcon: Icon(item.$3),
                                    label: Text(isAr ? item.$5 : item.$4),
                                  ),
                                )
                                .toList(),
                          ),
                          const VerticalDivider(width: 1),
                          Expanded(child: widget.child),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
