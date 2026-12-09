import 'package:flutter/foundation.dart';

@immutable
class NoticeDebugConfig {
  const NoticeDebugConfig({
    this.failNextLoadOnce = false,
    this.failNextSaveOnce = false,
    this.simulateEmpty = false,
    this.fastDelay = false,
  });

  final bool failNextLoadOnce;
  final bool failNextSaveOnce;
  final bool simulateEmpty;
  final bool fastDelay;

  NoticeDebugConfig copyWith({
    bool? failNextLoadOnce,
    bool? failNextSaveOnce,
    bool? simulateEmpty,
    bool? fastDelay,
  }) {
    return NoticeDebugConfig(
      failNextLoadOnce: failNextLoadOnce ?? this.failNextLoadOnce,
      failNextSaveOnce: failNextSaveOnce ?? this.failNextSaveOnce,
      simulateEmpty: simulateEmpty ?? this.simulateEmpty,
      fastDelay: fastDelay ?? this.fastDelay,
    );
  }
}
