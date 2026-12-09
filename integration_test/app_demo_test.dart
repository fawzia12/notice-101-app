import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:notice_101/main.dart' as app;

Future<void> _pumpFor(WidgetTester tester, Duration duration) async {
  const step = Duration(milliseconds: 33);
  final totalSteps = (duration.inMilliseconds / step.inMilliseconds).ceil();
  for (var i = 0; i < totalSteps; i++) {
    await tester.pump(step);
  }
}

Future<void> _pumpUntilFound(
  WidgetTester tester,
  Finder finder, {
  Duration timeout = const Duration(seconds: 12),
}) async {
  const step = Duration(milliseconds: 50);
  final maxSteps = (timeout.inMilliseconds / step.inMilliseconds).ceil();
  for (var i = 0; i < maxSteps; i++) {
    await tester.pump(step);
    if (finder.evaluate().isNotEmpty) return;
  }
  fail('Timed out waiting for finder: $finder');
}

Future<void> _closeDebugSheet(WidgetTester tester) async {
  final context = tester.element(find.byType(BottomSheet));
  Navigator.of(context).pop();
  await _pumpFor(tester, const Duration(milliseconds: 450));
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Full Notice 101 interactive feature walkthrough', (
    tester,
  ) async {
    await app.main();
    await _pumpFor(tester, const Duration(milliseconds: 500));

    // 1. Skeleton loading (5s mock delay) -> wait for English feed.
    await _pumpUntilFound(tester, find.text('Class rescheduled'));
    await _pumpFor(tester, const Duration(milliseconds: 900));

    // 2. Tap unread notice -> expands in place, optimistically marks read.
    await tester.tap(find.text('Class rescheduled'));
    await _pumpFor(tester, const Duration(milliseconds: 1100));

    // 3. Tap notice with attachment -> expands in place, shows attachment chip.
    await tester.tap(find.text('Exam reminder'));
    await _pumpFor(tester, const Duration(milliseconds: 1100));

    // 4. Filter chips: Unread -> Exams -> Classes -> General -> All.
    await tester.tap(find.text('Unread'));
    await _pumpFor(tester, const Duration(milliseconds: 900));
    await tester.tap(find.text('Exams'));
    await _pumpFor(tester, const Duration(milliseconds: 700));
    await tester.tap(find.text('Classes'));
    await _pumpFor(tester, const Duration(milliseconds: 700));
    await tester.tap(find.text('General'));
    await _pumpFor(tester, const Duration(milliseconds: 700));
    await tester.tap(find.text('All'));
    await _pumpFor(tester, const Duration(milliseconds: 700));

    // 5. Swipe to toggle read/unread + UNDO.
    await tester.drag(find.text('Holiday notice'), const Offset(-320, 0));
    await _pumpFor(tester, const Duration(milliseconds: 900));
    if (find.text('UNDO').evaluate().isNotEmpty) {
      await tester.tap(find.text('UNDO'));
      await _pumpFor(tester, const Duration(milliseconds: 800));
    }

    // 6. Enable fast delay + fail next save once -> test Mark all read rollback + RETRY.
    await tester.tap(find.byIcon(Icons.tune_rounded));
    await _pumpFor(tester, const Duration(milliseconds: 600));
    await tester.tap(find.text('Fast mock delay (0.5s instead of 5s)'));
    await _pumpFor(tester, const Duration(milliseconds: 400));
    await tester.tap(find.text('Fail next save once'));
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await _closeDebugSheet(tester);

    await tester.tap(find.text('Mark all read'));
    await _pumpUntilFound(tester, find.text('RETRY'));
    await _pumpFor(tester, const Duration(milliseconds: 1200));
    await tester.tap(find.text('RETRY'));
    await _pumpFor(tester, const Duration(milliseconds: 900));

    // 7. Unread filter -> "You're all caught up" state.
    await tester.tap(find.text('Unread'));
    await _pumpFor(tester, const Duration(milliseconds: 1100));

    // 8. Switch localization to Bangla + reset saved read state.
    await tester.tap(find.byIcon(Icons.tune_rounded));
    await _pumpFor(tester, const Duration(milliseconds: 600));
    await tester.tap(find.text('বাংলা'));
    await _pumpFor(tester, const Duration(milliseconds: 600));
    await tester.ensureVisible(find.text('সংরক্ষিত পঠিত অবস্থা রিসেট করুন'));
    await tester.tap(find.text('সংরক্ষিত পঠিত অবস্থা রিসেট করুন'));
    await _pumpUntilFound(tester, find.text('ক্লাসের সময় পরিবর্তন'));
    await _pumpFor(tester, const Duration(milliseconds: 1000));

    // Tap Bangla notice to expand in place.
    await tester.tap(find.text('ক্লাসের সময় পরিবর্তন'));
    await _pumpFor(tester, const Duration(milliseconds: 1000));

    // 9. Toggle Dark Mode in Bangla.
    await tester.tap(find.byIcon(Icons.tune_rounded));
    await _pumpFor(tester, const Duration(milliseconds: 600));
    await tester.tap(find.text('ডার্ক মোড'));
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await _closeDebugSheet(tester);
    await _pumpFor(tester, const Duration(milliseconds: 1000));

    // 10. Switch back to EN + simulate empty state ("No notices yet") in Dark Mode.
    await tester.tap(find.byIcon(Icons.tune_rounded));
    await _pumpFor(tester, const Duration(milliseconds: 600));
    await tester.tap(find.text('EN'));
    await _pumpFor(tester, const Duration(milliseconds: 400));
    await tester.tap(find.text('Simulate empty response'));
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await _closeDebugSheet(tester);
    await _pumpUntilFound(tester, find.text('No notices yet'));
    await _pumpFor(tester, const Duration(milliseconds: 1100));

    // Turn off empty response, turn on fail next load once -> Error state + Retry.
    await tester.tap(find.byIcon(Icons.tune_rounded));
    await _pumpFor(tester, const Duration(milliseconds: 600));
    await tester.tap(find.text('Simulate empty response'));
    await _pumpFor(tester, const Duration(milliseconds: 800));
    await _closeDebugSheet(tester);
    await _pumpUntilFound(tester, find.text('Class rescheduled'));
    await _pumpFor(tester, const Duration(milliseconds: 600));

    await tester.tap(find.byIcon(Icons.tune_rounded));
    await _pumpFor(tester, const Duration(milliseconds: 600));
    await tester.tap(find.text('Fail next load once'));
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await _closeDebugSheet(tester);

    // Pull to refresh triggers Error state -> tap Retry to recover.
    await tester.drag(find.text('Class rescheduled'), const Offset(0, 320));
    await _pumpUntilFound(tester, find.text("Couldn't load notices"));
    await _pumpFor(tester, const Duration(milliseconds: 1200));
    await tester.tap(find.text('Retry'));
    await _pumpUntilFound(tester, find.text('Class rescheduled'));
    await _pumpFor(tester, const Duration(milliseconds: 800));

    // Return to Light Mode cleanly.
    await tester.tap(find.byIcon(Icons.tune_rounded));
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await tester.tap(find.text('Dark mode'));
    await _pumpFor(tester, const Duration(milliseconds: 400));
    await _closeDebugSheet(tester);
    await _pumpFor(tester, const Duration(milliseconds: 800));
  });
}
