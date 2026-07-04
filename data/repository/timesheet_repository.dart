// ─── timesheet_repository.dart ───────────────────────────────────────────────

import 'package:dio/dio.dart';
import 'package:teamsync/core/network/api_base_repository.dart';
import 'package:teamsync/core/network/dio_client.dart';
import 'package:teamsync/data/model/timesheetEntry_model.dart';

class TimesheetRepository extends BaseRepository {
  final Dio _dio = DioClient().dio;

  /// Get daily entries for a given date
  Future<List<dynamic>> getDailyEntries(String targetDate) async {
    return handleRequest(() async {
      final response = await _dio.get(
        '/api/v1/timesheets/daily',
        queryParameters: {"target_date": targetDate}, // ✅ Fixed — was hardcoded
      );
      return response.data as List<dynamic>;
    });
  }

  /// Submit a single daily entry
  Future<bool> submitEntry(TimesheetEntryModel entry) async {
    return handleRequest(() async {
      await _dio.post('/api/v1/timesheets/entry', data: entry.toJson());
      return true;
    });
  }

  /// Get projects dropdown list
  Future<List<dynamic>> getProjects() async {
    return handleRequest(() async {
      final response = await _dio.get('/api/v1/projects');
      return response.data as List<dynamic>;
    });
  }

  /// Get categories dropdown list
  Future<List<dynamic>> getCategories() async {
    return handleRequest(() async {
      final response = await _dio.get('/api/v1/categories');
      return response.data as List<dynamic>;
    });
  }
}
