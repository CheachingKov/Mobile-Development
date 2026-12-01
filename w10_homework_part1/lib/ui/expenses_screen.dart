import 'package:material_ui/material_ui.dart';

import '../models/expense.dart';
import 'expense_card.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final List<Expense> _allExpenses = [
    Expense(
      title: 'Flutter Course',
      amount: 19.99,
      date: DateTime(2026, 6, 14),
      category: Category.work,
    ),
    Expense(
      title: 'Cinema',
      amount: 15.69,
      date: DateTime(2026, 6, 14),
      category: Category.leisure,
    ),
    Expense(
      title: 'Salad',
      amount: 15.69,
      date: DateTime(2026, 6, 14),
      category: Category.food,
    ),
    Expense(
      title: 'Guitar',
      amount: 22.69,
      date: DateTime(2026, 6, 14),
      category: Category.leisure,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.black,
        title: const Text('Ronan-The-Best Expenses App'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 12),
        itemCount: _allExpenses.length,
        itemBuilder: (context, index) {
          return ExpenseCard(expense: _allExpenses[index]);
        },
      ),
    );
  }
}
