import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:expense_manager_app/core/api_client.dart';
import 'package:expense_manager_app/core/api_constants.dart';
import 'package:expense_manager_app/models/transaction.dart';

class TransactionService {
  final ApiClient apiClient = ApiClient();
  final Dio dio = ApiClient.dio;
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<List<Transaction>> getTransactions() async {
    final token = await storage.read(key: 'token');
    final response = await dio.get(
      ApiConstants.transactions,
      options: token == null
          ? null
          : Options(headers: {'Authorization': 'Bearer $token'}),
    );

    final List<Transaction> transactions = [];

    if (response.data is List) {
      final List<dynamic> data = response.data;
      transactions.addAll(
        data.map((json) => Transaction.fromJson(json as Map<String, dynamic>)),
      );
    } else if (response.data is Map) {
      final Map<String, dynamic> data = response.data as Map<String, dynamic>;

      for (final value in data.values) {
        if (value is! List) {
          continue;
        }

        for (final item in value) {
          transactions.add(Transaction.fromJson(item as Map<String, dynamic>));
        }
      }
    } else {
      throw Exception('Unexpected response format while loading transactions');
    }

    transactions.sort((left, right) => right.dateTime.compareTo(left.dateTime));
    return transactions;
  }

  Future<void> addTransaction(Transaction transaction) async {
    final token = await storage.read(key: 'token');
    await dio.post(
      ApiConstants.transactions,
      data: transaction.toJson(),
      options: token == null
          ? null
          : Options(headers: {'Authorization': 'Bearer $token'}),
    );
  }

  Future<void> updateTransaction(Transaction transaction) async {
    final token = await storage.read(key: 'token');
    await dio.put(
      "${ApiConstants.transactions}/${transaction.id}",
      data: transaction.toJson(),
      options: token == null
          ? null
          : Options(headers: {'Authorization': 'Bearer $token'}),
    );
  }

  Future<void> deleteTransaction(int transactionId) async {
    final token = await storage.read(key: 'token');
    await dio.delete(
      "${ApiConstants.transactions}/$transactionId",
      options: token == null
          ? null
          : Options(headers: {'Authorization': 'Bearer $token'}),
    );
  }
}


