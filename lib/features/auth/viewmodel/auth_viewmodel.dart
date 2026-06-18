import 'package:client/core/models/user_model.dart';
import 'package:client/features/auth/repository/auth_local_repository.dart';
import 'package:client/features/auth/repository/auth_remote_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_viewmodel.g.dart';
// auth_viewmodel.dart

@riverpod
class AuthViewModel extends _$AuthViewModel {
  @override
  AsyncValue<UserModel?> build() {
    return const AsyncData(null);
  }

  Future<void> login({required String email, required String password}) async {
    state = const AsyncLoading();

    final remoteRepo = ref.read(authRemoteRepositoryProvider);

    final localRepo = await ref.read(authLocalRepositoryProvider.future);

    final loginResult = await remoteRepo.login(
      email: email,
      password: password,
    );

    await loginResult.fold(
      (failure) async {
        state = AsyncError(failure, StackTrace.current);
      },

      (token) async {
        print('Login successful');
        print('Token: ${token.accessToken}');
        await localRepo.setToken(token.accessToken);

        print('calling get user......');

        final userResult = await remoteRepo.getUser(token.accessToken);
        print('getUser completed');

        userResult.fold(
          (failure) {
            print('GET USER FAILED');
            print(failure.message);

            state = AsyncError(failure, StackTrace.current);
          },

          (user) {
            print('USER LOADED');
            print(user.username);

            state = AsyncData(user);
          },
        );
      },
    );
  }

  Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();

    final repository = ref.read(authRemoteRepositoryProvider);

    final result = await repository.register(
      userName: username,
      email: email,
      password: password,
    );

    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
      },
      (user) {
        state = AsyncData(user);
      },
    );
  }
}
