class Student {
  final String id;
  final String name;
  final String studentId;
  final String grade;
  final double totalFees;
  final double paidAmount;
  final double pendingAmount;
  final List<Payment> payments;
  final DateTime enrollmentDate;

  Student({
    required this.id,
    required this.name,
    required this.studentId,
    required this.grade,
    required this.totalFees,
    required this.paidAmount,
    required this.pendingAmount,
    required this.payments,
    required this.enrollmentDate,
  });

  double get paymentPercentage => totalFees > 0 ? (paidAmount / totalFees) * 100 : 0;
  bool get isFullyPaid => pendingAmount <= 0;
  bool get hasOverdue => payments.any((p) => p.isOverdue);

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'studentId': studentId,
    'grade': grade,
    'totalFees': totalFees,
    'paidAmount': paidAmount,
    'pendingAmount': pendingAmount,
    'payments': payments.map((p) => p.toJson()).toList(),
    'enrollmentDate': enrollmentDate.toIso8601String(),
  };

  factory Student.fromJson(Map<String, dynamic> json) => Student(
    id: json['id'],
    name: json['name'],
    studentId: json['studentId'],
    grade: json['grade'],
    totalFees: json['totalFees'].toDouble(),
    paidAmount: json['paidAmount'].toDouble(),
    pendingAmount: json['pendingAmount'].toDouble(),
    payments: (json['payments'] as List).map((p) => Payment.fromJson(p)).toList(),
    enrollmentDate: DateTime.parse(json['enrollmentDate']),
  );
}

class Payment {
  final String id;
  final double amount;
  final DateTime paymentDate;
  final DateTime dueDate;
  final String type;
  final String status;

  Payment({
    required this.id,
    required this.amount,
    required this.paymentDate,
    required this.dueDate,
    required this.type,
    required this.status,
  });

  bool get isOverdue => DateTime.now().isAfter(dueDate) && status != 'paid';

  Map<String, dynamic> toJson() => {
    'id': id,
    'amount': amount,
    'paymentDate': paymentDate.toIso8601String(),
    'dueDate': dueDate.toIso8601String(),
    'type': type,
    'status': status,
  };

  factory Payment.fromJson(Map<String, dynamic> json) => Payment(
    id: json['id'],
    amount: json['amount'].toDouble(),
    paymentDate: DateTime.parse(json['paymentDate']),
    dueDate: DateTime.parse(json['dueDate']),
    type: json['type'],
    status: json['status'],
  );
}