import 'package:e_hospital/app/config/app_config.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Wrapper around flutter_secure_storage for session tokens and
/// sensitive values.
class SecureStorageService {
  SecureStorageService({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
            );

  final FlutterSecureStorage _storage;

  Future<void> write({required String key, required String value}) =>
      _storage.write(key: key, value: value);

  Future<String?> read({required String key}) => _storage.read(key: key);

  Future<void> delete({required String key}) => _storage.delete(key: key);

  Future<void> deleteAll() => _storage.deleteAll();

  Future<void> saveSession({
    required String userId,
    required String role,
    required String token,
  }) async {
    await write(key: AppConfig.sessionUserIdKey, value: userId);
    await write(key: AppConfig.sessionRoleKey, value: role);
    await write(key: AppConfig.sessionTokenKey, value: token);
  }

  Future<String?> getUserId() => read(key: AppConfig.sessionUserIdKey);

  Future<String?> getUserRole() => read(key: AppConfig.sessionRoleKey);

  Future<String?> getToken() => read(key: AppConfig.sessionTokenKey);

  Future<void> clearSession() => deleteAll();
}
