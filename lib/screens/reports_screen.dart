import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../providers/finance_provider.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Financial Reports', style: TextStyle(fontSize: 20.sp)),
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
      ),
      body: Consumer<FinanceProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildOverviewCards(provider),
                SizedBox(height: 20.h),
                _buildGradeWiseReport(provider),
                SizedBox(height: 20.h),
                _buildPaymentStatusReport(provider),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildOverviewCards(FinanceProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Financial Overview', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(child: _buildReportCard('Collection Rate', '${((provider.totalRevenue / (provider.totalRevenue + provider.totalPending)) * 100).toStringAsFixed(1)}%', Colors.green)),
            SizedBox(width: 8.w),
            Expanded(child: _buildReportCard('Average Fee', '\$${provider.totalStudents > 0 ? (provider.totalRevenue / provider.totalStudents).toStringAsFixed(0) : '0'}', Colors.blue)),
          ],
        ),
      ],
    );
  }

  Widget _buildGradeWiseReport(FinanceProvider provider) {
    final gradeStats = <String, Map<String, dynamic>>{};
    
    for (final student in provider.students) {
      if (!gradeStats.containsKey(student.grade)) {
        gradeStats[student.grade] = {'count': 0, 'revenue': 0.0, 'pending': 0.0};
      }
      gradeStats[student.grade]!['count']++;
      gradeStats[student.grade]!['revenue'] += student.paidAmount;
      gradeStats[student.grade]!['pending'] += student.pendingAmount;
    }

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Grade-wise Analysis', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 12.h),
            ...gradeStats.entries.map((entry) => _buildGradeRow(entry.key, entry.value)),
          ],
        ),
      ),
    );
  }

  Widget _buildGradeRow(String grade, Map<String, dynamic> stats) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          SizedBox(width: 80.w, child: Text(grade, style: TextStyle(fontWeight: FontWeight.w500))),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Students: ${stats['count']} • Revenue: \$${stats['revenue'].toStringAsFixed(0)}'),
                Text('Pending: \$${stats['pending'].toStringAsFixed(0)}', 
                     style: TextStyle(color: Colors.orange, fontSize: 12.sp)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentStatusReport(FinanceProvider provider) {
    final fullyPaid = provider.students.where((s) => s.isFullyPaid).length;
    final overdue = provider.students.where((s) => s.hasOverdue).length;
    final pending = provider.totalStudents - fullyPaid - overdue;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Payment Status Distribution', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 12.h),
            _buildStatusRow('Fully Paid', fullyPaid, Colors.green, provider.totalStudents),
            _buildStatusRow('Pending', pending, Colors.orange, provider.totalStudents),
            _buildStatusRow('Overdue', overdue, Colors.red, provider.totalStudents),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusRow(String status, int count, Color color, int total) {
    final percentage = total > 0 ? (count / total * 100) : 0.0;
    
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          SizedBox(width: 80.w, child: Text(status, style: TextStyle(fontWeight: FontWeight.w500))),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('$count students'),
                    Text('${percentage.toStringAsFixed(1)}%', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
                  ],
                ),
                LinearProgressIndicator(
                  value: percentage / 100,
                  backgroundColor: Colors.grey.shade300,
                  valueColor: AlwaysStoppedAnimation(color),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportCard(String title, String value, Color color) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            Text(title, style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade600)),
            SizedBox(height: 8.h),
            Text(value, style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }
}