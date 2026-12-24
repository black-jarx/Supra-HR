import 'package:flutter/material.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isAr
                ? 'الحضور والانصراف والورديات'
                : 'Attendance, Shifts & Time Tracking',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          Card(
            child: DataTable(
              columns: [
                DataColumn(label: Text(isAr ? 'الموظف' : 'Employee')),
                DataColumn(label: Text(isAr ? 'الوردية' : 'Shift')),
                DataColumn(label: Text(isAr ? 'الدخول' : 'Check-In')),
                DataColumn(label: Text(isAr ? 'الحالة' : 'Status')),
              ],
              rows: const [
                DataRow(
                  cells: [
                    DataCell(Text('SHR-001')),
                    DataCell(Text('Fixed 09:00-17:00')),
                    DataCell(Text('08:57')),
                    DataCell(Chip(label: Text('On Time'))),
                  ],
                ),
                DataRow(
                  cells: [
                    DataCell(Text('SHR-004')),
                    DataCell(Text('Flexible')),
                    DataCell(Text('09:24')),
                    DataCell(Chip(label: Text('Late'))),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
