import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/attendance/presentation/attendance_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/employees/presentation/employees_screen.dart';
import '../../features/leave/presentation/leave_screen.dart';
import '../../features/org_structure/presentation/org_structure_screen.dart';
import '../../features/payroll/presentation/payroll_screen.dart';
import '../../features/performance/presentation/performance_screen.dart';
import '../../features/recruitment/presentation/recruitment_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../shared/widgets/desktop_shell.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/dashboard',
  routes: [
    ShellRoute(
      builder: (context, state, child) => DesktopShell(
        currentLocation: state.uri.path,
        child: child,
      ),
      routes: [
        GoRoute(
          path: '/dashboard',
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: '/employees',
          builder: (context, state) => EmployeesScreen(
            initialQuery: state.uri.queryParameters['q'] ?? '',
          ),
        ),
        GoRoute(
          path: '/org-structure',
          builder: (context, state) => const OrgStructureScreen(),
        ),
        GoRoute(
          path: '/attendance',
          builder: (context, state) => const AttendanceScreen(),
        ),
        GoRoute(
          path: '/leave',
          builder: (context, state) => const LeaveScreen(),
        ),
        GoRoute(
          path: '/payroll',
          builder: (context, state) => const PayrollScreen(),
        ),
        GoRoute(
          path: '/recruitment',
          builder: (context, state) => const RecruitmentScreen(),
        ),
        GoRoute(
          path: '/performance',
          builder: (context, state) => const PerformanceScreen(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),
  ],
);
