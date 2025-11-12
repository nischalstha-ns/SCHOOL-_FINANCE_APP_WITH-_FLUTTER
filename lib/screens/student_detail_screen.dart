import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../models/student.dart';
import '../providers/finance_provider.dart';

class StudentDetailScreen extends StatelessWidget {
  final Student student;

  const StudentDetailScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(student.name, style: TextStyle(fontSize: 20.sp)),
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.payment),
            onPressed: () => _showAddPaymentDialog(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStudentInfo(),
            SizedBox(height: 20.h),
            _buildFinancialSummary(),
            SizedBox(height: 20.h),
            _buildPaymentHistory(),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentInfo() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Student Information', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 12.h),
            _buildInfoRow('Student ID', student.studentId),
            _buildInfoRow('Grade', student.grade),
            _buildInfoRow('Enrollment Date', '${student.enrollmentDate.day}/${student.enrollmentDate.month}/${student.enrollmentDate.year}'),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          SizedBox(width: 120.w, child: Text(label, style: TextStyle(fontWeight: FontWeight.w500))),
          Text(value),
        ],
      ),
    );
  }

  Widget _buildFinancialSummary() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Financial Summary', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 12.h),
            Row(
              children: [
                Expanded(child: _buildSummaryCard('Total Fees', '\$${student.totalFees.toStringAsFixed(0)}', Colors.blue)),
                SizedBox(width: 8.w),
                Expanded(child: _buildSummaryCard('Paid Amount', '\$${student.paidAmount.toStringAsFixed(0)}', Colors.green)),
                SizedBox(width: 8.w),
                Expanded(child: _buildSummaryCard('Pending', '\$${student.pendingAmount.toStringAsFixed(0)}', Colors.orange)),
              ],
            ),
            SizedBox(height: 12.h),
            Text('Payment Progress', style: TextStyle(fontWeight: FontWeight.w500)),
            SizedBox(height: 8.h),
            LinearProgressIndicator(
              value: student.paymentPercentage / 100,
              backgroundColor: Colors.grey.shade300,
              valueColor: AlwaysStoppedAnimation(student.isFullyPaid ? Colors.green : Colors.orange),
            ),
            SizedBox(height: 4.h),
            Text('${student.paymentPercentage.toStringAsFixed(1)}% Complete', 
                 style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600)),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, Color color) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(title, style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600)),
          SizedBox(height: 4.h),
          Text(value, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  Widget _buildPaymentHistory() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Payment History', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 12.h),
            if (student.payments.isEmpty)
              Text('No payments recorded', style: TextStyle(color: Colors.grey.shade600))
            else
              ...student.payments.map((payment) => _buildPaymentTile(payment)),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentTile(Payment payment) {
    Color statusColor = payment.status == 'paid' ? Colors.green : 
                       payment.status == 'overdue' ? Colors.red : Colors.orange;
    
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Container(
            width: 8.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: statusColor,
              borderRadius: BorderRadius.circular(4.r),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(payment.type, style: TextStyle(fontWeight: FontWeight.w500)),
                    Text('\$${payment.amount.toStringAsFixed(0)}', 
                         style: TextStyle(fontWeight: FontWeight.bold, color: statusColor)),
                  ],
                ),
                SizedBox(height: 4.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Due: ${payment.dueDate.day}/${payment.dueDate.month}/${payment.dueDate.year}',
                         style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600)),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Text(payment.status.toUpperCase(), 
                                 style: TextStyle(fontSize: 10.sp, color: statusColor, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAddPaymentDialog(BuildContext context) {
    final amountController = TextEditingController();
    String paymentType = 'Tuition';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Payment'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: amountController,
              decoration: const InputDecoration(labelText: 'Amount'),
              keyboardType: TextInputType.number,
            ),
            DropdownButtonFormField<String>(
              value: paymentType,
              decoration: const InputDecoration(labelText: 'Payment Type'),
              items: ['Tuition', 'Books', 'Transport', 'Activities', 'Other']
                  .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                  .toList(),
              onChanged: (value) => paymentType = value!,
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
              final amount = double.tryParse(amountController.text);
              if (amount != null && amount > 0) {
                final payment = Payment(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  amount: amount,
                  paymentDate: DateTime.now(),
                  dueDate: DateTime.now(),
                  type: paymentType,
                  status: 'paid',
                );
                context.read<FinanceProvider>().addPayment(student.id, payment);
                Navigator.pop(context);
                Navigator.pop(context); // Go back to refresh the list
              }
            },
            child: const Text('Add Payment'),
          ),
        ],
      ),
    );
  }
}