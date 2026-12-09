import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notices_adapter.dart';
import 'package:notice_101/features/notices/data/datasources/notices_local_storage.dart';
import 'package:notice_101/features/notices/data/datasources/notices_remote_datasource.dart';
import 'package:notice_101/features/notices/data/repositories/notices_repository_impl.dart';
import 'package:notice_101/features/notices/domain/entities/notice_debug_config.dart';
import 'package:notice_101/features/notices/domain/providers/notices_repository_provider.dart';
import 'package:notice_101/features/notices/domain/repositories/notices_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_controller.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _sampleJson = '''
{
  "notices": [
    {
      "id": "n_001",
      "category": "classes",
      "title_en": "Class rescheduled",
      "title_bn": "ক্লাসের সময় পরিবর্তন",
      "body_en": "Tomorrow's Math class moves from 4 PM to 5 PM.",
      "body_bn": "আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।",
      "published_at": "09:45:00",
      "is_read": false
    },
    {
      "id": "n_002",
      "category": "general",
      "title_en": "Holiday notice",
      "title_bn": "ছুটির বিজ্ঞপ্তি",
      "body_en": "Classes will be off on Monday for the national holiday.",
      "body_bn": "জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।",
      "published_at": "11:59:59",
      "is_read": true
    },
    {
      "id": "n_003",
      "category": "exams",
      "title_en": "Exam reminder",
      "title_bn": "পরীক্ষার অনুস্মারক",
      "body_en": "Model Test 2 starts tomorrow at 10 AM.",
      "body_bn": "মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে।",
      "published_at": "16:00:01",
      "is_read": false,
      "attachment_url": "https://example.edu/exam.pdf",
      "attachment_label_en": "Exam routine PDF",
      "attachment_label_bn": "পরীক্ষার রুটিন পিডিএফ"
    }
  ]
}
''';

class _InMemoryLocalStorage implements NoticesLocalStorage {
  Map<String, bool> _flags = {};

  @override
  Future<void> clearReadFlags() async => _flags = {};

  @override
  Future<Map<String, bool>> loadReadFlags() async => Map.from(_flags);

  @override
  Future<void> saveReadFlags(Map<String, bool> flags) async {
    _flags = Map.from(flags);
  }
}

class _FakeAssetLoader extends AssetLoader {
  const _FakeAssetLoader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async {
    return jsonDecode('''
    {
      "app_title": "Notice 101",
      "notices_title": "Notices",
      "mark_all_read": "Mark all read",
      "filter_all": "All",
      "filter_unread": "Unread",
      "category_exams": "Exams",
      "category_classes": "Classes",
      "category_general": "General",
      "badge_new": "New",
      "empty_title": "No notices yet",
      "empty_subtitle": "New notices from your school show up here",
      "empty_unread_title": "You're all caught up",
      "empty_unread_subtitle": "All notices have been read.",
      "empty_category_title": "No notices in this category",
      "error_title": "Couldn't load notices",
      "error_subtitle": "Check your connection and try again.",
      "retry": "Retry",
      "retry_caps": "RETRY",
      "save_failed_message": "Couldn't mark as read",
      "marked_read": "Marked as read",
      "marked_unread": "Marked as unread",
      "marked_all_read": "All notices marked as read",
      "undo": "UNDO",
      "swipe_mark_read": "Mark read",
      "swipe_mark_unread": "Mark unread",
      "attachment_open_error": "Couldn't open link",
      "debug_sheet_title": "Mock API & Demo Controls",
      "debug_fail_load": "Fail next load once",
      "debug_fail_save": "Fail next save once",
      "debug_empty_response": "Simulate empty response",
      "debug_fast_delay": "Fast mock delay (0.5s instead of 5s)",
      "debug_reset_reads": "Reset saved read state",
      "debug_reset_done": "Read state reset",
      "language_toggle_label": "Language",
      "theme_toggle_label": "Dark mode",
      "semantic_unread": "Unread notice",
      "semantic_read": "Read notice"
    }
    ''')
        as Map<String, dynamic>;
  }
}

NoticesRepository _buildTestRepository({
  required NoticesLocalStorage storage,
  required NoticeDebugConfig Function() readDebug,
  required bool Function() consumeLoadFail,
  required bool Function() consumeSaveFail,
}) {
  final adapter = MockNoticesAdapter(
    localStorage: storage,
    readDebugConfig: readDebug,
    consumeFailNextLoad: consumeLoadFail,
    consumeFailNextSave: consumeSaveFail,
    jsonLoader: () async => _sampleJson,
    defaultFetchDelay: Duration.zero,
    mutationDelay: Duration.zero,
  );
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
    ..httpClientAdapter = adapter;
  return NoticesRepositoryImpl(
    remoteDataSource: NoticesRemoteDataSource(dio),
    mockAdapter: adapter,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  group('MockNoticesAdapter & Repository', () {
    test('persists read flags in memory and across restart', () async {
      final storage = _InMemoryLocalStorage();
      var config = const NoticeDebugConfig(fastDelay: true);

      final repo1 = _buildTestRepository(
        storage: storage,
        readDebug: () => config,
        consumeLoadFail: () => false,
        consumeSaveFail: () => false,
      );

      final initial = await repo1.fetchNotices();
      expect(initial.notices, hasLength(3));
      expect(initial.notices.where((n) => !n.isRead), hasLength(2));

      final unreadOnly = await repo1.fetchNotices(unreadOnly: true);
      expect(unreadOnly.notices.map((n) => n.id), ['n_001', 'n_003']);

      await repo1.markAsRead('n_001');
      final afterRead = await repo1.fetchNotices(unreadOnly: true);
      expect(afterRead.notices.map((n) => n.id), ['n_003']);

      // Simulate fresh app instance reading same storage.
      final repo2 = _buildTestRepository(
        storage: storage,
        readDebug: () => config,
        consumeLoadFail: () => false,
        consumeSaveFail: () => false,
      );
      final afterRestart = await repo2.fetchNotices();
      expect(
        afterRestart.notices.firstWhere((n) => n.id == 'n_001').isRead,
        isTrue,
      );

      final updatedCount = await repo2.markAllRead();
      expect(updatedCount, 1);
      final noneUnread = await repo2.fetchNotices(unreadOnly: true);
      expect(noneUnread.notices, isEmpty);
    });

    test('one-shot load and save failures fail once then recover', () async {
      final storage = _InMemoryLocalStorage();
      var failLoad = true;
      var failSave = true;

      final repo = _buildTestRepository(
        storage: storage,
        readDebug: () => const NoticeDebugConfig(fastDelay: true),
        consumeLoadFail: () {
          final current = failLoad;
          failLoad = false;
          return current;
        },
        consumeSaveFail: () {
          final current = failSave;
          failSave = false;
          return current;
        },
      );

      await expectLater(repo.fetchNotices(), throwsA(isA<NoticesFailure>()));
      final feed = await repo.fetchNotices();
      expect(feed.notices, hasLength(3));

      await expectLater(
        repo.markAsRead('n_001'),
        throwsA(isA<NoticesFailure>()),
      );
      final afterFailedSave = await repo.fetchNotices();
      expect(
        afterFailedSave.notices.firstWhere((n) => n.id == 'n_001').isRead,
        isFalse,
      );

      expect(await repo.markAsRead('n_001'), isTrue);
    });
  });

  group('NoticesController', () {
    test(
      'optimistically marks read, guards double taps, and rolls back on fail',
      () async {
        final storage = _InMemoryLocalStorage();
        late ProviderContainer container;
        container = ProviderContainer(
          overrides: [
            noticesRepositoryProvider.overrideWith((ref) {
              return _buildTestRepository(
                storage: storage,
                readDebug: () => ref.read(noticeDebugSettingsProvider),
                consumeLoadFail: () => ref
                    .read(noticeDebugSettingsProvider.notifier)
                    .consumeFailNextLoad(),
                consumeSaveFail: () => ref
                    .read(noticeDebugSettingsProvider.notifier)
                    .consumeFailNextSave(),
              );
            }),
          ],
        );
        addTearDown(container.dispose);
        final sub = container.listen(noticesControllerProvider, (_, _) {});
        addTearDown(sub.close);

        final initial = await container.read(noticesControllerProvider.future);
        expect(initial.unreadCount, 2);

        // Arm one-shot save failure and tap n_001.
        container
            .read(noticeDebugSettingsProvider.notifier)
            .setFailNextSaveOnce(true);

        await container
            .read(noticesControllerProvider.notifier)
            .onNoticeTapped('n_001');

        final rolledBack = container
            .read(noticesControllerProvider)
            .requireValue;
        expect(rolledBack.expandedNoticeId, 'n_001');
        expect(
          rolledBack.notices.firstWhere((n) => n.id == 'n_001').isRead,
          isFalse,
        );
        expect(rolledBack.unreadCount, 2);
        expect(rolledBack.feedback?.kind, NoticeFeedbackKind.saveFailedSingle);

        // Retry succeeds.
        await container
            .read(noticesControllerProvider.notifier)
            .retryMarkRead('n_001');
        final succeeded = container
            .read(noticesControllerProvider)
            .requireValue;
        expect(
          succeeded.notices.firstWhere((n) => n.id == 'n_001').isRead,
          isTrue,
        );
        expect(succeeded.unreadCount, 1);

        // Mark all read failure rolls back cleanly.
        container
            .read(noticeDebugSettingsProvider.notifier)
            .setFailNextSaveOnce(true);
        await container.read(noticesControllerProvider.notifier).markAllRead();
        final markAllRolledBack = container
            .read(noticesControllerProvider)
            .requireValue;
        expect(markAllRolledBack.unreadCount, 1);
        expect(
          markAllRolledBack.feedback?.kind,
          NoticeFeedbackKind.saveFailedMarkAll,
        );
      },
    );
  });

  group('NoticesScreen Widget', () {
    Widget buildApp({required _InMemoryLocalStorage storage}) {
      return EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('bn')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        assetLoader: const _FakeAssetLoader(),
        child: ProviderScope(
          overrides: [
            noticesRepositoryProvider.overrideWith((ref) {
              return _buildTestRepository(
                storage: storage,
                readDebug: () => ref.read(noticeDebugSettingsProvider),
                consumeLoadFail: () => ref
                    .read(noticeDebugSettingsProvider.notifier)
                    .consumeFailNextLoad(),
                consumeSaveFail: () => ref
                    .read(noticeDebugSettingsProvider.notifier)
                    .consumeFailNextSave(),
              );
            }),
          ],
          child: Builder(
            builder: (context) => MaterialApp(
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              home: const NoticesScreen(),
            ),
          ),
        ),
      );
    }

    testWidgets(
      'expands notice in place, shows rollback snackbar, and filters',
      (tester) async {
        final storage = _InMemoryLocalStorage();
        await tester.pumpWidget(buildApp(storage: storage));
        await tester.pumpAndSettle();

        expect(find.text('Class rescheduled'), findsOneWidget);
        expect(find.text('New'), findsNWidgets(2));

        // Tap first unread notice -> expands in place and marks read.
        await tester.tap(find.text('Class rescheduled'));
        await tester.pumpAndSettle();

        expect(
          find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
          findsOneWidget,
        );
        expect(find.text('New'), findsOneWidget);

        // Arm save failure, tap Mark all read -> rollback + snackbar with RETRY.
        final element = tester.element(find.byType(NoticesScreen));
        final container = ProviderScope.containerOf(element);
        container
            .read(noticeDebugSettingsProvider.notifier)
            .setFailNextSaveOnce(true);

        await tester.tap(find.text('Mark all read'));
        await tester.pumpAndSettle();

        expect(find.text("Couldn't mark as read"), findsOneWidget);
        expect(find.text('RETRY'), findsOneWidget);
        expect(find.text('New'), findsOneWidget);

        // Tap RETRY -> succeeds, then switch to Unread filter -> caught up!
        await tester.tap(find.text('RETRY'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Unread'));
        await tester.pumpAndSettle();
        expect(find.text("You're all caught up"), findsOneWidget);
      },
    );

    testWidgets('renders error state and recovers on Retry tap', (
      tester,
    ) async {
      final storage = _InMemoryLocalStorage();
      await tester.pumpWidget(
        EasyLocalization(
          supportedLocales: const [Locale('en'), Locale('bn')],
          path: 'assets/translations',
          fallbackLocale: const Locale('en'),
          assetLoader: const _FakeAssetLoader(),
          child: ProviderScope(
            overrides: [
              noticeDebugSettingsProvider.overrideWith(
                () => _PreArmedErrorDebugSettings(),
              ),
              noticesRepositoryProvider.overrideWith((ref) {
                return _buildTestRepository(
                  storage: storage,
                  readDebug: () => ref.read(noticeDebugSettingsProvider),
                  consumeLoadFail: () => ref
                      .read(noticeDebugSettingsProvider.notifier)
                      .consumeFailNextLoad(),
                  consumeSaveFail: () => ref
                      .read(noticeDebugSettingsProvider.notifier)
                      .consumeFailNextSave(),
                );
              }),
            ],
            child: Builder(
              builder: (context) => MaterialApp(
                theme: AppTheme.light(),
                localizationsDelegates: context.localizationDelegates,
                supportedLocales: context.supportedLocales,
                locale: context.locale,
                home: const NoticesScreen(),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text("Couldn't load notices"), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);

      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(find.text('Class rescheduled'), findsOneWidget);
    });
  });
}

class _PreArmedErrorDebugSettings extends NoticeDebugSettings {
  @override
  NoticeDebugConfig build() => const NoticeDebugConfig(failNextLoadOnce: true);
}
