import 'package:expense_manager_app/core/api_client.dart';
import 'package:expense_manager_app/core/api_constants.dart';
import 'package:expense_manager_app/models/budget.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:dio/dio.dart';

class BudgetService {
  final ApiClient apiClient = ApiClient();
  final Dio dio = ApiClient.dio;
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<List<Budget>> fetchBudgets() async {
    final token = await storage.read(key: 'token');
    final response = await dio.get(
      ApiConstants.budgets,
      options: token == null
          ? null
          : Options(headers: {'Authorization': 'Bearer $token'}),
    );

    if (response.data is! List) {
      throw Exception('Unexpected response format while loading budgets');
    }

    final List<dynamic> data = response.data;
    return data
        .map((json) => Budget.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<void> addBudget(Budget budget, double amount) async {
    final token = await storage.read(key: 'token');
    await dio.post(
      ApiConstants.budgets,
      data: budget.toJson(),
      options: token == null
          ? null
          : Options(headers: {'Authorization': 'Bearer $token'}),
    );
  }
}
