import 'package:dio/dio.dart';
import 'package:teamsync/core/network/api_base_repository.dart';

import 'package:teamsync/core/network/dio_client.dart';
import 'package:teamsync/core/storage/local_storage.dart';

class AuthRepository extends BaseRepository {
  final Dio _dio = DioClient().dio;

  Future<String> signup({
    required String fullName,
    required String email,
    required String password,
    required String employeeCode,
    required String department,
    required String designation,
  }) async {
    return handleRequest(() async {
      final response = await _dio.post(
        "/api/v1/auth/signup",
        data: {
          "full_name": fullName,
          "email": email,
          "password": password,
          "employee_code": employeeCode,
          "department": department,
          "designation": designation,
        },
      );

      return response.data["msg"] ?? "Signup successful";
    });
  }

  Future<String> login({
    required String username,
    required String password,
  }) async {
    return handleRequest(() async {
      final response = await _dio.post(
        "/api/v1/auth/login",
        data: {"username": username, "password": password},
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );

      final token = response.data["access_token"];

      if (token == null) {
        throw Exception("Access token not found");
      }

      await LocalStorage.saveToken(token);

      return token;
    });
  }

  Future<Map<String, dynamic>> getCurrentUser() async {
    return handleRequest(() async {
      final response = await _dio.get("/api/v1/users/me");

      print("Current user data: ${response.data}"); // Debugging line

      return Map<String, dynamic>.from(response.data);
    });
  }

  Future<void> logout() async {
    await LocalStorage.clear();
  }

  Future<Map<String, dynamic>> forgotPassword({required String email}) async {
    return handleRequest(() async {
      final response = await _dio.post(
        "/api/v1/auth/forgot-password",
        data: {"email": email},
      );

      return Map<String, dynamic>.from(response.data);
    });
  }

  Future<String> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    return handleRequest(() async {
      final response = await _dio.post(
        "/api/v1/auth/reset-password",
        data: {"token": token, "new_password": newPassword},
      );

      if (response.data is String) {
        return response.data;
      }

      return response.data["message"] ?? "Password reset successful";
    });
  }
}
