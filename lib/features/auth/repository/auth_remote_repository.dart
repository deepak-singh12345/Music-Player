// lib/features/auth/data/repositories/auth_remote_repository.dart

import 'package:client/core/failure/failure.dart';
import 'package:client/core/models/user_model.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:client/features/auth/repository/dio_provider.dart';
part 'auth_remote_repository.g.dart';

@riverpod
AuthRemoteRepository authRemoteRepository(Ref ref) {
  final dio = ref.watch(dioProvider);

  return AuthRemoteRepository(dio);
}

class AuthRemoteRepository {
  final Dio _dio;

  AuthRemoteRepository(this._dio);

  Future<Either<AppFailure, UserModel>> register({
    required String userName,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/register',
        data: {'username': userName, 'email': email, 'password': password},
      );
      return Right(UserModel.fromMap(response.data));
    } on DioException catch (e) {
      return Left(AppFailure(e.response?.data['detail'] ?? 'Register failed'));
    }
  }

  Future<Either<AppFailure, TokenModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );
      return Right(TokenModel.fromMap(response.data));
    } on DioException catch (e) {
      return Left(AppFailure(e.response?.data['detail'] ?? 'Login failed'));
    }
  }

  Future<Either<AppFailure, UserModel>> getUser(String token) async {
    try {
      final response = await _dio.get(
        '/auth/me',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      return Right(UserModel.fromMap(response.data));
    } on DioException catch (e) {
      return Left(AppFailure(e.response?.data['detail'] ?? 'Get user failed'));
    }
  }
}
