import 'package:dio/dio.dart';
import 'package:teamsync/core/network/api_exceptions.dart';

class BaseRepository {
  Future<T> handleRequest<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  ApiException _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return ApiException(message: "Connection timeout. Please try again.");

      case DioExceptionType.sendTimeout:
        return ApiException(message: "Request timeout. Please try again.");

      case DioExceptionType.receiveTimeout:
        return ApiException(message: "Server is taking too long to respond.");

      case DioExceptionType.connectionError:
        return ApiException(message: "No internet connection.");

      case DioExceptionType.cancel:
        return ApiException(message: "Request cancelled.");

      case DioExceptionType.badCertificate:
        return ApiException(message: "Invalid SSL certificate.");

      case DioExceptionType.badResponse:
        return _handleStatusCode(e.response);

      case DioExceptionType.unknown:
      default:
        return ApiException(
          message:
              _extractMessage(e.response?.data) ??
              e.message ??
              "Unexpected error occurred.",
        );
    }
  }

  ApiException _handleStatusCode(Response? response) {
    final message = _extractMessage(response?.data);

    switch (response?.statusCode) {
      case 400:
        return ApiException(message: message ?? "Bad Request", statusCode: 400);

      case 401:
        return ApiException(
          message: message ?? "Session expired. Please login again.",
          statusCode: 401,
        );

      case 403:
        return ApiException(
          message: message ?? "Access denied.",
          statusCode: 403,
        );

      case 404:
        return ApiException(
          message: message ?? "Resource not found.",
          statusCode: 404,
        );

      case 409:
        return ApiException(
          message: message ?? "Data already exists.",
          statusCode: 409,
        );

      case 422:
        return ApiException(
          message: message ?? "Validation error.",
          statusCode: 422,
        );

      case 500:
        return ApiException(
          message: message ?? "Internal server error.",
          statusCode: 500,
        );

      case 502:
      case 503:
      case 504:
        return ApiException(
          message: message ?? "Server unavailable. Please try later.",
          statusCode: response?.statusCode,
        );

      default:
        return ApiException(
          message: message ?? "Something went wrong.",
          statusCode: response?.statusCode,
        );
    }
  }

  String? _extractMessage(dynamic data) {
    if (data == null) return null;

    /// Plain string response
    if (data is String) {
      return data;
    }

    /// JSON object response
    if (data is Map<String, dynamic>) {
      /// FastAPI
      if (data["detail"] != null) {
        final detail = data["detail"];

        /// detail: "Invalid credentials"
        if (detail is String) {
          return detail;
        }

        /// detail: [...]
        if (detail is List && detail.isNotEmpty) {
          final first = detail.first;

          if (first is Map<String, dynamic>) {
            return first["msg"]?.toString() ??
                first["message"]?.toString() ??
                "Validation error";
          }

          return first.toString();
        }
      }

      /// Common API formats
      return data["message"]?.toString() ??
          data["msg"]?.toString() ??
          data["error"]?.toString() ??
          data["errors"]?.toString();
    }

    return data.toString();
  }
}
