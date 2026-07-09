import 'package:expense_manager_app/models/category.dart';
class Budget {
  final int? id;
  final int categoryId;
  final num amount;
  final Category? category;

  Budget({
    this.id,
    required this.categoryId,
    required this.amount,
    this.category,
  });

  factory Budget.fromJson(Map<String, dynamic> json) {
    return Budget(
      id: json['id'],
      categoryId: json['category_id'],
      amount: json['amount'],
      category: json['category'] != null ? Category.fromJson(json['category']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category_id': categoryId,
      'amount': amount,
      'category': category?.toJson(),
    };
  }
}