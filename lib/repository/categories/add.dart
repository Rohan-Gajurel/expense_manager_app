import 'package:flutter/material.dart';
import 'package:expense_manager_app/core/category_service.dart';
import 'package:expense_manager_app/models/category.dart';
import 'package:expense_manager_app/repository/screens/transactions/add.dart';

class AddCategoryScreen extends StatefulWidget {
  const AddCategoryScreen({super.key});

  @override
  State<AddCategoryScreen> createState() => _AddCategoryScreenState();
}

class _AddCategoryScreenState extends State<AddCategoryScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController typeController = TextEditingController();

  final CategoryService categoryService = CategoryService();

  Future<void> submitCategory() async {
    final String name = nameController.text.trim();
    final String type = typeController.text.trim();

    if (name.isEmpty || type.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill in all fields")),
      );
      return;
    }

    try {
      await categoryService.addCategory(Category(name: name, type: type));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to add category: $e")));
      return;
    }
    Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => AddTransactionScreen(),
        ),
      );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Category added successfully")),
    );

    // Clear the text fields after submission
    nameController.clear();
    typeController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Transaction")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Category Name",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Enter category name",
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter category name";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              const Text("Type", style: TextStyle(fontWeight: FontWeight.bold)),

              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: "expense",
                items: const [
                  DropdownMenuItem(value: "expense", child: Text("Expense")),
                  DropdownMenuItem(value: "income", child: Text("Income")),
                ],
                onChanged: (value) {
                  setState(() {
                    typeController.text = value!;
                  });
                },
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: submitCategory,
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
