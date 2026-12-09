import 'package:dio/dio.dart';

import '../../domain/entities/notice.dart';
import '../../domain/repositories/notices_repository.dart';
import '../datasources/mock_notices_adapter.dart';
import '../datasources/notices_remote_datasource.dart';

class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl({
    required NoticesRemoteDataSource remoteDataSource,
    required MockNoticesAdapter mockAdapter,
  }) : _remote = remoteDataSource,
       _mockAdapter = mockAdapter;

  final NoticesRemoteDataSource _remote;
  final MockNoticesAdapter _mockAdapter;

  @override
  Future<NoticesFeed> fetchNotices({bool unreadOnly = false}) async {
    try {
      final dto = await _remote.getNotices(unreadOnly: unreadOnly);
      return dto.toDomain();
    } on DioException catch (e) {
      throw NoticesFailure(e.message ?? 'Failed to load notices');
    } catch (e) {
      throw NoticesFailure(e.toString());
    }
  }

  @override
  Future<bool> markAsRead(String id) async {
    try {
      final res = await _remote.markAsRead(id);
      return res.isRead;
    } on DioException catch (e) {
      throw NoticesFailure(e.message ?? 'Failed to mark notice as read');
    }
  }

  @override
  Future<bool> markAsUnread(String id) async {
    try {
      final res = await _remote.markAsUnread(id);
      return res.isRead;
    } on DioException catch (e) {
      throw NoticesFailure(e.message ?? 'Failed to mark notice as unread');
    }
  }

  @override
  Future<int> markAllRead() async {
    try {
      final res = await _remote.markAllRead();
      return res.updated;
    } on DioException catch (e) {
      throw NoticesFailure(e.message ?? 'Failed to mark all notices as read');
    }
  }

  @override
  Future<void> resetLocalReadState() => _mockAdapter.resetToDefaults();
}
