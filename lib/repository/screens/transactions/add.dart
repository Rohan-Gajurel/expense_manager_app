import 'package:expense_manager_app/models/transaction.dart';
import 'package:flutter/material.dart';
import 'package:expense_manager_app/core/category_service.dart';
import 'package:expense_manager_app/models/category.dart';
import 'package:intl/intl.dart';
import 'package:expense_manager_app/repository/categories/add.dart';
import 'package:expense_manager_app/core/transaction_service.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();

  final CategoryService categoryService = CategoryService();
  final TransactionService transactionService = TransactionService();

  final TextEditingController amountController = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController dateController = TextEditingController();

  List<Category> categories = [];
  Category? selectedCategory;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  Future<void> loadCategories() async {
    try {
      final response = await categoryService.getCategories();

      if (!mounted) return;

      setState(() {
        categories = response;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to load categories: $e")));
    }
  }

  Future<void> pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      dateController.text = DateFormat("yyyy-MM-dd").format(pickedDate);
    }
  }

  @override
  void dispose() {
    amountController.dispose();
    titleController.dispose();
    dateController.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (selectedCategory == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please select a category")));
      return;
    }

    if (amountController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a valid amount")),
      );
      return;
    }

    if(double.tryParse(amountController.text) == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a valid amount")),
      );
      return;
    }

    if (dateController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a date")),
      );
      return;
    }

    if (titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a title")),
      );
      return;
    }

    try {
      // Assuming you have a TransactionService to handle transaction submission
      await transactionService.addTransaction(
        Transaction(
          amount: double.parse(amountController.text),
          title: titleController.text,
          dateTime: DateTime.parse(dateController.text),
          categoryId: selectedCategory!.id!,
          category: selectedCategory!,
        ),
      );

      setState(() {
        selectedCategory = null;
        amountController.clear();
        titleController.clear();
        dateController.clear();
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to submit transaction: $e")));
      return;
    }

    print("Amount : ${amountController.text}");
    print("Title : ${titleController.text}");
    print("Date : ${dateController.text}");
    print("Category : ${selectedCategory?.name}");

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text(" Transaction submitted successfully")));
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Add Transaction")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Title",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Enter title",
                ),
              ),

              const SizedBox(height: 20),


              const Text(
                "Amount",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              TextFormField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Enter amount",
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter amount";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              const Text("Date", style: TextStyle(fontWeight: FontWeight.bold)),

              const SizedBox(height: 8),

              TextFormField(
                controller: dateController,
                readOnly: true,
                onTap: pickDate,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Select date",
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Select date";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              const Text(
                "Category",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: categories.map((category) {
                      bool selected = selectedCategory?.id == category.id;

                      return ChoiceChip(
                        label: Text(category.name),
                        backgroundColor: category.type == "income"
                            ? const Color.fromARGB(255, 113, 209, 117)
                            : const Color.fromARGB(255, 235, 130, 122),
                        selected: selected,
                        onSelected: (_) {
                          setState(() {
                            selectedCategory = category.id == selectedCategory?.id ? null : category;
                          });
                        },
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AddCategoryScreen(),
                      ),
                    ).then((_) => loadCategories());
                  },
                  child: const Text("Add"),
                ),
              ],
            ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: submit,
                  child: const Text("Submit", style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
