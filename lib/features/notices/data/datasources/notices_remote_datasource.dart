import 'package:dio/dio.dart';

import '../models/notice_dto.dart';

class NoticesRemoteDataSource {
  NoticesRemoteDataSource(this._dio);

  final Dio _dio;

  Future<NoticesResponseDto> getNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );
    return NoticesResponseDto.fromJson(response.data!);
  }

  Future<MarkReadResponseDto> markAsRead(String id) async {
    final response = await _dio.post<Map<String, dynamic>>('/notices/$id/read');
    return MarkReadResponseDto.fromJson(response.data!);
  }

  Future<MarkReadResponseDto> markAsUnread(String id) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/notices/$id/unread',
    );
    return MarkReadResponseDto.fromJson(response.data!);
  }

  Future<MarkAllReadResponseDto> markAllRead() async {
    final response = await _dio.post<Map<String, dynamic>>('/notices/read-all');
    return MarkAllReadResponseDto.fromJson(response.data!);
  }
}
