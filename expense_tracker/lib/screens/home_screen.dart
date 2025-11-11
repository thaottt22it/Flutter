import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';
import '../widgets/expense_chart.dart';
import '../widgets/expense_card.dart';
import '../widgets/empty_state.dart';
import 'add_expense_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<ExpenseProvider>(context, listen: false).loadExpenses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
      ),
      body: Consumer<ExpenseProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              if (provider.expenses.isNotEmpty)
                ExpenseChart(expenses: provider.expenses),
              Expanded(
                child: provider.expenses.isEmpty
                    ? const EmptyState()
                    : ListView.builder(
                        itemCount: provider.expenses.length,
                        itemBuilder: (context, index) {
                          final expense = provider.expenses[index];
                          return ExpenseCard(
                            expense: expense,
                            onDelete: () => provider.deleteExpense(index),
                             onUpdate: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => AddExpenseScreen(expense: expense, index: index),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const AddExpenseScreen(),
          ),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
