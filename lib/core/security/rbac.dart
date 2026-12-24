enum HrRole {
  admin('Admin', 'مدير النظام'),
  hrManager('HR Manager', 'مدير الموارد البشرية'),
  payrollSpecialist('Payroll Specialist', 'أخصائي الرواتب'),
  departmentLead('Department Lead', 'رئيس القسم'),
  employee('Employee', 'موظف'),
  auditor('Auditor', 'مدقق');

  final String labelEn;
  final String labelAr;
  const HrRole(this.labelEn, this.labelAr);
}

enum HrPermission {
  viewDashboard,
  viewEmployees,
  editEmployees,
  deleteEmployees,
  viewCompensation,
  editCompensation,
  viewSensitiveIds,
  manageOrgStructure,
  manageCustomFields,
  manageAttendance,
  approveLeave,
  managePayroll,
  lockPayroll,
  manageRecruitment,
  managePerformance,
  viewAuditLogs,
  manageRbac,
  manageSettings,
  exportData,
}

class RbacPolicy {
  static const Map<HrRole, Set<HrPermission>> _matrix = {
    HrRole.admin: {
      HrPermission.viewDashboard,
      HrPermission.viewEmployees,
      HrPermission.editEmployees,
      HrPermission.deleteEmployees,
      HrPermission.viewCompensation,
      HrPermission.editCompensation,
      HrPermission.viewSensitiveIds,
      HrPermission.manageOrgStructure,
      HrPermission.manageCustomFields,
      HrPermission.manageAttendance,
      HrPermission.approveLeave,
      HrPermission.managePayroll,
      HrPermission.lockPayroll,
      HrPermission.manageRecruitment,
      HrPermission.managePerformance,
      HrPermission.viewAuditLogs,
      HrPermission.manageRbac,
      HrPermission.manageSettings,
      HrPermission.exportData,
    },
    HrRole.hrManager: {
      HrPermission.viewDashboard,
      HrPermission.viewEmployees,
      HrPermission.editEmployees,
      HrPermission.viewCompensation,
      HrPermission.viewSensitiveIds,
      HrPermission.manageOrgStructure,
      HrPermission.manageCustomFields,
      HrPermission.manageAttendance,
      HrPermission.approveLeave,
      HrPermission.manageRecruitment,
      HrPermission.managePerformance,
      HrPermission.viewAuditLogs,
      HrPermission.exportData,
    },
    HrRole.payrollSpecialist: {
      HrPermission.viewDashboard,
      HrPermission.viewEmployees,
      HrPermission.viewCompensation,
      HrPermission.editCompensation,
      HrPermission.manageAttendance,
      HrPermission.managePayroll,
      HrPermission.lockPayroll,
      HrPermission.exportData,
    },
    HrRole.departmentLead: {
      HrPermission.viewDashboard,
      HrPermission.viewEmployees,
      HrPermission.approveLeave,
      HrPermission.managePerformance,
    },
    HrRole.employee: {
      HrPermission.viewDashboard,
      HrPermission.viewEmployees,
    },
    HrRole.auditor: {
      HrPermission.viewDashboard,
      HrPermission.viewEmployees,
      HrPermission.viewCompensation,
      HrPermission.viewAuditLogs,
      HrPermission.exportData,
    },
  };

  static bool hasPermission(HrRole role, HrPermission permission) {
    return _matrix[role]?.contains(permission) ?? false;
  }

  static String maskNationalId(String value, HrRole role) {
    if (hasPermission(role, HrPermission.viewSensitiveIds) || value.length < 4) {
      return value;
    }
    return '••••••${value.substring(value.length - 4)}';
  }
}
