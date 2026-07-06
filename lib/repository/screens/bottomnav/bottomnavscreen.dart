import 'package:expense_manager_app/repository/screens/budgets/budgetsscreen.dart';
import 'package:expense_manager_app/repository/screens/transactions/transactionsscreen.dart';
import 'package:expense_manager_app/repository/screens/settings/settingsscree.dart';
import 'package:expense_manager_app/repository/screens/home/homescreen.dart';
import 'package:flutter/material.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int currentIndex = 0;
  List<Widget> pages = [
    HomeScreen(),
    TransactionsScreen(),
    BudgetsScreen(),
    SettingsScreen(),

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.article), label: "Transactions"),
        BottomNavigationBarItem(icon: Icon(Icons.category), label: "Budgets"),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
      ],type: BottomNavigationBarType.fixed, currentIndex: currentIndex, onTap: (index) {
        setState(() {
          currentIndex = index;
        });
      }),
    );
  }
}