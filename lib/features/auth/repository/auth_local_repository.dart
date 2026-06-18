import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'auth_local_repository.g.dart';

@Riverpod(keepAlive: true)
Future<AuthLocalRepository> authLocalRepository(Ref ref) async {
  final sharedPreferences = await SharedPreferences.getInstance();

  return AuthLocalRepository(sharedPreferences);
}

class AuthLocalRepository {
  AuthLocalRepository(this._sharedPreferences);

  final SharedPreferences _sharedPreferences;

  static const _tokenKey = 'x-auth-token';

  Future<void> setToken(String token) async {
    await _sharedPreferences.setString(_tokenKey, token);
  }

  String? getToken() {
    return _sharedPreferences.getString(_tokenKey);
  }

  Future<void> clearToken() async {
    await _sharedPreferences.remove(_tokenKey);
  }
}
