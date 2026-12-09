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
    final palette = context.palette;
    final lang = context.locale.languageCode;
    final isUnread = !notice.isRead;
    final title = notice.localizedTitle(lang);
    final categoryLabel = _categoryLabel(notice.category);
    final timeText = _formatTime(notice.publishedAt, lang);

    return Semantics(
      button: true,
      label:
          '${isUnread ? 'semantic_unread'.tr() : 'semantic_read'.tr()}: $title, $timeText, $categoryLabel',
      child: Dismissible(
        key: ValueKey('dismiss_${notice.id}'),
        direction: DismissDirection.horizontal,
        confirmDismiss: (_) async {
          onSwipeToggle();
          return false;
        },
        background: _SwipeBg(
          alignment: Alignment.centerLeft,
          isUnread: isUnread,
        ),
        secondaryBackground: _SwipeBg(
          alignment: Alignment.centerRight,
          isUnread: isUnread,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: isUnread ? palette.unreadCardBg : palette.readCardBg,
            borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
            border: Border.all(
              color: isUnread
                  ? (isExpanded ? palette.primary : palette.unreadCardBorder)
                  : palette.readCardBorder,
              width: isUnread ? 1.2 : 1,
            ),
            boxShadow: isUnread
                ? [
                    BoxShadow(
                      color: palette.ink.withValues(alpha: 0.04),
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
              borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md + 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeaderRow(
                      notice: notice,
                      title: title,
                      subtitle: '$timeText · $categoryLabel',
                      isUnread: isUnread,
                      isSaving: isSaving,
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeInOut,
                      alignment: Alignment.topCenter,
                      child: isExpanded
                          ? _ExpandedBody(
                              body: notice.localizedBody(lang),
                              attachmentUrl: notice.attachmentUrl,
                              attachmentLabel: notice.localizedAttachmentLabel(
                                lang,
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

  String _categoryLabel(NoticeCategory category) => switch (category) {
    NoticeCategory.exams => 'category_exams'.tr(),
    NoticeCategory.classes => 'category_classes'.tr(),
    NoticeCategory.general => 'category_general'.tr(),
  };

  String _formatTime(String rawTime, String lang) {
    final parts = rawTime.split(':');
    if (parts.length < 2) return rawTime;
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return rawTime;

    if (lang == 'bn') {
      final period = switch (hour) {
        >= 4 && < 6 => 'ভোর',
        >= 6 && < 12 => 'সকাল',
        >= 12 && < 15 => 'দুপুর',
        >= 15 && < 18 => 'বিকাল',
        >= 18 && < 20 => 'সন্ধ্যা',
        _ => 'রাত',
      };
      final h12 = hour % 12 == 0 ? 12 : hour % 12;
      final min = minute.toString().padLeft(2, '0');
      return '$period ${_toBanglaDigits('$h12:$min')}';
    }

    final now = DateTime.now();
    return DateFormat.jm(
      'en',
    ).format(DateTime(now.year, now.month, now.day, hour, minute));
  }

  String _toBanglaDigits(String text) {
    const digits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    return String.fromCharCodes(
      text.runes.map(
        (r) => r >= 48 && r <= 57 ? digits[r - 48].codeUnitAt(0) : r,
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow({
    required this.notice,
    required this.title,
    required this.subtitle,
    required this.isUnread,
    required this.isSaving,
  });

  final Notice notice;
  final String title;
  final String subtitle;
  final bool isUnread;
  final bool isSaving;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      children: [
        _CategoryIcon(category: notice.category, isUnread: isUnread),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: isUnread ? FontWeight.w700 : FontWeight.w500,
                  color: isUnread ? palette.ink : palette.mutedText,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: palette.mutedText.withValues(
                    alpha: isUnread ? 1 : 0.78,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        if (isUnread) ...[
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: palette.primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          Text(
            'badge_new'.tr(),
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ] else if (isSaving)
          SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: palette.primary,
            ),
          ),
      ],
    );
  }
}

class _ExpandedBody extends StatelessWidget {
  const _ExpandedBody({
    required this.body,
    this.attachmentUrl,
    this.attachmentLabel,
  });

  final String body;
  final String? attachmentUrl;
  final String? attachmentLabel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(height: 1, color: palette.unreadCardBorder),
          const SizedBox(height: AppSpacing.md),
          Text(body, style: Theme.of(context).textTheme.bodyMedium),
          if (attachmentUrl != null && attachmentLabel != null) ...[
            const SizedBox(height: AppSpacing.md),
            ActionChip(
              avatar: Icon(
                Icons.link_rounded,
                size: 16,
                color: palette.primary,
              ),
              label: Text(attachmentLabel!),
              side: BorderSide(color: palette.unreadCardBorder),
              backgroundColor: palette.softTint,
              labelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: palette.primary,
                fontWeight: FontWeight.w600,
              ),
              onPressed: () => _openUrl(context, attachmentUrl!),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _openUrl(BuildContext context, String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri != null &&
        await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      return;
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('attachment_open_error'.tr())));
  }
}

class _CategoryIcon extends StatelessWidget {
  const _CategoryIcon({required this.category, required this.isUnread});

  final NoticeCategory category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final icon = switch (category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.article_rounded,
    };

    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: isUnread
            ? palette.softTint
            : palette.skeletonBase.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        icon,
        size: 22,
        color: isUnread
            ? palette.ink.withValues(alpha: 0.85)
            : palette.mutedText.withValues(alpha: 0.65),
      ),
    );
  }
}

class _SwipeBg extends StatelessWidget {
  const _SwipeBg({required this.alignment, required this.isUnread});

  final Alignment alignment;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: palette.softTint,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isUnread
                ? Icons.mark_email_read_outlined
                : Icons.mark_email_unread_outlined,
            color: palette.primary,
            size: 20,
          ),
          const SizedBox(width: AppSpacing.xs + 2),
          Text(
            isUnread ? 'swipe_mark_read'.tr() : 'swipe_mark_unread'.tr(),
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ],
      ),
    );
  }
}
