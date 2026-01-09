import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:noren_oauth_wrapper/noren_oauth_wrapper.dart';

class FlutterTokenStorage implements TokenStorage {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  static const _key = 'oauth_token';

  @override
  Future<void> save(String token) async {
    await _storage.write(key: _key, value: token);
  }

  @override
  Future<String?> load() async {
    return await _storage.read(key: _key);
  }

  @override
  Future<void> clear() async {
    await _storage.delete(key: _key);
  }
}
