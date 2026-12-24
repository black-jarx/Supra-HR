import 'package:flutter_test/flutter_test.dart';
import 'package:supra_hr_desktop/core/search/arabic_normalizer.dart';
import 'package:supra_hr_desktop/core/security/rbac.dart';

void main() {
  test('Arabic normalization handles diacritics, alef, and teh marbuta', () {
    expect(ArabicSearchNormalizer.normalize('إِبْرَاهِيم'), 'ابراهيم');
    expect(ArabicSearchNormalizer.normalize('فاطمة'), 'فاطمه');
    expect(
      ArabicSearchNormalizer.fuzzyScore('ليلى', 'ليلى المنصور'),
      greaterThan(0),
    );
  });

  test('RBAC restricts payroll lock to Admin and Payroll Specialist', () {
    expect(
      RbacPolicy.hasPermission(HrRole.admin, HrPermission.lockPayroll),
      isTrue,
    );
    expect(
      RbacPolicy.hasPermission(
        HrRole.payrollSpecialist,
        HrPermission.lockPayroll,
      ),
      isTrue,
    );
    expect(
      RbacPolicy.hasPermission(HrRole.employee, HrPermission.lockPayroll),
      isFalse,
    );
    expect(
      RbacPolicy.hasPermission(HrRole.auditor, HrPermission.lockPayroll),
      isFalse,
    );
  });
}
