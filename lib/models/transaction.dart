import 'package:expense_manager_app/models/category.dart';

class Transaction {
  final int? id;
  final int categoryId;
  final String title;
  final double amount;
  final DateTime dateTime;
  final Category category;


  Transaction({
    this.id,
    required this.categoryId,
    required this.title,
    required this.amount,
    required this.dateTime,
    required this.category,
  });

  // Formatted date string for display
  String get date => dateTime.toLocal().toString().split(' ')[0];

  // Formatted amount with currency
  String get formattedAmount {
    final prefix = category.type == "income" ? '+' : '-';
    return '$prefix\$${amount.toStringAsFixed(2)}';
  }

  factory Transaction.fromJson(Map<String, dynamic> json) {
    // Handle amount as either string or number
    double parsedAmount = 0;
    if (json['amount'] is String) {
      parsedAmount = double.tryParse(json['amount']) ?? 0;
    } else if (json['amount'] is num) {
      parsedAmount = (json['amount'] as num).toDouble();
    }

    return Transaction(
      id: json['id'],
      categoryId: json['category_id'] ?? 0,
      title: json['title'] ?? 'Unknown',
      amount: parsedAmount,
      dateTime: DateTime.parse(json['date'] ?? DateTime.now().toString()),
      category: Category.fromJson(json['category'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category_id': categoryId,
      'title': title,
      'amount': amount,
      'date': dateTime.toIso8601String(),
      'category': category.toJson(),
    };
  }
}
