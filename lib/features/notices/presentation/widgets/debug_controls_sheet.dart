import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/theme_mode_provider.dart';
import '../../domain/providers/notices_repository_provider.dart';
import '../providers/notices_controller.dart';

class DebugControlsSheet extends ConsumerWidget {
  const DebugControlsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(noticeDebugSettingsProvider);
    final debug = ref.read(noticeDebugSettingsProvider.notifier);
    final palette = context.palette;
    final brightness = Theme.of(context).brightness;
    final isBangla = context.locale.languageCode == 'bn';

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.tune_rounded, color: palette.primary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    'debug_sheet_title'.tr(),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('language_toggle_label'.tr()),
              trailing: SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'en', label: Text('EN')),
                  ButtonSegment(value: 'bn', label: Text('বাংলা')),
                ],
                selected: {isBangla ? 'bn' : 'en'},
                onSelectionChanged: (sel) =>
                    context.setLocale(Locale(sel.first)),
              ),
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text('theme_toggle_label'.tr()),
              value: brightness == Brightness.dark,
              onChanged: (_) =>
                  ref.read(appThemeModeProvider.notifier).toggle(brightness),
            ),
            const Divider(),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text('debug_fail_load'.tr()),
              value: config.failNextLoadOnce,
              onChanged: debug.setFailNextLoadOnce,
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text('debug_fail_save'.tr()),
              value: config.failNextSaveOnce,
              onChanged: debug.setFailNextSaveOnce,
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text('debug_empty_response'.tr()),
              value: config.simulateEmpty,
              onChanged: (value) {
                debug.setSimulateEmpty(value);
                ref.read(noticesControllerProvider.notifier).retryLoad();
              },
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text('debug_fast_delay'.tr()),
              value: config.fastDelay,
              onChanged: debug.setFastDelay,
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.restart_alt_rounded),
                label: Text('debug_reset_reads'.tr()),
                onPressed: () async {
                  Navigator.of(context).pop();
                  await ref
                      .read(noticesControllerProvider.notifier)
                      .resetReadState();
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(content: Text('debug_reset_done'.tr())),
                    );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
