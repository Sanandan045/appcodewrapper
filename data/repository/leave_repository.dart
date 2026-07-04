import 'package:dio/dio.dart';
import 'package:teamsync/core/network/api_base_repository.dart';

import 'package:teamsync/core/network/dio_client.dart';

class LeaveRepository extends BaseRepository {
  final Dio _dio = DioClient().dio;

  Future<String> applyLeave({
    required String leaveType,
    required String fromDate,
    required String toDate,
    required int days,
    required String reason,
  }) async {
    return handleRequest(() async {
      final response = await _dio.post(
        '/api/v1/leaves/',
        data: {
          "leave_type": leaveType,
          "from_date": fromDate,
          "to_date": toDate,
          "days": days,
          "reason": reason,
        },
      );

      return response.data.toString();
    });
  }

  Future<List<dynamic>> getMyLeaves() async {
    return handleRequest(() async {
      final response = await _dio.get('/api/v1/leaves/my');

      return response.data;
    });
  }

  Future<void> cancelLeave(String leaveId) async {
    return handleRequest(() async {
      await _dio.put('/api/v1/leaves/$leaveId/cancel');
    });
  }

  Future<List<Map<String, dynamic>>> getHolidays() async {
    return handleRequest(() async {
      final response = await _dio.get("/api/v1/holidays");

      return List<Map<String, dynamic>>.from(response.data);
    });
  }
}
