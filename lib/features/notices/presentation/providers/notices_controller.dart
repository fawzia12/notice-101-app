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

  List<Notice> get visibleNotices {
    return switch (activeFilter) {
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
}

Duration? _noRetry(int retryCount, Object error) => null;

@Riverpod(retry: _noRetry)
class NoticesController extends _$NoticesController {
  int _feedbackSequence = 0;

  @override
  FutureOr<NoticesViewState> build() async {
    final repo = ref.read(noticesRepositoryProvider);
    final feed = await repo.fetchNotices();
    return NoticesViewState(notices: feed.notices);
  }

  Future<void> retryLoad() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(noticesRepositoryProvider);
      final feed = await repo.fetchNotices();
      return NoticesViewState(notices: feed.notices);
    });
  }

  Future<void> refresh() async {
    final current = state.value;
    try {
      final repo = ref.read(noticesRepositoryProvider);
      final feed = await repo.fetchNotices();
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

    final targetIndex = current.notices.indexWhere((n) => n.id == id);
    if (targetIndex == -1) return;

    final nextExpandedId = current.expandedNoticeId == id ? null : id;
    final target = current.notices[targetIndex];

    // If already read or already saving, only toggle in-place expansion.
    if (target.isRead ||
        current.inFlightNoticeIds.contains(id) ||
        current.isMarkingAllRead) {
      state = AsyncData(current.copyWith(expandedNoticeId: nextExpandedId));
      return;
    }

    await _optimisticallySetRead(
      id: id,
      targetRead: true,
      nextExpandedId: nextExpandedId,
      emitUndoOnSuccess: false,
    );
  }

  Future<void> swipeToggleRead(String id) async {
    final current = state.value;
    if (current == null) return;
    if (current.inFlightNoticeIds.contains(id) || current.isMarkingAllRead) {
      return;
    }

    final target = current.notices.where((n) => n.id == id).firstOrNull;
    if (target == null) return;

    await _optimisticallySetRead(
      id: id,
      targetRead: !target.isRead,
      nextExpandedId: current.expandedNoticeId,
      emitUndoOnSuccess: true,
    );
  }

  Future<void> setNoticeReadSilent(String id, {required bool isRead}) async {
    final current = state.value;
    if (current == null) return;
    if (current.inFlightNoticeIds.contains(id) || current.isMarkingAllRead) {
      return;
    }

    await _optimisticallySetRead(
      id: id,
      targetRead: isRead,
      nextExpandedId: current.expandedNoticeId,
      emitUndoOnSuccess: false,
    );
  }

  Future<void> retryMarkRead(String id) async {
    final current = state.value;
    if (current == null) return;
    if (current.inFlightNoticeIds.contains(id) || current.isMarkingAllRead) {
      return;
    }

    await _optimisticallySetRead(
      id: id,
      targetRead: true,
      nextExpandedId: current.expandedNoticeId,
      emitUndoOnSuccess: false,
    );
  }

  Future<void> retryMarkUnread(String id) async {
    final current = state.value;
    if (current == null) return;
    if (current.inFlightNoticeIds.contains(id) || current.isMarkingAllRead) {
      return;
    }

    await _optimisticallySetRead(
      id: id,
      targetRead: false,
      nextExpandedId: current.expandedNoticeId,
      emitUndoOnSuccess: false,
    );
  }

  Future<void> _optimisticallySetRead({
    required String id,
    required bool targetRead,
    required String? nextExpandedId,
    required bool emitUndoOnSuccess,
  }) async {
    final current = state.value;
    if (current == null) return;

    final previousNotices = current.notices;
    final updatedNotices = [
      for (final notice in previousNotices)
        if (notice.id == id) notice.copyWith(isRead: targetRead) else notice,
    ];

    state = AsyncData(
      current.copyWith(
        notices: updatedNotices,
        expandedNoticeId: nextExpandedId,
        inFlightNoticeIds: {...current.inFlightNoticeIds, id},
      ),
    );

    try {
      final repo = ref.read(noticesRepositoryProvider);
      if (targetRead) {
        await repo.markAsRead(id);
      } else {
        await repo.markAsUnread(id);
      }

      final latest = state.value;
      if (latest == null) return;
      final remainingInFlight = {...latest.inFlightNoticeIds}..remove(id);

      state = AsyncData(
        latest.copyWith(
          inFlightNoticeIds: remainingInFlight,
          feedback: emitUndoOnSuccess
              ? NoticeFeedbackEvent(
                  sequence: ++_feedbackSequence,
                  kind: targetRead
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
      final remainingInFlight = {...latest.inFlightNoticeIds}..remove(id);
      final rolledBack = [
        for (final notice in latest.notices)
          if (notice.id == id) notice.copyWith(isRead: !targetRead) else notice,
      ];

      state = AsyncData(
        latest.copyWith(
          notices: rolledBack,
          inFlightNoticeIds: remainingInFlight,
          feedback: NoticeFeedbackEvent(
            sequence: ++_feedbackSequence,
            kind: targetRead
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
    if (current == null) return;
    if (current.isMarkingAllRead ||
        current.inFlightNoticeIds.isNotEmpty ||
        current.unreadCount == 0) {
      return;
    }

    final previousReadFlags = {
      for (final notice in current.notices) notice.id: notice.isRead,
    };

    final optimistic = [
      for (final notice in current.notices) notice.copyWith(isRead: true),
    ];

    state = AsyncData(
      current.copyWith(notices: optimistic, isMarkingAllRead: true),
    );

    try {
      final repo = ref.read(noticesRepositoryProvider);
      await repo.markAllRead();

      final latest = state.value;
      if (latest == null) return;
      state = AsyncData(
        latest.copyWith(
          isMarkingAllRead: false,
          feedback: NoticeFeedbackEvent(
            sequence: ++_feedbackSequence,
            kind: NoticeFeedbackKind.markedAllRead,
          ),
        ),
      );
    } catch (_) {
      final latest = state.value;
      if (latest == null) return;
      final rolledBack = [
        for (final notice in latest.notices)
          notice.copyWith(
            isRead: previousReadFlags[notice.id] ?? notice.isRead,
          ),
      ];

      state = AsyncData(
        latest.copyWith(
          notices: rolledBack,
          isMarkingAllRead: false,
          feedback: NoticeFeedbackEvent(
            sequence: ++_feedbackSequence,
            kind: NoticeFeedbackKind.saveFailedMarkAll,
          ),
        ),
      );
    }
  }

  Future<void> resetReadState() async {
    final repo = ref.read(noticesRepositoryProvider);
    await repo.resetLocalReadState();
    await retryLoad();
  }
}
