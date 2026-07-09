import 'package:flutter/material.dart';
import 'package:expense_manager_app/core/budget_service.dart';
import 'package:expense_manager_app/models/budget.dart';
import 'package:expense_manager_app/repository/screens/budgets/addbudgetscreen.dart';
class BudgetsScreen extends StatefulWidget {
  const BudgetsScreen({super.key});

  @override
  State<BudgetsScreen> createState() => _BudgetsScreenState();
}

class _BudgetsScreenState extends State<BudgetsScreen> {
  final BudgetService budgetService = BudgetService();

  List<Budget> budgets = [];

  void initState() {
    super.initState();
    loadBudgets();
  }

  Future<void> loadBudgets() async {
    try {
      final response = await budgetService.fetchBudgets();

      setState(() {
        budgets = response;
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to load budgets: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Budgets"), actions: [
        ElevatedButton(
          child: const Text("Add Budget"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AddBudgetScreen()),
            );
          },
        ),
        ElevatedButton(onPressed: loadBudgets, child: Icon(Icons.refresh)), 
      ]),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: budgets.length,
                itemBuilder: (context, index) {
                  final budget = budgets[index];
                  return ListTile(
                    title: Text('Category: ${budget.category?.name ?? "Unknown"}'),
                    subtitle: Text('Amount: \$${budget.amount}'),
                  );
                },
              ),
            ),
          ]
        ),
      ),
    );
  }
}