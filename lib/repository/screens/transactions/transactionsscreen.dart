import 'package:flutter/material.dart';
import 'package:expense_manager_app/core/auth_service.dart';
import 'package:expense_manager_app/repository/widgets/uihelper.dart';
import 'package:expense_manager_app/core/transaction_service.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  final AuthService authService = AuthService();
  final TransactionService transactionService = TransactionService();

  List transactions = [];
  List filteredTransactions = [];
  String name = "";
  String selectedFilter = "All"; // Track selected filter

  @override
  void initState() {
    super.initState();
    loadUser();
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    try {
      final response = await transactionService.getTransactions();

      setState(() {
        transactions = response;
        _applyFilter(selectedFilter);
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to load transactions: $e")),
      );
    }
  }

  void _applyFilter(String filter) {
    setState(() {
      selectedFilter = filter;
      if (filter == "Income") {
        filteredTransactions = transactions
            .where((t) => t.category.type == "income")
            .toList();
      } else if (filter == "Expenses") {
        filteredTransactions = transactions
            .where((t) => t.category.type == "expense")
            .toList();
      } else {
        filteredTransactions = transactions;
      }
    });
  }

  // Group transactions by date
  Map<String, List> _groupTransactionsByDate() {
    Map<String, List> grouped = {};
    for (var transaction in filteredTransactions) {
      String dateKey = transaction.date;
      if (!grouped.containsKey(dateKey)) {
        grouped[dateKey] = [];
      }
      grouped[dateKey]!.add(transaction);
    }
    return grouped;
  }

  Future<void> loadUser() async {
    try {
      final response = await authService.getUser();
      setState(() {
        name = response.data['name'];
      });
    } catch (e) {
      print('Error loading user: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 20.0,
                right: 20.0,
                top: 16.0,
              ),
              child: Row(
                children: [
                  Spacer(),
                  Text(
                    "Transactions",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Spacer(),
                  IconButton(
                    icon: Icon(Icons.menu_outlined, color: Colors.black54),
                    onPressed: () {
                      // Handle menu action
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search transactions',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Color(0xFFF5F6F8),
                ),
              ),
            ),
            SizedBox(height: 15),
            // Filter and sort options
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              decoration: BoxDecoration(
                color: Color(0xFFF5F6F8),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.all(8),
                        backgroundColor: selectedFilter == "All"
                            ? Colors.blue
                            : Colors.white,
                      ),
                      onPressed: () => _applyFilter("All"),
                      child: Uihelper.customText(
                        text: "All",
                        size: 14,
                        color: selectedFilter == "All"
                            ? Colors.white
                            : Colors.black54,
                        fontweight: FontWeight.w600,
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.all(8),
                        backgroundColor: selectedFilter == "Income"
                            ? const Color.fromARGB(255, 24, 150, 30)
                            : Colors.white,
                      ),
                      onPressed: () => _applyFilter("Income"),
                      child: Uihelper.customText(
                        text: "Income",
                        size: 14,
                        color: selectedFilter == "Income"
                            ? Colors.white
                            : Colors.black54,
                        fontweight: FontWeight.w600,
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.all(8),
                        backgroundColor: selectedFilter == "Expenses"
                            ? Colors.redAccent
                            : Colors.white,
                      ),
                      onPressed: () => _applyFilter("Expenses"),
                      child: Uihelper.customText(
                        text: "Expenses",
                        size: 14,
                        color: selectedFilter == "Expenses"
                            ? Colors.white
                            : Colors.black54,
                        fontweight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15),
            if (filteredTransactions.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    "No transactions found",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              )
            else
              ..._groupTransactionsByDate().entries.map((entry) {
                String date = entry.key;
                List transactions = entry.value;

                return Column(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(235, 245, 246, 248),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Text(
                          date,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                    ...transactions.map((transaction) {
                      return ListTile(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 2,
                        ),
                        leading: CircleAvatar(
                          backgroundColor: const Color(0xFFF5F6F8),
                          child: Icon(
                            transaction.category.type == "income"
                                ? Icons.arrow_downward
                                : Icons.arrow_upward,
                            color: transaction.category.type == "income"
                                ? const Color.fromARGB(255, 24, 150, 30)
                                : Colors.redAccent,
                            size: 20,
                          ),
                        ),
                        title: Text(
                          transaction.title ?? "Unknown",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                        subtitle: Text(
                          transaction.date,
                          style: TextStyle(color: Colors.black54, fontSize: 13),
                        ),
                        trailing: Text(
                          transaction.amount != null
                              ? transaction.formattedAmount
                              : "N/A",
                          style: TextStyle(
                            color: transaction.category.type == "income"
                                ? const Color.fromARGB(255, 24, 150, 30)
                                : Colors.redAccent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    }).toList(),
                    SizedBox(height: 10),
                  ],
                );
              }).toList(),
          ],
        ),
      ),
    );
  }
}
