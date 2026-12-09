import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/notice.dart';

class NoticeFilterChips extends StatelessWidget {
  const NoticeFilterChips({
    super.key,
    required this.activeFilter,
    required this.unreadCount,
    required this.onSelected,
  });

  final NoticeFilter activeFilter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        _FilterPill(
          label: 'filter_all'.tr(),
          selected: activeFilter == NoticeFilter.all,
          onTap: () => onSelected(NoticeFilter.all),
        ),
        _FilterPill(
          label: 'filter_unread'.tr(),
          badgeCount: unreadCount,
          selected: activeFilter == NoticeFilter.unread,
          onTap: () => onSelected(NoticeFilter.unread),
        ),
        _FilterPill(
          label: 'category_exams'.tr(),
          selected: activeFilter == NoticeFilter.exams,
          onTap: () => onSelected(NoticeFilter.exams),
        ),
        _FilterPill(
          label: 'category_classes'.tr(),
          selected: activeFilter == NoticeFilter.classes,
          onTap: () => onSelected(NoticeFilter.classes),
        ),
        _FilterPill(
          label: 'category_general'.tr(),
          selected: activeFilter == NoticeFilter.general,
          onTap: () => onSelected(NoticeFilter.general),
        ),
      ],
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.badgeCount,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int? badgeCount;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Material(
      color: selected ? palette.primary : Colors.transparent,
      shape: StadiumBorder(
        side: BorderSide(
          color: selected ? palette.primary : palette.unreadCardBorder,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md + 2,
            vertical: AppSpacing.sm - 1,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: selected ? Colors.white : palette.ink,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
              if (badgeCount != null) ...[
                const SizedBox(width: AppSpacing.xs + 2),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? Colors.white.withValues(alpha: 0.24)
                        : palette.softTint,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$badgeCount',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: selected ? Colors.white : palette.primary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
