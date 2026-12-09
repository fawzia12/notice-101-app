import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_debug_config.freezed.dart';

@freezed
abstract class NoticeDebugConfig with _$NoticeDebugConfig {
  const factory NoticeDebugConfig({
    @Default(false) bool failNextLoadOnce,
    @Default(false) bool failNextSaveOnce,
    @Default(false) bool simulateEmpty,
    @Default(false) bool fastDelay,
  }) = _NoticeDebugConfig;
}
