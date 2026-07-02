import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'api_client.dart';
import 'api_constants.dart';

class AuthService {
  final Dio dio = ApiClient.dio;
  final storage = const FlutterSecureStorage();

  Future<Response> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    final response = await dio.post(
      ApiConstants.register,
      data: {
        'name': name,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
      },
    );

    await storage.write(key: "token", value: response.data['token']);
    return response;
  }

  Future<Response> login({
    required String email,
    required String password,
  }) async {
    final response = await dio.post(
      ApiConstants.login,
      data: {"email": email, "password": password},
    );

    await storage.write(key: "token", value: response.data["token"]);

    return response;
  }

  Future<Response> getUser() async {
    final token = await storage.read(key: "token");

    return dio.get(
      ApiConstants.user,
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  Future<Response> logout() async {
    final token = await storage.read(key: "token");

    final response = await dio.post(
      ApiConstants.logout,
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );

    await storage.delete(key: "token");

    return response;
  }
}
