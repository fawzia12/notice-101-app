// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noticesRepository)
final noticesRepositoryProvider = NoticesRepositoryProvider._();

final class NoticesRepositoryProvider
    extends
        $FunctionalProvider<
          NoticesRepository,
          NoticesRepository,
          NoticesRepository
        >
    with $Provider<NoticesRepository> {
  NoticesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticesRepository create(Ref ref) {
    return noticesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesRepository>(value),
    );
  }
}

String _$noticesRepositoryHash() => r'acbe7dfa3009873976ef58cc0e4c724fae5777ba';

@ProviderFor(NoticeDebugSettings)
final noticeDebugSettingsProvider = NoticeDebugSettingsProvider._();

final class NoticeDebugSettingsProvider
    extends $NotifierProvider<NoticeDebugSettings, NoticeDebugConfig> {
  NoticeDebugSettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeDebugSettingsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeDebugSettingsHash();

  @$internal
  @override
  NoticeDebugSettings create() => NoticeDebugSettings();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeDebugConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeDebugConfig>(value),
    );
  }
}

String _$noticeDebugSettingsHash() =>
    r'e45f67d314cac9433a7e91fc226f325e54a51163';

abstract class _$NoticeDebugSettings extends $Notifier<NoticeDebugConfig> {
  NoticeDebugConfig build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<NoticeDebugConfig, NoticeDebugConfig>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeDebugConfig, NoticeDebugConfig>,
              NoticeDebugConfig,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
