import 'package:dio/dio.dart';
import 'package:teamsync/core/network/api_base_repository.dart';
import 'package:teamsync/core/network/dio_client.dart';

class NotificationRepository extends BaseRepository {
  final Dio _dio = DioClient().dio;

  /// Get Notifications

  Future<List<dynamic>> getNotifications() async {
    return handleRequest(() async {
      final response = await _dio.get('/api/v1/notifications/');

      return response.data;
    });
  }

  /// Mark Read

  Future<void> markAsRead(String notificationId) async {
    return handleRequest(() async {
      await _dio.put('/api/v1/notifications/$notificationId/read');
    });
  }

  /// Mark All Read

  Future<void> markAllRead() async {
    return handleRequest(() async {
      await _dio.put('/api/v1/notifications/read-all');
    });
  }
}
