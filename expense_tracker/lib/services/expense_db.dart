import 'package:hive/hive.dart';
import '../models/expense.dart';

class ExpenseDB {
  final String _boxName = 'expenses';

  Future<Box<Expense>> _openBox() async {
    return await Hive.openBox<Expense>(_boxName);
  }

  Future<void> addExpense(Expense expense) async {
    final box = await _openBox();
    await box.add(expense);
  }

  Future<List<Expense>> getAllExpenses() async {
    final box = await _openBox();
    return box.values.toList();
  }

  Future<void> deleteExpense(int index) async {
    final box = await _openBox();
    await box.deleteAt(index);
  }

    Future<void> updateExpense(int index, Expense expense) async {
    final box = await _openBox();
    await box.putAt(index, expense);
  }
}
