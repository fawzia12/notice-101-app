import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_mode_provider.dart';
import 'features/notices/data/datasources/mock_notices_adapter.dart';
import 'features/notices/data/datasources/notices_local_storage.dart';
import 'features/notices/data/datasources/notices_remote_datasource.dart';
import 'features/notices/data/repositories/notices_repository_impl.dart';
import 'features/notices/domain/providers/notices_repository_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: const Locale('en'),
      child: ProviderScope(
        overrides: [
          noticesRepositoryProvider.overrideWith((ref) {
            final localStorage = SharedPrefsNoticesLocalStorage(prefs);
            final adapter = MockNoticesAdapter(
              localStorage: localStorage,
              readDebugConfig: () => ref.read(noticeDebugSettingsProvider),
              consumeFailNextLoad: () => ref
                  .read(noticeDebugSettingsProvider.notifier)
                  .consumeFailNextLoad(),
              consumeFailNextSave: () => ref
                  .read(noticeDebugSettingsProvider.notifier)
                  .consumeFailNextSave(),
            );
            final dio = Dio(
              BaseOptions(baseUrl: 'https://mock.notice101.local'),
            )..httpClientAdapter = adapter;
            final remote = NoticesRemoteDataSource(dio);
            return NoticesRepositoryImpl(
              remoteDataSource: remote,
              mockAdapter: adapter,
            );
          }),
        ],
        child: const Notice101App(),
      ),
    ),
  );
}

class Notice101App extends ConsumerWidget {
  const Notice101App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(appThemeModeProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (_) => 'app_title'.tr(),
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}
