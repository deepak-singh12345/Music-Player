import 'dart:io';

import 'package:client/core/failure/failure.dart';
import 'package:client/features/auth/repository/auth_local_repository.dart';
import 'package:client/features/home/model/song_model.dart';
import 'package:client/features/home/repository/song_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'song_viewmodel.g.dart';

@riverpod
class SongViewModel extends _$SongViewModel {
  @override
  AsyncValue<SongModel?> build() {
    return const AsyncData(null);
  }

  Future<void> uploadSong({
    required String name,
    required String artist,
    required String genre,
    required String releaseDate,
    required File audio,
    required File thumbnail,
  }) async {
    state = const AsyncLoading();

    final songRepo = ref.read(songRepositoryProvider);

    final localRepo = await ref.read(authLocalRepositoryProvider.future);

    final token = localRepo.getToken();

    if (token == null) {
      state = AsyncError(
        AppFailure('User not authenticated'),
        StackTrace.current,
      );
      return;
    }

    final result = await songRepo.uploadSong(
      name: name,
      artist: artist,
      genre: genre,
      releaseDate: releaseDate,
      audio: audio,
      thumbnail: thumbnail,
      token: token,
    );

    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
      },
      (song) {
        state = AsyncData(song);
      },
    );
  }
}

@riverpod
Future<List<SongModel>> getAllSongs(Ref ref) async {
  final songRepo = ref.read(songRepositoryProvider);

  final localRepo = await ref.read(authLocalRepositoryProvider.future);

  final token = localRepo.getToken();

  if (token == null) {
    throw Exception('No token found');
  }

  final result = await songRepo.getAllSongs(token: token);

  return result.fold(
    (failure) => throw Exception(failure.message),
    (songs) => songs,
  );
}
