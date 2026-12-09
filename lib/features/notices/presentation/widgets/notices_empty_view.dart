import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/notice.dart';

class NoticesEmptyView extends StatelessWidget {
  const NoticesEmptyView({
    super.key,
    required this.activeFilter,
    required this.hasAnyNotices,
  });

  final NoticeFilter activeFilter;
  final bool hasAnyNotices;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    final isUnreadCaughtUp =
        hasAnyNotices && activeFilter == NoticeFilter.unread;
    final isCategoryEmpty =
        hasAnyNotices &&
        (activeFilter == NoticeFilter.exams ||
            activeFilter == NoticeFilter.classes ||
            activeFilter == NoticeFilter.general);

    final title = isUnreadCaughtUp
        ? 'empty_unread_title'.tr()
        : isCategoryEmpty
        ? 'empty_category_title'.tr()
        : 'empty_title'.tr();
    final subtitle = isUnreadCaughtUp
        ? 'empty_unread_subtitle'.tr()
        : 'empty_subtitle'.tr();

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(spacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 84,
                    height: 84,
                    decoration: BoxDecoration(
                      color: colors.softTint,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isUnreadCaughtUp
                          ? Icons.mark_email_read_rounded
                          : Icons.campaign_rounded,
                      size: 38,
                      color: colors.primaryTeal,
                    ),
                  ),
                  SizedBox(height: spacing.lg),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: spacing.sm),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
