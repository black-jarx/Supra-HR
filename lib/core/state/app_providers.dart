import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../security/rbac.dart';
import '../theme/app_theme.dart';
import '../../shared/models/hr_models.dart';

final localeProvider = StateProvider<Locale>((ref) => const Locale('en'));
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.light);
final densityProvider = StateProvider<UiDensity>((ref) => UiDensity.comfortable);
final currentRoleProvider = StateProvider<HrRole>((ref) => HrRole.admin);
final activeBranchProvider = StateProvider<String>((ref) => 'all');
final sessionLockedProvider = StateProvider<bool>((ref) => false);
final hijriCalendarProvider = StateProvider<bool>((ref) => false);
final pinnedCommandIdsProvider = StateProvider<Set<String>>(
  (ref) => {'cmd_new_emp', 'cmd_payroll_draft', 'cmd_toggle_lang'},
);
final mruCommandIdsProvider = StateProvider<List<String>>((ref) => []);

final seededEmployeesProvider = Provider<List<Employee>>((ref) {
  return const [
    Employee(
      id: 'emp-1',
      code: 'SHR-001',
      nameEn: 'Layla Al-Mansoor',
      nameAr: 'ليلى المنصور',
      email: 'layla.mansoor@suprahr.example',
      departmentId: 'dept-eng',
      departmentEn: 'Engineering',
      departmentAr: 'الهندسة',
      branchId: 'br-baghdad',
      titleEn: 'Principal Platform Engineer',
      titleAr: 'مهندس منصات رئيسي',
      status: 'Active',
      nationalIdMasked: '••••••4821',
      baseSalary: 4200,
      allowances: 650,
      deductions: 210,
      customFields: {
        'clearance_level': 'L3',
        'work_permit_expiry': '2027-08-15',
      },
    ),
    Employee(
      id: 'emp-2',
      code: 'SHR-002',
      nameEn: 'Omar Haddad',
      nameAr: 'عمر حداد',
      email: 'omar.haddad@suprahr.example',
      departmentId: 'dept-hr',
      departmentEn: 'People & HR',
      departmentAr: 'الموارد البشرية',
      branchId: 'br-amman',
      titleEn: 'HR Operations Lead',
      titleAr: 'قائد عمليات الموارد البشرية',
      status: 'Active',
      nationalIdMasked: '••••••9034',
      baseSalary: 3400,
      allowances: 400,
      deductions: 170,
      customFields: {
        'clearance_level': 'L2',
        'work_permit_expiry': '2028-01-10',
      },
    ),
    Employee(
      id: 'emp-3',
      code: 'SHR-003',
      nameEn: 'Nadia Al-Khaled',
      nameAr: 'نادية الخالد',
      email: 'nadia.khaled@suprahr.example',
      departmentId: 'dept-fin',
      departmentEn: 'Finance & Payroll',
      departmentAr: 'المالية والرواتب',
      branchId: 'br-riyadh',
      titleEn: 'Senior Payroll Specialist',
      titleAr: 'أخصائي رواتب أول',
      status: 'On Leave',
      nationalIdMasked: '••••••1176',
      baseSalary: 3800,
      allowances: 500,
      deductions: 190,
      customFields: {
        'clearance_level': 'L3',
        'work_permit_expiry': '2027-05-22',
      },
    ),
    Employee(
      id: 'emp-4',
      code: 'SHR-004',
      nameEn: 'Tariq Mansour',
      nameAr: 'طارق منصور',
      email: 'tariq.mansour@suprahr.example',
      departmentId: 'dept-eng',
      departmentEn: 'Engineering',
      departmentAr: 'الهندسة',
      branchId: 'br-baghdad',
      titleEn: 'Staff Flutter Desktop Engineer',
      titleAr: 'مهندس فلاتر سطح مكتب أول',
      status: 'Probation',
      nationalIdMasked: '••••••6630',
      baseSalary: 3900,
      allowances: 450,
      deductions: 195,
      customFields: {
        'clearance_level': 'L2',
        'work_permit_expiry': '2027-11-01',
      },
    ),
  ];
});

final seededDepartmentsProvider = Provider<List<Department>>((ref) {
  return const [
    Department(
      id: 'dept-eng',
      nameEn: 'Engineering',
      nameAr: 'الهندسة',
      costCenter: 'CC-100',
      headcountBudget: 45,
      filledSeats: 39,
    ),
    Department(
      id: 'dept-hr',
      nameEn: 'People & HR',
      nameAr: 'الموارد البشرية',
      costCenter: 'CC-200',
      headcountBudget: 12,
      filledSeats: 11,
    ),
    Department(
      id: 'dept-fin',
      nameEn: 'Finance & Payroll',
      nameAr: 'المالية والرواتب',
      costCenter: 'CC-300',
      headcountBudget: 10,
      filledSeats: 9,
    ),
  ];
});
