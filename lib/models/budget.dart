import 'package:expense_manager_app/models/category.dart';
class Budget {
  final int? id;
  final int categoryId;
  final num amount;
  final num? spent;
  final Category? category;

  Budget({
    this.id,
    required this.categoryId,
    required this.amount,
    this.spent,
    this.category,
  });

  factory Budget.fromJson(Map<String, dynamic> json) {
    return Budget(
      id: json['id'],
      categoryId: json['category_id'],
      amount: json['amount'],
      spent: json['spent'],
      category: json['category'] != null ? Category.fromJson(json['category']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category_id': categoryId,
      'amount': amount,
      'spent': spent,
      'category': category?.toJson(),
    };
  }
}