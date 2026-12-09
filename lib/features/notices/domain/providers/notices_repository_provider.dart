import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../entities/notice_debug_config.dart';
import '../repositories/notices_repository.dart';

part 'notices_repository_provider.g.dart';

@Riverpod(keepAlive: true)
NoticesRepository noticesRepository(Ref ref) {
  throw UnimplementedError(
    'noticesRepositoryProvider must be overridden in ProviderScope.',
  );
}

@Riverpod(keepAlive: true)
class NoticeDebugSettings extends _$NoticeDebugSettings {
  @override
  NoticeDebugConfig build() => const NoticeDebugConfig();

  void setFailNextLoadOnce(bool value) {
    state = state.copyWith(failNextLoadOnce: value);
  }

  void setFailNextSaveOnce(bool value) {
    state = state.copyWith(failNextSaveOnce: value);
  }

  void setSimulateEmpty(bool value) {
    state = state.copyWith(simulateEmpty: value);
  }

  void setFastDelay(bool value) {
    state = state.copyWith(fastDelay: value);
  }

  bool consumeFailNextLoad() {
    if (!state.failNextLoadOnce) return false;
    state = state.copyWith(failNextLoadOnce: false);
    return true;
  }

  bool consumeFailNextSave() {
    if (!state.failNextSaveOnce) return false;
    state = state.copyWith(failNextSaveOnce: false);
    return true;
  }
}
