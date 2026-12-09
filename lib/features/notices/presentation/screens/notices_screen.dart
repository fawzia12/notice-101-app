import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/theme_mode_provider.dart';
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
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final noticesAsync = ref.watch(noticesControllerProvider);
    final debugConfig = ref.watch(noticeDebugSettingsProvider);

    ref.listen<int?>(
      noticesControllerProvider.select(
        (async) => async.value?.feedback?.sequence,
      ),
      (previous, next) {
        if (next == null || next == previous) return;
        final feedback = ref.read(noticesControllerProvider).value?.feedback;
        if (feedback == null) return;
        _showFeedbackSnackbar(context, ref, feedback);
      },
    );

    final viewState = noticesAsync.value;
    final hasAnyNotices = viewState != null && viewState.notices.isNotEmpty;
    final hasArmedDebugFlag =
        debugConfig.failNextLoadOnce ||
        debugConfig.failNextSaveOnce ||
        debugConfig.simulateEmpty;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                spacing.lg,
                spacing.md,
                spacing.sm,
                spacing.sm,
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
                              ? colors.mutedText.withValues(alpha: 0.5)
                              : colors.primaryTeal,
                        ),
                      ),
                    ),
                  _LocaleButton(),
                  _ThemeToggleButton(),
                  IconButton(
                    tooltip: 'debug_sheet_title'.tr(),
                    onPressed: () => _openDebugSheet(context),
                    icon: Badge(
                      isLabelVisible: hasArmedDebugFlag,
                      backgroundColor: colors.errorRed,
                      smallSize: 8,
                      child: Icon(
                        Icons.tune_rounded,
                        color: colors.mutedText,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (hasAnyNotices && !noticesAsync.isLoading)
              Padding(
                padding: EdgeInsets.fromLTRB(
                  spacing.lg,
                  spacing.xs,
                  spacing.lg,
                  spacing.md,
                ),
                child: NoticeFilterChips(
                  activeFilter: viewState.activeFilter,
                  unreadCount: viewState.unreadCount,
                  onSelected: (filter) => ref
                      .read(noticesControllerProvider.notifier)
                      .setFilter(filter),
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
                    color: colors.primaryTeal,
                    onRefresh: () =>
                        ref.read(noticesControllerProvider.notifier).refresh(),
                    child: visible.isEmpty
                        ? NoticesEmptyView(
                            activeFilter: state.activeFilter,
                            hasAnyNotices: state.notices.isNotEmpty,
                          )
                        : ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: EdgeInsets.fromLTRB(
                              spacing.lg,
                              spacing.xs,
                              spacing.lg,
                              spacing.xl,
                            ),
                            itemCount: visible.length,
                            separatorBuilder: (_, _) =>
                                SizedBox(height: spacing.md),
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

  void _openDebugSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => const DebugControlsSheet(),
    );
  }

  void _showFeedbackSnackbar(
    BuildContext context,
    WidgetRef ref,
    NoticeFeedbackEvent feedback,
  ) {
    final messenger = ScaffoldMessenger.of(context);
    final colors = context.appColors;
    messenger.hideCurrentSnackBar();

    final controller = ref.read(noticesControllerProvider.notifier);

    switch (feedback.kind) {
      case NoticeFeedbackKind.saveFailedSingle:
        final id = feedback.noticeId;
        messenger.showSnackBar(
          SnackBar(
            content: Text('save_failed_message'.tr()),
            action: id == null
                ? null
                : SnackBarAction(
                    label: 'retry_caps'.tr(),
                    textColor: colors.errorRed,
                    onPressed: () => controller.retryMarkRead(id),
                  ),
          ),
        );
      case NoticeFeedbackKind.saveFailedUnread:
        final id = feedback.noticeId;
        messenger.showSnackBar(
          SnackBar(
            content: Text('save_failed_message'.tr()),
            action: id == null
                ? null
                : SnackBarAction(
                    label: 'retry_caps'.tr(),
                    textColor: colors.errorRed,
                    onPressed: () => controller.retryMarkUnread(id),
                  ),
          ),
        );
      case NoticeFeedbackKind.saveFailedMarkAll:
        messenger.showSnackBar(
          SnackBar(
            content: Text('save_failed_message'.tr()),
            action: SnackBarAction(
              label: 'retry_caps'.tr(),
              textColor: colors.errorRed,
              onPressed: controller.markAllRead,
            ),
          ),
        );
      case NoticeFeedbackKind.markedReadUndo:
        final id = feedback.noticeId;
        messenger.showSnackBar(
          SnackBar(
            content: Text('marked_read'.tr()),
            action: id == null
                ? null
                : SnackBarAction(
                    label: 'undo'.tr(),
                    textColor: colors.primaryTeal,
                    onPressed: () =>
                        controller.setNoticeReadSilent(id, isRead: false),
                  ),
          ),
        );
      case NoticeFeedbackKind.markedUnreadUndo:
        final id = feedback.noticeId;
        messenger.showSnackBar(
          SnackBar(
            content: Text('marked_unread'.tr()),
            action: id == null
                ? null
                : SnackBarAction(
                    label: 'undo'.tr(),
                    textColor: colors.primaryTeal,
                    onPressed: () =>
                        controller.setNoticeReadSilent(id, isRead: true),
                  ),
          ),
        );
      case NoticeFeedbackKind.markedAllRead:
        messenger.showSnackBar(SnackBar(content: Text('marked_all_read'.tr())));
    }
  }
}

class _LocaleButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isBangla = context.locale.languageCode == 'bn';

    return Tooltip(
      message: 'language_toggle_label'.tr(),
      child: TextButton(
        style: TextButton.styleFrom(
          minimumSize: const Size(36, 36),
          padding: const EdgeInsets.symmetric(horizontal: 8),
        ),
        onPressed: () {
          context.setLocale(isBangla ? const Locale('en') : const Locale('bn'));
        },
        child: Text(
          isBangla ? 'EN' : 'বাং',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: colors.inkDark,
          ),
        ),
      ),
    );
  }
}

class _ThemeToggleButton extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.appColors;
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return IconButton(
      tooltip: 'theme_toggle_label'.tr(),
      onPressed: () =>
          ref.read(appThemeModeProvider.notifier).toggle(brightness),
      icon: Icon(
        isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
        color: colors.mutedText,
        size: 20,
      ),
    );
  }
}
