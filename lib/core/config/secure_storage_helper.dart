import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageHelper {
  const SecureStorageHelper([
    this._storage = const FlutterSecureStorage(),
  ]);

  final FlutterSecureStorage _storage;

  static const _tokenKey = 'auth_token';

  Future<void> setToken(String token) =>
      _storage.write(key: _tokenKey, value: token);

  Future<String?> getToken() => _storage.read(key: _tokenKey);

  Future<void> removeToken() => _storage.delete(key: _tokenKey);
}
