import 'package:flutter/foundation.dart';

class FinanceProvider extends ChangeNotifier {
  double _totalBalance = 5240.0;
  double _monthlyExpenses = 1850.0;
  double _monthlyIncome = 3200.0;
  int _pendingBills = 5;

  double get totalBalance => _totalBalance;
  double get monthlyExpenses => _monthlyExpenses;
  double get monthlyIncome => _monthlyIncome;
  int get pendingBills => _pendingBills;

  void updateBalance(double amount) {
    _totalBalance += amount;
    notifyListeners();
  }

  void addExpense(double amount) {
    _monthlyExpenses += amount;
    _totalBalance -= amount;
    notifyListeners();
  }

  void addIncome(double amount) {
    _monthlyIncome += amount;
    _totalBalance += amount;
    notifyListeners();
  }
}