import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../providers/finance_provider.dart';
import '../models/student.dart';
import 'student_detail_screen.dart';

class StudentsScreen extends StatelessWidget {
  const StudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Student Records', style: TextStyle(fontSize: 20.sp)),
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          _buildSearchAndFilter(context),
          _buildStatsCards(context),
          Expanded(child: _buildStudentList(context)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddStudentDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSearchAndFilter(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search students...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
              ),
              onChanged: (value) => context.read<FinanceProvider>().searchStudents(value),
            ),
          ),
          SizedBox(width: 16.w),
          Consumer<FinanceProvider>(
            builder: (context, provider, child) {
              return DropdownButton<String>(
                value: provider.selectedGrade,
                items: provider.grades.map((grade) => 
                  DropdownMenuItem(value: grade, child: Text(grade))
                ).toList(),
                onChanged: (value) => provider.filterByGrade(value!),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCards(BuildContext context) {
    return Consumer<FinanceProvider>(
      builder: (context, provider, child) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              Expanded(child: _buildStatCard('Total Students', '${provider.totalStudents}', Colors.blue)),
              SizedBox(width: 8.w),
              Expanded(child: _buildStatCard('Total Revenue', '\$${provider.totalRevenue.toStringAsFixed(0)}', Colors.green)),
              SizedBox(width: 8.w),
              Expanded(child: _buildStatCard('Pending', '\$${provider.totalPending.toStringAsFixed(0)}', Colors.orange)),
              SizedBox(width: 8.w),
              Expanded(child: _buildStatCard('Overdue', '${provider.overdueCount}', Colors.red)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          children: [
            Text(title, style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600)),
            SizedBox(height: 4.h),
            Text(value, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentList(BuildContext context) {
    return Consumer<FinanceProvider>(
      builder: (context, provider, child) {
        final students = provider.students;
        return ListView.builder(
          padding: EdgeInsets.all(16.w),
          itemCount: students.length,
          itemBuilder: (context, index) {
            final student = students[index];
            return Card(
              margin: EdgeInsets.only(bottom: 8.h),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: _getStatusColor(student),
                  child: Text(student.name[0], style: const TextStyle(color: Colors.white)),
                ),
                title: Text(student.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ID: ${student.studentId} • ${student.grade}'),
                    Text('Paid: \$${student.paidAmount.toStringAsFixed(0)} / \$${student.totalFees.toStringAsFixed(0)}'),
                    LinearProgressIndicator(
                      value: student.paymentPercentage / 100,
                      backgroundColor: Colors.grey.shade300,
                      valueColor: AlwaysStoppedAnimation(_getStatusColor(student)),
                    ),
                  ],
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('\$${student.pendingAmount.toStringAsFixed(0)}', 
                         style: TextStyle(fontWeight: FontWeight.bold, color: _getStatusColor(student))),
                    Text(_getStatusText(student), style: TextStyle(fontSize: 12.sp)),
                  ],
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => StudentDetailScreen(student: student)),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Color _getStatusColor(Student student) {
    if (student.isFullyPaid) return Colors.green;
    if (student.hasOverdue) return Colors.red;
    return Colors.orange;
  }

  String _getStatusText(Student student) {
    if (student.isFullyPaid) return 'Paid';
    if (student.hasOverdue) return 'Overdue';
    return 'Pending';
  }

  void _showAddStudentDialog(BuildContext context) {
    final nameController = TextEditingController();
    final idController = TextEditingController();
    final feesController = TextEditingController();
    String selectedGrade = 'Grade 1';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Student'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Student Name'),
            ),
            TextField(
              controller: idController,
              decoration: const InputDecoration(labelText: 'Student ID'),
            ),
            TextField(
              controller: feesController,
              decoration: const InputDecoration(labelText: 'Total Fees'),
              keyboardType: TextInputType.number,
            ),
            DropdownButtonFormField<String>(
              value: selectedGrade,
              decoration: const InputDecoration(labelText: 'Grade'),
              items: ['Grade 1', 'Grade 2', 'Grade 3', 'Grade 4', 'Grade 5']
                  .map((grade) => DropdownMenuItem(value: grade, child: Text(grade)))
                  .toList(),
              onChanged: (value) => selectedGrade = value!,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty && idController.text.isNotEmpty) {
                final student = Student(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: nameController.text,
                  studentId: idController.text,
                  grade: selectedGrade,
                  totalFees: double.tryParse(feesController.text) ?? 0,
                  paidAmount: 0,
                  pendingAmount: double.tryParse(feesController.text) ?? 0,
                  payments: [],
                  enrollmentDate: DateTime.now(),
                );
                context.read<FinanceProvider>().addStudent(student);
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}