import 'package:dio/dio.dart';
import 'package:teamsync/core/network/api_base_repository.dart';
import 'package:teamsync/core/network/dio_client.dart';

class AttendanceRepository extends BaseRepository {
  final Dio _dio = DioClient().dio;

  /// Today's Attendance

  Future<dynamic> getTodayAttendance() async {
    return handleRequest(() async {
      final response = await _dio.get('/api/v1/attendances/today');

      return response.data;
    });
  }

  /// Check In

  Future<String> checkIn({required String status, required String note}) async {
    return handleRequest(() async {
      final response = await _dio.post(
        '/api/v1/attendances/today/check-in',
        data: {"status": status, "note": note},
      );

      return response.data.toString();
    });
  }

  /// Check Out

  Future<String> checkOut({
    required String status,
    required String note,
  }) async {
    return handleRequest(() async {
      final response = await _dio.post(
        '/api/v1/attendances/today/check-out',
        data: {"status": status, "note": note},
      );

      return response.data.toString();
    });
  }

  /// Attendance History

  Future<List<dynamic>> getMyAttendance() async {
    return handleRequest(() async {
      final response = await _dio.get('/api/v1/attendances/my');

      return response.data;
    });
  }

  /// Weekly Summary

  Future<dynamic> getWeeklySummary() async {
    return handleRequest(() async {
      final response = await _dio.get('/api/v1/attendances/weekly-summary');

      return response.data;
    });
  }
}
