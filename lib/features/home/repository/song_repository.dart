import 'dart:io';

import 'package:client/core/failure/failure.dart';
import 'package:client/features/auth/repository/dio_provider.dart';
import 'package:client/features/home/model/song_model.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'song_repository.g.dart';

@riverpod
SongRepository songRepository(Ref ref) {
  final dio = ref.watch(dioProvider);

  return SongRepository(dio);
}

class SongRepository {
  final Dio _dio;

  SongRepository(this._dio);

  Future<Either<AppFailure, SongModel>> uploadSong({
    required String name,
    required String artist,
    required String genre,
    required String releaseDate,
    required File audio,
    required File thumbnail,
    required String token,
  }) async {
    try {
      final formData = FormData.fromMap({
        'name': name,
        'artist': artist,
        'genre': genre,
        'release_date': releaseDate,

        'thumbnail': await MultipartFile.fromFile(thumbnail.path),

        'audio': await MultipartFile.fromFile(audio.path),
      });

      final response = await _dio.post(
        '/songs/',
        data: formData,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      return Right(SongModel.fromMap(response.data));
    } on DioException catch (e) {
      return Left(AppFailure(e.response?.data['detail'] ?? 'Upload failed'));
    }
  }

  Future<Either<AppFailure, List<SongModel>>> getAllSongs({
    required String token,
  }) async {
    try {
      final response = await _dio.get(
        '/songs/',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      print(response.data);

      final songs = (response.data as List)
          .map((song) => SongModel.fromMap(song))
          .toList();

      return Right(songs);
    } on DioException catch (e) {
      return Left(
        AppFailure(e.response?.data['detail'] ?? 'Failed to load songs'),
      );
    }
  }
}
