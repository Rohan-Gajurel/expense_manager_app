import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:expense_manager_app/core/api_client.dart';
import 'package:expense_manager_app/core/api_constants.dart';
import 'package:expense_manager_app/models/category.dart';

class CategoryService {
  final ApiClient apiClient = ApiClient();
  final Dio dio = ApiClient.dio;
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<List<Category>> getCategories() async {
    final token = await storage.read(key: 'token');
    final response = await dio.get(
      ApiConstants.categories,
      options: token == null
          ? null
          : Options(headers: {'Authorization': 'Bearer $token'}),
    );

    print("Status Code: ${response.statusCode}");
    print("Response Data: ${response.data}");

    if (response.data is! List) {
      throw Exception('Unexpected response format while loading categories');
    }

    final List<dynamic> data = response.data;
    return data
        .map((json) => Category.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<void> addCategory(Category category) async {
    final token = await storage.read(key: 'token');
    await dio.post(
      ApiConstants.categories,
      data: category.toJson(),
      options: token == null
          ? null
          : Options(headers: {'Authorization': 'Bearer $token'}),
    );
  }

  Future<void> updateCategory(Category category) async {
    final token = await storage.read(key: 'token');
    await dio.put(
      "${ApiConstants.categories}/${category.id}",
      data: category.toJson(),
      options: token == null
          ? null
          : Options(headers: {'Authorization': 'Bearer $token'}),
    );
  }

  Future<void> deleteCategory(int categoryId) async {
    final token = await storage.read(key: 'token');
    await dio.delete(
      "${ApiConstants.categories}/$categoryId",
      options: token == null
          ? null
          : Options(headers: {'Authorization': 'Bearer $token'}),
    );
  }
}


