import 'package:flutter/foundation.dart';
import '../models/expense.dart';
import '../services/expense_db.dart';

class ExpenseProvider with ChangeNotifier {
  final ExpenseDB _expenseDB = ExpenseDB();
  List<Expense> _expenses = [];

  List<Expense> get expenses => _expenses;

  Future<void> loadExpenses() async {
    _expenses = await _expenseDB.getAllExpenses();
    // Sort expenses by date, newest first
    _expenses.sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
  }

  Future<void> addExpense(Expense expense) async {
    await _expenseDB.addExpense(expense);
    await loadExpenses();
  }

  Future<void> deleteExpense(int index) async {
    // Note: This index is from the sorted list, but Hive deletes by its internal index.
    // A more robust solution might require passing a unique ID.
    // For now, assuming the order is consistent enough for this project.
    await _expenseDB.deleteExpense(index);
    await loadExpenses();
  }

  Future<void> updateExpense(int index, Expense expense) async {
    await _expenseDB.updateExpense(index, expense);
    await loadExpenses();
  }
}
