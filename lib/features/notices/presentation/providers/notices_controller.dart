import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/providers/notices_repository_provider.dart';

part 'notices_controller.freezed.dart';
part 'notices_controller.g.dart';

enum NoticeFeedbackKind {
  saveFailedSingle,
  saveFailedUnread,
  saveFailedMarkAll,
  markedReadUndo,
  markedUnreadUndo,
  markedAllRead,
}

@freezed
abstract class NoticeFeedbackEvent with _$NoticeFeedbackEvent {
  const factory NoticeFeedbackEvent({
    required int sequence,
    required NoticeFeedbackKind kind,
    String? noticeId,
  }) = _NoticeFeedbackEvent;
}

@freezed
abstract class NoticesViewState with _$NoticesViewState {
  const NoticesViewState._();

  const factory NoticesViewState({
    required List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter activeFilter,
    String? expandedNoticeId,
    @Default(<String>{}) Set<String> inFlightNoticeIds,
    @Default(false) bool isMarkingAllRead,
    NoticeFeedbackEvent? feedback,
  }) = _NoticesViewState;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  List<Notice> get visibleNotices => switch (activeFilter) {
    NoticeFilter.all => notices,
    NoticeFilter.unread =>
      notices
          .where((n) => !n.isRead || n.id == expandedNoticeId)
          .toList(growable: false),
    NoticeFilter.exams =>
      notices
          .where((n) => n.category == NoticeCategory.exams)
          .toList(growable: false),
    NoticeFilter.classes =>
      notices
          .where((n) => n.category == NoticeCategory.classes)
          .toList(growable: false),
    NoticeFilter.general =>
      notices
          .where((n) => n.category == NoticeCategory.general)
          .toList(growable: false),
  };
}

// Keep errors visible until the user taps Retry instead of silently auto-retrying.
Duration? _noRetry(int retryCount, Object error) => null;

@Riverpod(retry: _noRetry)
class NoticesController extends _$NoticesController {
  int _feedbackSeq = 0;

  @override
  FutureOr<NoticesViewState> build() async {
    final feed = await ref.read(noticesRepositoryProvider).fetchNotices();
    return NoticesViewState(notices: feed.notices);
  }

  Future<void> retryLoad() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final feed = await ref.read(noticesRepositoryProvider).fetchNotices();
      return NoticesViewState(notices: feed.notices);
    });
  }

  Future<void> refresh() async {
    final current = state.value;
    try {
      final feed = await ref.read(noticesRepositoryProvider).fetchNotices();
      state = AsyncData(
        (current ?? const NoticesViewState(notices: [])).copyWith(
          notices: feed.notices,
          feedback: null,
        ),
      );
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  void setFilter(NoticeFilter filter) {
    final current = state.value;
    if (current == null || current.activeFilter == filter) return;
    state = AsyncData(
      current.copyWith(activeFilter: filter, expandedNoticeId: null),
    );
  }

  Future<void> onNoticeTapped(String id) async {
    final current = state.value;
    if (current == null) return;

    final target = current.notices.where((n) => n.id == id).firstOrNull;
    if (target == null) return;

    final nextExpandedId = current.expandedNoticeId == id ? null : id;
    final canMarkRead =
        !target.isRead &&
        !current.inFlightNoticeIds.contains(id) &&
        !current.isMarkingAllRead;

    if (!canMarkRead) {
      state = AsyncData(current.copyWith(expandedNoticeId: nextExpandedId));
      return;
    }

    await setReadStatus(id, isRead: true, expandedId: nextExpandedId);
  }

  Future<void> swipeToggleRead(String id) async {
    final target = state.value?.notices.where((n) => n.id == id).firstOrNull;
    if (target == null) return;
    await setReadStatus(id, isRead: !target.isRead, showUndo: true);
  }

  Future<void> setReadStatus(
    String id, {
    required bool isRead,
    bool showUndo = false,
    String? expandedId,
  }) async {
    final current = state.value;
    if (current == null) return;
    if (current.inFlightNoticeIds.contains(id) || current.isMarkingAllRead) {
      return;
    }

    state = AsyncData(
      current.copyWith(
        notices: _replaceReadFlag(current.notices, id, isRead),
        expandedNoticeId: expandedId ?? current.expandedNoticeId,
        inFlightNoticeIds: {...current.inFlightNoticeIds, id},
      ),
    );

    try {
      final repo = ref.read(noticesRepositoryProvider);
      if (isRead) {
        await repo.markAsRead(id);
      } else {
        await repo.markAsUnread(id);
      }

      final latest = state.value;
      if (latest == null) return;

      state = AsyncData(
        latest.copyWith(
          inFlightNoticeIds: {...latest.inFlightNoticeIds}..remove(id),
          feedback: showUndo
              ? NoticeFeedbackEvent(
                  sequence: ++_feedbackSeq,
                  kind: isRead
                      ? NoticeFeedbackKind.markedReadUndo
                      : NoticeFeedbackKind.markedUnreadUndo,
                  noticeId: id,
                )
              : latest.feedback,
        ),
      );
    } catch (_) {
      final latest = state.value;
      if (latest == null) return;

      state = AsyncData(
        latest.copyWith(
          notices: _replaceReadFlag(latest.notices, id, !isRead),
          inFlightNoticeIds: {...latest.inFlightNoticeIds}..remove(id),
          feedback: NoticeFeedbackEvent(
            sequence: ++_feedbackSeq,
            kind: isRead
                ? NoticeFeedbackKind.saveFailedSingle
                : NoticeFeedbackKind.saveFailedUnread,
            noticeId: id,
          ),
        ),
      );
    }
  }

  Future<void> markAllRead() async {
    final current = state.value;
    if (current == null ||
        current.isMarkingAllRead ||
        current.inFlightNoticeIds.isNotEmpty ||
        current.unreadCount == 0) {
      return;
    }

    final previousFlags = {for (final n in current.notices) n.id: n.isRead};
    state = AsyncData(
      current.copyWith(
        notices: [for (final n in current.notices) n.copyWith(isRead: true)],
        isMarkingAllRead: true,
      ),
    );

    try {
      await ref.read(noticesRepositoryProvider).markAllRead();
      final latest = state.value;
      if (latest == null) return;

      state = AsyncData(
        latest.copyWith(
          isMarkingAllRead: false,
          feedback: NoticeFeedbackEvent(
            sequence: ++_feedbackSeq,
            kind: NoticeFeedbackKind.markedAllRead,
          ),
        ),
      );
    } catch (_) {
      final latest = state.value;
      if (latest == null) return;

      state = AsyncData(
        latest.copyWith(
          notices: [
            for (final n in latest.notices)
              n.copyWith(isRead: previousFlags[n.id] ?? n.isRead),
          ],
          isMarkingAllRead: false,
          feedback: NoticeFeedbackEvent(
            sequence: ++_feedbackSeq,
            kind: NoticeFeedbackKind.saveFailedMarkAll,
          ),
        ),
      );
    }
  }

  Future<void> resetReadState() async {
    await ref.read(noticesRepositoryProvider).resetLocalReadState();
    await retryLoad();
  }

  List<Notice> _replaceReadFlag(List<Notice> list, String id, bool isRead) {
    return [
      for (final notice in list)
        if (notice.id == id) notice.copyWith(isRead: isRead) else notice,
    ];
  }
}
