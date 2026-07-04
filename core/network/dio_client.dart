import 'package:dio/dio.dart';
import 'package:teamsync/core/network/session_manager.dart';
import 'package:teamsync/core/storage/local_storage.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();

  factory DioClient() => _instance;

  late Dio dio;

  DioClient._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: "http://93.127.194.118:9079",

        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          /// get token
          final token = await LocalStorage.getToken();

          /// add token automatically
          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }

          /// Debug logs
          print("━━━━━━━━ API REQUEST ━━━━━━━━");
          print("URL: ${options.baseUrl}${options.path}");
          print("METHOD: ${options.method}");
          print("BODY: ${options.data}");
          print("TOKEN: $token");

          handler.next(options);
        },

        onResponse: (response, handler) {
          print("━━━━━━━━ API RESPONSE ━━━━━━━━");

          print("STATUS: ${response.statusCode}");

          print("DATA: ${response.data}");

          handler.next(response);
        },

        onError: (DioException e, handler) async {
          print("━━━━━━━━ API ERROR ━━━━━━━━");

          print("STATUS CODE: ${e.response?.statusCode}");

          print("MESSAGE: ${e.message}");

          print("RESPONSE: ${e.response?.data}");

          final statusCode = e.response?.statusCode;

          if (statusCode == 401 || statusCode == 403) {
            await SessionManager.logout();
          }

          handler.next(e);
        },
      ),
    );
  }
}
