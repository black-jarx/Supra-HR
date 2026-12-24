import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class EmployeesTable extends Table {
  TextColumn get id => text()();
  TextColumn get code => text()();
  TextColumn get nameEn => text()();
  TextColumn get nameAr => text()();
  TextColumn get email => text()();
  TextColumn get departmentId => text()();
  TextColumn get departmentEn => text()();
  TextColumn get departmentAr => text()();
  TextColumn get branchId => text()();
  TextColumn get titleEn => text()();
  TextColumn get titleAr => text()();
  TextColumn get status => text().withDefault(const Constant('Active'))();
  TextColumn get nationalIdMasked => text()();
  RealColumn get baseSalary => real()();
  RealColumn get allowances => real().withDefault(const Constant(0))();
  RealColumn get deductions => real().withDefault(const Constant(0))();
  TextColumn get customFieldsJson => text().withDefault(const Constant('{}'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class CustomFieldDefinitionsTable extends Table {
  TextColumn get id => text()();
  TextColumn get entityType => text()();
  TextColumn get fieldKey => text()();
  TextColumn get labelEn => text()();
  TextColumn get labelAr => text()();
  TextColumn get fieldType => text()();
  TextColumn get optionsJson => text().withDefault(const Constant('[]'))();
  BoolColumn get isRequired => boolean().withDefault(const Constant(false))();
  BoolColumn get isSensitive => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class AuditLogsTable extends Table {
  TextColumn get id => text()();
  TextColumn get actor => text()();
  TextColumn get timestampIso => text()();
  TextColumn get entity => text()();
  TextColumn get action => text()();
  TextColumn get diffJson => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(
  tables: [EmployeesTable, CustomFieldDefinitionsTable, AuditLogsTable],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          await m.createIndex(
            Index(
              'idx_employees_dept_branch',
              'CREATE INDEX idx_employees_dept_branch ON employees_table (department_id, branch_id)',
            ),
          );
          await _seedBilingualDemoData();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          // Future versioned migrations
        },
      );

  Future<void> _seedBilingualDemoData() async {
    await batch((b) {
      b.insertAll(employeesTable, [
        EmployeesTableCompanion.insert(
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
          status: const Value('Active'),
          nationalIdMasked: '••••••4821',
          baseSalary: 4200,
          allowances: const Value(650),
          deductions: const Value(210),
          customFieldsJson: const Value(
            '{"work_permit_expiry":"2027-08-15","clearance_level":"L3","remote_eligible":true}',
          ),
        ),
        EmployeesTableCompanion.insert(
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
          status: const Value('Active'),
          nationalIdMasked: '••••••9034',
          baseSalary: 3400,
          allowances: const Value(400),
          deductions: const Value(170),
          customFieldsJson: const Value(
            '{"work_permit_expiry":"2028-01-10","clearance_level":"L2","remote_eligible":false}',
          ),
        ),
        EmployeesTableCompanion.insert(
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
          status: const Value('On Leave'),
          nationalIdMasked: '••••••1176',
          baseSalary: 3800,
          allowances: const Value(500),
          deductions: const Value(190),
          customFieldsJson: const Value(
            '{"work_permit_expiry":"2027-05-22","clearance_level":"L3","remote_eligible":true}',
          ),
        ),
      ]);
      b.insertAll(auditLogsTable, [
        AuditLogsTableCompanion.insert(
          id: 'aud-1',
          actor: 'admin@suprahr.example',
          timestampIso: '2026-12-24T12:00:00Z',
          entity: 'PayrollRun:2026-12',
          action: 'STAGE_TRANSITION',
          diffJson: '{"stage":{"from":"Draft","to":"Review"}}',
        ),
      ]);
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationSupportDirectory();
    final file = File(p.join(dir.path, 'supra_hr.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
