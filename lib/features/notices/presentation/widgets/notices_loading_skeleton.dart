import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

class NoticesLoadingSkeleton extends StatefulWidget {
  const NoticesLoadingSkeleton({super.key});

  @override
  State<NoticesLoadingSkeleton> createState() => _NoticesLoadingSkeletonState();
}

class _NoticesLoadingSkeletonState extends State<NoticesLoadingSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final barColor = Color.lerp(
          colors.skeletonBase,
          colors.skeletonHighlight,
          _controller.value,
        )!;

        return ListView.separated(
          padding: EdgeInsets.fromLTRB(
            spacing.lg,
            spacing.sm,
            spacing.lg,
            spacing.xl,
          ),
          itemCount: 5,
          separatorBuilder: (_, _) => SizedBox(height: spacing.md),
          itemBuilder: (_, _) => Container(
            padding: EdgeInsets.all(spacing.md + 2),
            decoration: BoxDecoration(
              color: colors.unreadCardBackground,
              borderRadius: BorderRadius.circular(spacing.cardRadius),
              border: Border.all(color: colors.readCardBorder),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: barColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                SizedBox(width: spacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 14,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: barColor,
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                      SizedBox(height: spacing.sm + 2),
                      Container(
                        height: 12,
                        width: 170,
                        decoration: BoxDecoration(
                          color: barColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
