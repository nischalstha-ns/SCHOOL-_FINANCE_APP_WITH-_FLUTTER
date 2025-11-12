import 'package:flutter/foundation.dart';
import '../models/student.dart';

class FinanceProvider extends ChangeNotifier {
  List<Student> _students = [];
  String _searchQuery = '';
  String _selectedGrade = 'All';

  List<Student> get students => _filteredStudents;
  List<Student> get _filteredStudents {
    var filtered = _students;
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((s) => 
        s.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        s.studentId.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }
    if (_selectedGrade != 'All') {
      filtered = filtered.where((s) => s.grade == _selectedGrade).toList();
    }
    return filtered;
  }

  double get totalRevenue => _students.fold(0, (sum, s) => sum + s.paidAmount);
  double get totalPending => _students.fold(0, (sum, s) => sum + s.pendingAmount);
  int get totalStudents => _students.length;
  int get overdueCount => _students.where((s) => s.hasOverdue).length;
  List<String> get grades => ['All', 'Grade 1', 'Grade 2', 'Grade 3', 'Grade 4', 'Grade 5'];
  String get selectedGrade => _selectedGrade;

  FinanceProvider() {
    _loadSampleData();
  }

  void _loadSampleData() {
    _students = [
      Student(
        id: '1', name: 'John Smith', studentId: 'ST001', grade: 'Grade 1',
        totalFees: 5000, paidAmount: 3000, pendingAmount: 2000,
        enrollmentDate: DateTime(2024, 1, 15),
        payments: [
          Payment(id: 'P1', amount: 1500, paymentDate: DateTime(2024, 1, 20), dueDate: DateTime(2024, 1, 15), type: 'Tuition', status: 'paid'),
          Payment(id: 'P2', amount: 1500, paymentDate: DateTime(2024, 2, 18), dueDate: DateTime(2024, 2, 15), type: 'Tuition', status: 'paid'),
          Payment(id: 'P3', amount: 2000, paymentDate: DateTime(2024, 3, 20), dueDate: DateTime(2024, 3, 15), type: 'Tuition', status: 'pending'),
        ],
      ),
      Student(
        id: '2', name: 'Emma Johnson', studentId: 'ST002', grade: 'Grade 2',
        totalFees: 5500, paidAmount: 5500, pendingAmount: 0,
        enrollmentDate: DateTime(2024, 1, 10),
        payments: [
          Payment(id: 'P4', amount: 2750, paymentDate: DateTime(2024, 1, 12), dueDate: DateTime(2024, 1, 15), type: 'Tuition', status: 'paid'),
          Payment(id: 'P5', amount: 2750, paymentDate: DateTime(2024, 2, 14), dueDate: DateTime(2024, 2, 15), type: 'Tuition', status: 'paid'),
        ],
      ),
      Student(
        id: '3', name: 'Michael Brown', studentId: 'ST003', grade: 'Grade 3',
        totalFees: 6000, paidAmount: 2000, pendingAmount: 4000,
        enrollmentDate: DateTime(2024, 1, 5),
        payments: [
          Payment(id: 'P6', amount: 2000, paymentDate: DateTime(2024, 1, 8), dueDate: DateTime(2024, 1, 15), type: 'Tuition', status: 'paid'),
          Payment(id: 'P7', amount: 2000, paymentDate: DateTime(2024, 3, 20), dueDate: DateTime(2024, 2, 15), type: 'Tuition', status: 'overdue'),
          Payment(id: 'P8', amount: 2000, paymentDate: DateTime(2024, 3, 20), dueDate: DateTime(2024, 3, 15), type: 'Tuition', status: 'pending'),
        ],
      ),
    ];
  }

  void searchStudents(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void filterByGrade(String grade) {
    _selectedGrade = grade;
    notifyListeners();
  }

  void addPayment(String studentId, Payment payment) {
    final studentIndex = _students.indexWhere((s) => s.id == studentId);
    if (studentIndex != -1) {
      final student = _students[studentIndex];
      final updatedPayments = [...student.payments, payment];
      final newPaidAmount = student.paidAmount + payment.amount;
      final newPendingAmount = student.totalFees - newPaidAmount;
      
      _students[studentIndex] = Student(
        id: student.id,
        name: student.name,
        studentId: student.studentId,
        grade: student.grade,
        totalFees: student.totalFees,
        paidAmount: newPaidAmount,
        pendingAmount: newPendingAmount,
        payments: updatedPayments,
        enrollmentDate: student.enrollmentDate,
      );
      notifyListeners();
    }
  }

  void addStudent(Student student) {
    _students.add(student);
    notifyListeners();
  }
}