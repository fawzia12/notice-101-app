import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.isSaving,
    required this.onTap,
    required this.onSwipeToggle,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isSaving;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggle;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final languageCode = context.locale.languageCode;
    final isUnread = !notice.isRead;
    final title = notice.localizedTitle(languageCode);
    final body = notice.localizedBody(languageCode);
    final categoryLabel = _categoryLabel(notice.category);
    final formattedTime = _formatPublishedTime(
      notice.publishedAt,
      languageCode,
    );
    final attachmentLabel = notice.localizedAttachmentLabel(languageCode);

    return Semantics(
      button: true,
      label:
          '${isUnread ? 'semantic_unread'.tr() : 'semantic_read'.tr()}: $title, $formattedTime, $categoryLabel',
      child: Dismissible(
        key: ValueKey('dismiss_${notice.id}'),
        direction: DismissDirection.horizontal,
        confirmDismiss: (_) async {
          onSwipeToggle();
          return false;
        },
        background: _SwipeActionBackground(
          alignment: Alignment.centerLeft,
          isUnread: isUnread,
        ),
        secondaryBackground: _SwipeActionBackground(
          alignment: Alignment.centerRight,
          isUnread: isUnread,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: isUnread
                ? colors.unreadCardBackground
                : colors.readCardBackground,
            borderRadius: BorderRadius.circular(spacing.cardRadius),
            border: Border.all(
              color: isUnread
                  ? (isExpanded ? colors.primaryTeal : colors.unreadCardBorder)
                  : colors.readCardBorder,
              width: isUnread ? 1.2 : 1,
            ),
            boxShadow: isUnread
                ? [
                    BoxShadow(
                      color: colors.inkDark.withValues(alpha: 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(spacing.cardRadius),
              child: Padding(
                padding: EdgeInsets.all(spacing.md + 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _CategoryIconBox(
                          category: notice.category,
                          isUnread: isUnread,
                        ),
                        SizedBox(width: spacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(
                                      fontWeight: isUnread
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: isUnread
                                          ? colors.inkDark
                                          : colors.mutedText,
                                    ),
                              ),
                              SizedBox(height: spacing.xs),
                              Text(
                                '$formattedTime · $categoryLabel',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: colors.mutedText.withValues(
                                        alpha: isUnread ? 1.0 : 0.78,
                                      ),
                                    ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: spacing.sm),
                        if (isUnread) ...[
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 7,
                                height: 7,
                                decoration: BoxDecoration(
                                  color: colors.primaryTeal,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              SizedBox(width: spacing.xs),
                              Text(
                                'badge_new'.tr(),
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                            ],
                          ),
                        ] else if (isSaving) ...[
                          SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: colors.primaryTeal,
                            ),
                          ),
                        ],
                      ],
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeInOut,
                      alignment: Alignment.topCenter,
                      child: isExpanded
                          ? Padding(
                              padding: EdgeInsets.only(top: spacing.md),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Divider(
                                    height: 1,
                                    color: colors.unreadCardBorder,
                                  ),
                                  SizedBox(height: spacing.md),
                                  Text(
                                    body,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium,
                                  ),
                                  if (notice.attachmentUrl != null &&
                                      attachmentLabel != null) ...[
                                    SizedBox(height: spacing.md),
                                    ActionChip(
                                      avatar: Icon(
                                        Icons.link_rounded,
                                        size: 16,
                                        color: colors.primaryTeal,
                                      ),
                                      label: Text(attachmentLabel),
                                      side: BorderSide(
                                        color: colors.unreadCardBorder,
                                      ),
                                      backgroundColor: colors.softTint,
                                      labelStyle: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: colors.primaryTeal,
                                            fontWeight: FontWeight.w600,
                                          ),
                                      onPressed: () => _openAttachment(
                                        context,
                                        notice.attachmentUrl!,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openAttachment(BuildContext context, String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri != null) {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (launched) return;
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('attachment_open_error'.tr())));
  }

  String _categoryLabel(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => 'category_exams'.tr(),
      NoticeCategory.classes => 'category_classes'.tr(),
      NoticeCategory.general => 'category_general'.tr(),
    };
  }

  String _formatPublishedTime(String rawTime, String languageCode) {
    final parts = rawTime.split(':');
    if (parts.length < 2) return rawTime;
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return rawTime;

    if (languageCode == 'bn') {
      return _formatBanglaTime(hour, minute);
    }

    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, hour, minute);
    return DateFormat.jm('en').format(dt);
  }

  String _formatBanglaTime(int hour, int minute) {
    final period = switch (hour) {
      >= 4 && < 6 => 'ভোর',
      >= 6 && < 12 => 'সকাল',
      >= 12 && < 15 => 'দুপুর',
      >= 15 && < 18 => 'বিকাল',
      >= 18 && < 20 => 'সন্ধ্যা',
      _ => 'রাত',
    };
    final hour12 = hour % 12 == 0 ? 12 : hour % 12;
    final minutePadded = minute.toString().padLeft(2, '0');
    return '$period ${_toBanglaDigits('$hour12:$minutePadded')}';
  }

  String _toBanglaDigits(String input) {
    const banglaDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      if (rune >= 48 && rune <= 57) {
        buffer.write(banglaDigits[rune - 48]);
      } else {
        buffer.writeCharCode(rune);
      }
    }
    return buffer.toString();
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({required this.category, required this.isUnread});

  final NoticeCategory category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final iconData = switch (category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.article_rounded,
    };

    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: isUnread
            ? colors.softTint
            : colors.skeletonBase.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        iconData,
        size: 22,
        color: isUnread
            ? colors.inkDark.withValues(alpha: 0.85)
            : colors.mutedText.withValues(alpha: 0.65),
      ),
    );
  }
}

class _SwipeActionBackground extends StatelessWidget {
  const _SwipeActionBackground({
    required this.alignment,
    required this.isUnread,
  });

  final Alignment alignment;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: spacing.lg),
      decoration: BoxDecoration(
        color: colors.softTint,
        borderRadius: BorderRadius.circular(spacing.cardRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isUnread
                ? Icons.mark_email_read_outlined
                : Icons.mark_email_unread_outlined,
            color: colors.primaryTeal,
            size: 20,
          ),
          SizedBox(width: spacing.xs + 2),
          Text(
            isUnread ? 'swipe_mark_read'.tr() : 'swipe_mark_unread'.tr(),
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ],
      ),
    );
  }
}
