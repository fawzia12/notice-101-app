import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/providers/notices_repository_provider.dart';
import '../providers/notices_controller.dart';
import '../widgets/debug_controls_sheet.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_chips.dart';
import '../widgets/notices_empty_view.dart';
import '../widgets/notices_error_view.dart';
import '../widgets/notices_loading_skeleton.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = context.palette;
    final noticesAsync = ref.watch(noticesControllerProvider);
    final debugConfig = ref.watch(noticeDebugSettingsProvider);

    ref.listen<int?>(
      noticesControllerProvider.select((s) => s.value?.feedback?.sequence),
      (prev, next) {
        if (next == null || next == prev) return;
        final feedback = ref.read(noticesControllerProvider).value?.feedback;
        if (feedback != null) _showFeedback(context, ref, feedback);
      },
    );

    final viewState = noticesAsync.value;
    final hasAnyNotices = viewState != null && viewState.notices.isNotEmpty;
    final hasArmedDebug =
        debugConfig.failNextLoadOnce ||
        debugConfig.failNextSaveOnce ||
        debugConfig.simulateEmpty;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.sm,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'notices_title'.tr(),
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  if (hasAnyNotices && !noticesAsync.isLoading)
                    TextButton(
                      onPressed:
                          viewState.unreadCount == 0 ||
                              viewState.isMarkingAllRead
                          ? null
                          : () => ref
                                .read(noticesControllerProvider.notifier)
                                .markAllRead(),
                      child: Text(
                        'mark_all_read'.tr(),
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color:
                              viewState.unreadCount == 0 ||
                                  viewState.isMarkingAllRead
                              ? palette.mutedText.withValues(alpha: 0.5)
                              : palette.primary,
                        ),
                      ),
                    ),
                  IconButton(
                    tooltip: 'debug_sheet_title'.tr(),
                    visualDensity: VisualDensity.compact,
                    onPressed: () => showModalBottomSheet<void>(
                      context: context,
                      showDragHandle: true,
                      builder: (_) => const DebugControlsSheet(),
                    ),
                    icon: Badge(
                      isLabelVisible: hasArmedDebug,
                      backgroundColor: palette.error,
                      smallSize: 8,
                      child: Icon(
                        Icons.tune_rounded,
                        color: palette.mutedText,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (hasAnyNotices && !noticesAsync.isLoading)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.xs,
                  AppSpacing.lg,
                  AppSpacing.md,
                ),
                child: NoticeFilterChips(
                  activeFilter: viewState.activeFilter,
                  unreadCount: viewState.unreadCount,
                  onSelected: (f) =>
                      ref.read(noticesControllerProvider.notifier).setFilter(f),
                ),
              ),
            Expanded(
              child: noticesAsync.when(
                loading: () => const NoticesLoadingSkeleton(),
                error: (_, _) => NoticesErrorView(
                  onRetry: () =>
                      ref.read(noticesControllerProvider.notifier).retryLoad(),
                ),
                data: (state) {
                  final visible = state.visibleNotices;
                  return RefreshIndicator(
                    color: palette.primary,
                    onRefresh: () =>
                        ref.read(noticesControllerProvider.notifier).refresh(),
                    child: visible.isEmpty
                        ? NoticesEmptyView(
                            activeFilter: state.activeFilter,
                            hasAnyNotices: state.notices.isNotEmpty,
                          )
                        : ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.fromLTRB(
                              AppSpacing.lg,
                              AppSpacing.xs,
                              AppSpacing.lg,
                              AppSpacing.xl,
                            ),
                            itemCount: visible.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: AppSpacing.md),
                            itemBuilder: (context, index) {
                              final notice = visible[index];
                              return NoticeCard(
                                key: ValueKey(notice.id),
                                notice: notice,
                                isExpanded: state.expandedNoticeId == notice.id,
                                isSaving: state.inFlightNoticeIds.contains(
                                  notice.id,
                                ),
                                onTap: () => ref
                                    .read(noticesControllerProvider.notifier)
                                    .onNoticeTapped(notice.id),
                                onSwipeToggle: () => ref
                                    .read(noticesControllerProvider.notifier)
                                    .swipeToggleRead(notice.id),
                              );
                            },
                          ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFeedback(
    BuildContext context,
    WidgetRef ref,
    NoticeFeedbackEvent feedback,
  ) {
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    final palette = context.palette;
    final notifier = ref.read(noticesControllerProvider.notifier);

    switch (feedback.kind) {
      case NoticeFeedbackKind.saveFailedSingle:
      case NoticeFeedbackKind.saveFailedUnread:
        final id = feedback.noticeId;
        final targetRead = feedback.kind == NoticeFeedbackKind.saveFailedSingle;
        messenger.showSnackBar(
          SnackBar(
            content: Text('save_failed_message'.tr()),
            action: id == null
                ? null
                : SnackBarAction(
                    label: 'retry_caps'.tr(),
                    textColor: palette.error,
                    onPressed: () =>
                        notifier.setReadStatus(id, isRead: targetRead),
                  ),
          ),
        );
      case NoticeFeedbackKind.saveFailedMarkAll:
        messenger.showSnackBar(
          SnackBar(
            content: Text('save_failed_message'.tr()),
            action: SnackBarAction(
              label: 'retry_caps'.tr(),
              textColor: palette.error,
              onPressed: notifier.markAllRead,
            ),
          ),
        );
      case NoticeFeedbackKind.markedReadUndo:
      case NoticeFeedbackKind.markedUnreadUndo:
        final id = feedback.noticeId;
        final isMarkedRead = feedback.kind == NoticeFeedbackKind.markedReadUndo;
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              isMarkedRead ? 'marked_read'.tr() : 'marked_unread'.tr(),
            ),
            action: id == null
                ? null
                : SnackBarAction(
                    label: 'undo'.tr(),
                    textColor: palette.primary,
                    onPressed: () =>
                        notifier.setReadStatus(id, isRead: !isMarkedRead),
                  ),
          ),
        );
      case NoticeFeedbackKind.markedAllRead:
        messenger.showSnackBar(SnackBar(content: Text('marked_all_read'.tr())));
    }
  }
}
