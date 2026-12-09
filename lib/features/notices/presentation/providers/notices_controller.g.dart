// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, NoticesViewState> {
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'noticesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'adc9e3ee9e42917102a9b8dad80e6225cad967f1';

abstract class _$NoticesController extends $AsyncNotifier<NoticesViewState> {
  FutureOr<NoticesViewState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<NoticesViewState>, NoticesViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticesViewState>, NoticesViewState>,
              AsyncValue<NoticesViewState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
