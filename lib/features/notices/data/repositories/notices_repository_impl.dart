import 'package:dio/dio.dart';

import '../../domain/entities/notice.dart';
import '../../domain/repositories/notices_repository.dart';
import '../datasources/mock_notices_adapter.dart';
import '../models/notice_dto.dart';

class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl({
    required Dio dio,
    required MockNoticesAdapter mockAdapter,
  }) : _dio = dio,
       _mockAdapter = mockAdapter;

  final Dio _dio;
  final MockNoticesAdapter _mockAdapter;

  @override
  Future<NoticesFeed> fetchNotices({bool unreadOnly = false}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly ? {'filter': 'unread'} : null,
      );
      return NoticesResponseDto.fromJson(response.data!).toDomain();
    } on DioException catch (e) {
      throw NoticesFailure(e.message ?? 'Failed to load notices');
    } catch (e) {
      throw NoticesFailure(e.toString());
    }
  }

  @override
  Future<bool> markAsRead(String id) => _setReadFlag(id, read: true);

  @override
  Future<bool> markAsUnread(String id) => _setReadFlag(id, read: false);

  Future<bool> _setReadFlag(String id, {required bool read}) async {
    try {
      final path = read ? '/notices/$id/read' : '/notices/$id/unread';
      final response = await _dio.post<Map<String, dynamic>>(path);
      return MarkReadResponseDto.fromJson(response.data!).isRead;
    } on DioException catch (e) {
      throw NoticesFailure(e.message ?? 'Failed to update notice');
    }
  }

  @override
  Future<int> markAllRead() async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      return MarkAllReadResponseDto.fromJson(response.data!).updated;
    } on DioException catch (e) {
      throw NoticesFailure(e.message ?? 'Failed to mark all notices as read');
    }
  }

  @override
  Future<void> resetLocalReadState() => _mockAdapter.resetToDefaults();
}
