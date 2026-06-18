// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AudioViewmodel)
final audioViewmodelProvider = AudioViewmodelProvider._();

final class AudioViewmodelProvider
    extends $NotifierProvider<AudioViewmodel, AudioState> {
  AudioViewmodelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioViewmodelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioViewmodelHash();

  @$internal
  @override
  AudioViewmodel create() => AudioViewmodel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AudioState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AudioState>(value),
    );
  }
}

String _$audioViewmodelHash() => r'a800f8321230558742f5cda8738eeb12e1907ece';

abstract class _$AudioViewmodel extends $Notifier<AudioState> {
  AudioState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AudioState, AudioState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AudioState, AudioState>,
              AudioState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
