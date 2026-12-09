import '../entities/notice.dart';

class NoticesFailure implements Exception {
  const NoticesFailure(this.message);

  final String message;

  @override
  String toString() => 'NoticesFailure: $message';
}

abstract interface class NoticesRepository {
  Future<NoticesFeed> fetchNotices({bool unreadOnly = false});

  Future<bool> markAsRead(String id);

  Future<bool> markAsUnread(String id);

  Future<int> markAllRead();

  Future<void> resetLocalReadState();
}
