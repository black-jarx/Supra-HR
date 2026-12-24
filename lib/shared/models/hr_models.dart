enum CustomFieldType {
  text,
  number,
  date,
  select,
  multiSelect,
  boolean,
  masked,
}

class CustomFieldDefinition {
  final String id;
  final String entityType; // employee, contract, asset
  final String key;
  final String labelEn;
  final String labelAr;
  final CustomFieldType type;
  final List<String> options;
  final bool required;
  final bool sensitive;

  const CustomFieldDefinition({
    required this.id,
    required this.entityType,
    required this.key,
    required this.labelEn,
    required this.labelAr,
    required this.type,
    this.options = const [],
    this.required = false,
    this.sensitive = false,
  });
}

class Employee {
  final String id;
  final String code;
  final String nameEn;
  final String nameAr;
  final String email;
  final String departmentId;
  final String departmentEn;
  final String departmentAr;
  final String branchId;
  final String titleEn;
  final String titleAr;
  final String status; // Active, Probation, On Leave
  final String nationalIdMasked;
  final double baseSalary;
  final double allowances;
  final double deductions;
  final Map<String, dynamic> customFields;

  const Employee({
    required this.id,
    required this.code,
    required this.nameEn,
    required this.nameAr,
    required this.email,
    required this.departmentId,
    required this.departmentEn,
    required this.departmentAr,
    required this.branchId,
    required this.titleEn,
    required this.titleAr,
    required this.status,
    required this.nationalIdMasked,
    required this.baseSalary,
    required this.allowances,
    required this.deductions,
    this.customFields = const {},
  });

  double get netSalary => baseSalary + allowances - deductions;
}

class Department {
  final String id;
  final String nameEn;
  final String nameAr;
  final String costCenter;
  final int headcountBudget;
  final int filledSeats;

  const Department({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.costCenter,
    required this.headcountBudget,
    required this.filledSeats,
  });
}

class LeaveRequest {
  final String id;
  final String employeeNameEn;
  final String employeeNameAr;
  final String policyType; // Annual, Sick, Unpaid, Maternity, Compensatory
  final String dateRange;
  final int days;
  final String status; // Pending, Approved, Rejected
  final bool hasConflict;

  const LeaveRequest({
    required this.id,
    required this.employeeNameEn,
    required this.employeeNameAr,
    required this.policyType,
    required this.dateRange,
    required this.days,
    required this.status,
    this.hasConflict = false,
  });
}

class PayrollRun {
  final String id;
  final String period; // e.g., 2026-12
  final String stage; // Draft, Review, Locked, Disbursed
  final int employeeCount;
  final double grossTotal;
  final double netTotal;
  final double variancePercent;

  const PayrollRun({
    required this.id,
    required this.period,
    required this.stage,
    required this.employeeCount,
    required this.grossTotal,
    required this.netTotal,
    required this.variancePercent,
  });
}

class AuditEntry {
  final String id;
  final String actor;
  final String timestamp;
  final String entity;
  final String action;
  final String diffSummary;

  const AuditEntry({
    required this.id,
    required this.actor,
    required this.timestamp,
    required this.entity,
    required this.action,
    required this.diffSummary,
  });
}
