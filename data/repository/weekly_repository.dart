import 'package:dio/dio.dart';
import 'package:teamsync/core/network/api_base_repository.dart';

import 'package:teamsync/core/network/dio_client.dart';

class WeeklyRepository extends BaseRepository {
  final Dio _dio = DioClient().dio;

  /// Get Current Week
  Future<Map<String, dynamic>> getCurrentWeek({String? targetDate}) async {
    return handleRequest(() async {
      final response = await _dio.get(
        '/api/v1/timesheets/week-current',
        queryParameters: targetDate != null
            ? {"target_date": targetDate}
            : null,
      );

      return Map<String, dynamic>.from(response.data);
    });
  }

  /// Get Weekly Timesheet Details
  Future<Map<String, dynamic>> getWeeklyTimesheet(String weekId) async {
    return handleRequest(() async {
      final response = await _dio.get('/api/v1/timesheets/week/$weekId');
      print("Weekly Timesheet Response: ${response.data}");
      return Map<String, dynamic>.from(response.data);
    });
  }

  /// Submit Weekly Timesheet
  Future<String> submitWeek(String weekId) async {
    return handleRequest(() async {
      final response = await _dio.post(
        '/api/v1/timesheets/week/$weekId/submit',
      );

      return response.data.toString();
    });
  }
}
