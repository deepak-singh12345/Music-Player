// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'song_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SongViewModel)
final songViewModelProvider = SongViewModelProvider._();

final class SongViewModelProvider
    extends $NotifierProvider<SongViewModel, AsyncValue<SongModel?>> {
  SongViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'songViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$songViewModelHash();

  @$internal
  @override
  SongViewModel create() => SongViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<SongModel?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<SongModel?>>(value),
    );
  }
}

String _$songViewModelHash() => r'e92cfb11d99ad4d9684b10fac85ee16cd72f73f2';

abstract class _$SongViewModel extends $Notifier<AsyncValue<SongModel?>> {
  AsyncValue<SongModel?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<SongModel?>, AsyncValue<SongModel?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SongModel?>, AsyncValue<SongModel?>>,
              AsyncValue<SongModel?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(getAllSongs)
final getAllSongsProvider = GetAllSongsProvider._();

final class GetAllSongsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SongModel>>,
          List<SongModel>,
          FutureOr<List<SongModel>>
        >
    with $FutureModifier<List<SongModel>>, $FutureProvider<List<SongModel>> {
  GetAllSongsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getAllSongsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getAllSongsHash();

  @$internal
  @override
  $FutureProviderElement<List<SongModel>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<SongModel>> create(Ref ref) {
    return getAllSongs(ref);
  }
}

String _$getAllSongsHash() => r'575091bde7b482f1292c8630cbc5f6d10cdbac9a';
